import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

/// Validation rule for a parameter.
class ValidationRule {
  final String type;
  final bool required;
  final num? min;
  final num? max;
  final int? minLength;
  final int? maxLength;
  final String? format;
  final List<String>? enumValues;

  const ValidationRule({
    required this.type,
    required this.required,
    this.min,
    this.max,
    this.minLength,
    this.maxLength,
    this.format,
    this.enumValues,
  });
}

/// Exception thrown when parameter validation fails.
class SunrisesunsetValidationException implements Exception {
  final List<String> errors;

  SunrisesunsetValidationException(this.errors);

  @override
  String toString() => 'SunrisesunsetValidationException: ${errors.join("; ")}';
}

/// Format validation patterns.
final _formatPatterns = {
  'email': RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$'),
  'url': RegExp(r'^https?://.+'),
  'ip': RegExp(r'^(?:(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$|^([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}$'),
  'date': RegExp(r'^\d{4}-\d{2}-\d{2}$'),
  'hexColor': RegExp(r'^#?([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$'),
};

/// Sunrise Sunset API client.
///
/// For more information, visit: https://apiverve.com/marketplace/sunrisesunset?utm_source=dart&utm_medium=referral&utm_content=readme
///
/// Parameters:
/// * [lat] (required) - The latitude of the location [min: -90, max: 90]
/// * [lon] (required) - The longitude of the location [min: -180, max: 180]
/// * [date] - The date for which you want to get the sunrise and sunset times (e.g., MM-DD-YYYY : 01-01-2022) [format: date]
/// * [local] - Also return the timezone of the coordinates and every time in local time [format: timezone]
class SunrisesunsetClient {
  final String apiKey;
  final String baseUrl;
  final http.Client _httpClient;

  /// Validation rules for parameters.
  static final Map<String, ValidationRule> _validationRules = <String, ValidationRule>{
    'lat': ValidationRule(type: 'number', required: true, min: -90, max: 90),
    'lon': ValidationRule(type: 'number', required: true, min: -180, max: 180),
    'date': ValidationRule(type: 'string', required: false, format: 'date'),
    'local': ValidationRule(type: 'boolean', required: false, format: 'timezone'),
  };

  SunrisesunsetClient(this.apiKey, {
    this.baseUrl = 'https://api.apiverve.com/v1/sunrisesunset',
    http.Client? httpClient,
  }) : _httpClient = httpClient ?? http.Client();

  /// Validates parameters against defined rules.
  /// Throws [SunrisesunsetValidationException] if validation fails.
  void _validateParams(Map<String, dynamic> params) {
    final errors = <String>[];

    for (final entry in _validationRules.entries) {
      final paramName = entry.key;
      final rule = entry.value;
      final value = params[paramName];

      // Check required
      if (rule.required && (value == null || (value is String && value.isEmpty))) {
        errors.add('Required parameter [$paramName] is missing');
        continue;
      }

      if (value == null) continue;

      // Type-specific validation
      if (rule.type == 'integer' || rule.type == 'number') {
        final numValue = value is num ? value : num.tryParse(value.toString());
        if (numValue == null) {
          errors.add('Parameter [$paramName] must be a valid ${rule.type}');
          continue;
        }
        if (rule.min != null && numValue < rule.min!) {
          errors.add('Parameter [$paramName] must be at least ${rule.min}');
        }
        if (rule.max != null && numValue > rule.max!) {
          errors.add('Parameter [$paramName] must be at most ${rule.max}');
        }
      } else if (rule.type == 'string' && value is String) {
        if (rule.minLength != null && value.length < rule.minLength!) {
          errors.add('Parameter [$paramName] must be at least ${rule.minLength} characters');
        }
        if (rule.maxLength != null && value.length > rule.maxLength!) {
          errors.add('Parameter [$paramName] must be at most ${rule.maxLength} characters');
        }
        if (rule.format != null && _formatPatterns.containsKey(rule.format)) {
          if (!_formatPatterns[rule.format]!.hasMatch(value)) {
            errors.add('Parameter [$paramName] must be a valid ${rule.format}');
          }
        }
      }

      // Enum validation
      if (rule.enumValues != null && rule.enumValues!.isNotEmpty) {
        if (!rule.enumValues!.contains(value.toString())) {
          errors.add('Parameter [$paramName] must be one of: ${rule.enumValues!.join(", ")}');
        }
      }
    }

    if (errors.isNotEmpty) {
      throw SunrisesunsetValidationException(errors);
    }
  }

  /// Execute a request to the Sunrise Sunset API.
  ///
  /// Parameters are validated before sending the request.
  Future<SunrisesunsetResponse> execute(Map<String, dynamic> params) async {
    // Validate parameters
    _validateParams(params);
    if (apiKey.isEmpty) {
      throw SunrisesunsetException('API key is required. Get your API key at: https://apiverve.com');
    }

    try {
      final uri = Uri.parse(baseUrl).replace(
        queryParameters: params.map((key, value) => MapEntry(key, value.toString())),
      );

      final response = await _httpClient.get(
        uri,
        headers: {
          'x-api-key': apiKey,
        },
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return SunrisesunsetResponse.fromJson(json);
      } else if (response.statusCode == 401) {
        throw SunrisesunsetException('Invalid API key');
      } else if (response.statusCode == 404) {
        throw SunrisesunsetException('Resource not found');
      } else {
        throw SunrisesunsetException('API error: ${response.statusCode}');
      }
    } catch (e) {
      if (e is SunrisesunsetException) rethrow;
      throw SunrisesunsetException('Request failed: $e');
    }
  }


  /// Close the HTTP client.
  void close() {
    _httpClient.close();
  }
}

/// Exception thrown by the Sunrise Sunset API client.
class SunrisesunsetException implements Exception {
  final String message;

  SunrisesunsetException(this.message);

  @override
  String toString() => 'SunrisesunsetException: $message';
}
