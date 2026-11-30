/// Response models for the Sunrise Sunset API.

/// API Response wrapper.
class SunrisesunsetResponse {
  final String status;
  final dynamic error;
  final SunrisesunsetData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SunrisesunsetResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SunrisesunsetResponse.fromJson(Map<String, dynamic> json) => SunrisesunsetResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SunrisesunsetData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Sunrise Sunset API.

class SunrisesunsetData {
  String? solarNoon;
  String? sunrise;
  String? sunset;
  String? sunriseEnd;
  String? sunsetStart;
  String? dawn;
  String? dusk;
  String? nauticalDawn;
  String? nauticalDusk;
  String? nightEnd;
  String? night;
  String? goldenHourEnd;
  String? goldenHour;
  String? timezone;
  SunrisesunsetDataLocaltimes? localTimes;
  bool? sunAlwaysUp;
  bool? sunAlwaysDown;

  SunrisesunsetData({
    this.solarNoon,
    this.sunrise,
    this.sunset,
    this.sunriseEnd,
    this.sunsetStart,
    this.dawn,
    this.dusk,
    this.nauticalDawn,
    this.nauticalDusk,
    this.nightEnd,
    this.night,
    this.goldenHourEnd,
    this.goldenHour,
    this.timezone,
    this.localTimes,
    this.sunAlwaysUp,
    this.sunAlwaysDown,
  });

  factory SunrisesunsetData.fromJson(Map<String, dynamic> json) => SunrisesunsetData(
      solarNoon: json['solarNoon'],
      sunrise: json['sunrise'],
      sunset: json['sunset'],
      sunriseEnd: json['sunriseEnd'],
      sunsetStart: json['sunsetStart'],
      dawn: json['dawn'],
      dusk: json['dusk'],
      nauticalDawn: json['nauticalDawn'],
      nauticalDusk: json['nauticalDusk'],
      nightEnd: json['nightEnd'],
      night: json['night'],
      goldenHourEnd: json['goldenHourEnd'],
      goldenHour: json['goldenHour'],
      timezone: json['timezone'],
      localTimes: json['localTimes'] != null ? SunrisesunsetDataLocaltimes.fromJson(json['localTimes']) : null,
      sunAlwaysUp: json['sunAlwaysUp'],
      sunAlwaysDown: json['sunAlwaysDown'],
    );
}

class SunrisesunsetDataLocaltimes {
  String? solarNoon;
  String? sunrise;
  String? sunset;
  String? sunriseEnd;
  String? sunsetStart;
  String? dawn;
  String? dusk;
  String? nauticalDawn;
  String? nauticalDusk;
  String? nightEnd;
  String? night;
  String? goldenHourEnd;
  String? goldenHour;

  SunrisesunsetDataLocaltimes({
    this.solarNoon,
    this.sunrise,
    this.sunset,
    this.sunriseEnd,
    this.sunsetStart,
    this.dawn,
    this.dusk,
    this.nauticalDawn,
    this.nauticalDusk,
    this.nightEnd,
    this.night,
    this.goldenHourEnd,
    this.goldenHour,
  });

  factory SunrisesunsetDataLocaltimes.fromJson(Map<String, dynamic> json) => SunrisesunsetDataLocaltimes(
      solarNoon: json['solarNoon'],
      sunrise: json['sunrise'],
      sunset: json['sunset'],
      sunriseEnd: json['sunriseEnd'],
      sunsetStart: json['sunsetStart'],
      dawn: json['dawn'],
      dusk: json['dusk'],
      nauticalDawn: json['nauticalDawn'],
      nauticalDusk: json['nauticalDusk'],
      nightEnd: json['nightEnd'],
      night: json['night'],
      goldenHourEnd: json['goldenHourEnd'],
      goldenHour: json['goldenHour'],
    );
}

class SunrisesunsetRequest {
  double lat;
  double lon;
  String? date;
  bool? local;

  SunrisesunsetRequest({
    required this.lat,
    required this.lon,
    this.date,
    this.local,
  });

  Map<String, dynamic> toJson() => {
      'lat': lat,
      'lon': lon,
      if (date != null) 'date': date,
      if (local != null) 'local': local,
    };
}
