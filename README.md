# [Sunrise Sunset API](https://apiverve.com/marketplace/sunrisesunset?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

Sunrise Sunset calculates exact sunrise and sunset times, twilight stages, and golden hour windows for any latitude and longitude coordinates. Paid plans can specify custom dates and receive solar noon. With local&#x3D;true, the response names the IANA timezone of the coordinates on any plan, and paid plans also get each time in local time with its UTC offset.

The Sunrise Sunset API provides a simple, reliable way to integrate sunrise sunset functionality into your applications. Built for developers who need production-ready sunrise sunset capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/sunrisesunset?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/sunrisesunset?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/sunrisesunset)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.SunriseSunset)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-sunrisesunset/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_sunrisesunset)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/sunrisesunset)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_sunrisesunset)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callSunriseSunsetAPI() {
    try {
        const params = new URLSearchParams({
            lat: 36.72016,
            lon: -4.42034,
            local: true
        });

        const response = await fetch(`https://api.apiverve.com/v1/sunrisesunset?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callSunriseSunsetAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/sunrisesunset?lat=36.72016&lon=-4.42034&local=true" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/sunrisesunset
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/sunrisesunset) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.SunriseSunset
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.SunriseSunset) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-sunrisesunset
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-sunrisesunset/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_sunrisesunset
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_sunrisesunset) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/sunrisesunset
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/sunrisesunset) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_sunrisesunset
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_sunrisesunset) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:sunrisesunset-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/sunrisesunset-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [Sunrise Sunset API](https://apiverve.com/marketplace/sunrisesunset?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/sunrisesunset](https://docs.apiverve.com/ref/sunrisesunset)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The Sunrise Sunset API is commonly used for:

- **Web Applications** - Add sunrise sunset features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with sunrise sunset capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the Sunrise Sunset API:

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "solarNoon": "2026-01-16T12:27:25.604Z",
    "sunrise": "2026-01-16T07:28:59.535Z",
    "sunset": "2026-01-16T17:26:08.497Z",
    "sunriseEnd": "2026-01-16T07:31:57.020Z",
    "sunsetStart": "2026-01-16T17:23:11.000Z",
    "dawn": "2026-01-16T07:00:49.868Z",
    "dusk": "2026-01-16T17:54:18.301Z",
    "nauticalDawn": "2026-01-16T06:29:04.238Z",
    "nauticalDusk": "2026-01-16T18:26:04.076Z",
    "nightEnd": "2026-01-16T05:58:02.796Z",
    "night": "2026-01-16T18:57:05.885Z",
    "goldenHourEnd": "2026-01-16T08:07:52.702Z",
    "goldenHour": "2026-01-16T16:47:15.298Z",
    "timezone": "Europe/Madrid",
    "localTimes": {
      "solarNoon": "2026-01-16T13:27:25+01:00",
      "sunrise": "2026-01-16T08:28:59+01:00",
      "sunset": "2026-01-16T18:26:08+01:00",
      "sunriseEnd": "2026-01-16T08:31:57+01:00",
      "sunsetStart": "2026-01-16T18:23:11+01:00",
      "dawn": "2026-01-16T08:00:49+01:00",
      "dusk": "2026-01-16T18:54:18+01:00",
      "nauticalDawn": "2026-01-16T07:29:04+01:00",
      "nauticalDusk": "2026-01-16T19:26:04+01:00",
      "nightEnd": "2026-01-16T06:58:02+01:00",
      "night": "2026-01-16T19:57:05+01:00",
      "goldenHourEnd": "2026-01-16T09:07:52+01:00",
      "goldenHour": "2026-01-16T17:47:15+01:00"
    },
    "sunAlwaysUp": false,
    "sunAlwaysDown": false
  }
}
```

---

## Support & Community

- 🏠 **API Home**: [Sunrise Sunset API](https://apiverve.com/marketplace/sunrisesunset?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
