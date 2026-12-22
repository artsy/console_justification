require "rails/railtie"

module ConsoleJustification
  # Prompts when `rails console` starts. Enabled in production by default;
  # override with `config.console_justification.enabled = true/false` and
  # `config.console_justification.logger = ...`.
  class Railtie < Rails::Railtie
    config.console_justification = ActiveSupport::OrderedOptions.new

    console do |app|
      opts = app.config.console_justification
      enabled = opts.enabled.nil? ? Rails.env.production? : opts.enabled
      ConsoleJustification.start(logger: opts.logger || Rails.logger) if enabled
    end
  end
end
