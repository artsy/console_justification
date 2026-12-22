# console_justification

Requires a user email and justification before a Rails console session starts, and logs them as a single structured JSON line:

```json
{"event":"console_session_started","user":"a@artsy.net","justification":"debugging #123","host":"pod-1","pid":42,"at":"2026-12-22T16:58:08-05:00"}
```

Point a log-based alert (e.g. GCP Cloud Monitoring `jsonPayload.event="console_session_started"`) at that line to notify a security channel.

## Usage

```ruby
gem "console_justification", github: "artsy/console_justification"
```

In a Rails app the Railtie hooks `rails console` automatically, **in production only** by default. The console aborts (exit 1) if either value is blank.

```ruby
# config/application.rb or an environment file (all optional)
config.console_justification.enabled = true       # default: Rails.env.production?
config.console_justification.logger = Rails.logger # default: Rails.logger
```

For non-interactive consoles (no TTY), set `CONSOLE_USER` and `CONSOLE_JUSTIFICATION`.

The logger must emit the message as-is (e.g. no timestamp prefix) for the line to be parsed as JSON by your log pipeline.

## Limits

This creates visibility and expectations, not a hard control: the email is self-reported, and someone able to alter the app environment or reach the database directly can bypass it.

## Development

```
bundle install && bundle exec rspec
```
