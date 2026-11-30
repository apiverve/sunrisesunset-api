# Sunrise Sunset API

Sunrise Sunset calculates exact sunrise and sunset times, twilight stages, and golden hour windows for any latitude and longitude coordinates. Paid plans can specify custom dates and receive solar noon. With local=true, the response names the IANA timezone of the coordinates on any plan, and paid plans also get each time in local time with its UTC offset.

[![npm version](https://img.shields.io/npm/v/@apiverve/sunrisesunset.svg)](https://www.npmjs.com/package/@apiverve/sunrisesunset)

This is a JavaScript wrapper for the [Sunrise Sunset API](https://apiverve.com/marketplace/sunrisesunset?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/sunrisesunset
```

Using yarn:
```shell
yarn add @apiverve/sunrisesunset
```

---

## Configuration

Before using the Sunrise Sunset API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Sunrise Sunset API documentation is found here: [https://docs.apiverve.com/ref/sunrisesunset](https://docs.apiverve.com/ref/sunrisesunset?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const sunrisesunsetAPI = require('@apiverve/sunrisesunset');
const api = new sunrisesunsetAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  lat: 36.72016,
  lon: -4.42034,
  date: "01-16-2026",
  local: false
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  lat: 36.72016,
  lon: -4.42034,
  date: "01-16-2026",
  local: false
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  lat: 36.72016,
  lon: -4.42034,
  date: "01-16-2026",
  local: false
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

## Example Response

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

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
