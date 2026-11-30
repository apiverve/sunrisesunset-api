# Sunrise Sunset API - Ruby Gem

Sunrise Sunset calculates exact sunrise and sunset times, twilight stages, and golden hour windows for any latitude and longitude coordinates. Paid plans can specify custom dates and receive solar noon. With local=true, the response names the IANA timezone of the coordinates on any plan, and paid plans also get each time in local time with its UTC offset.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_sunrisesunset'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_sunrisesunset
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_sunrisesunset'

# Initialize the client
client = APIVerve::Sunrisesunset::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  lat: 36.72016,
  lon: -4.42034,
  date: "01-16-2026",
  local: true
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ lat: 36.72016, lon: -4.42034, date: "01-16-2026", local: true })
  puts response["data"]
rescue APIVerve::Sunrisesunset::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Sunrisesunset::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Sunrisesunset::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
```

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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/sunrisesunset?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/sunrisesunset?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/sunrisesunset?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
