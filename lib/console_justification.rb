require "json"
require "socket"
require "time"

require "console_justification/version"

# Requires a justification before a sensitive Rails console session starts, and records it as a structured log line.
#
# With Rails, the Railtie installs it automatically (production only by default).
module ConsoleJustification
  EVENT = "console_session_started"

  class Aborted < StandardError; end

  module_function

  # Prompts (or reads CONSOLE_JUSTIFICATION / CONSOLE_USER for non-interactive
  # `run` invocations), logs, and aborts the console when either is blank.
  def start(logger:, input: $stdin, output: $stderr, env: ENV)
    user = env["CONSOLE_USER"] || ask("Your email", input, output)
    reason = env["CONSOLE_JUSTIFICATION"] || ask("Justification for this console", input, output)
    raise Aborted, "A user and justification are required to start this console." if user.empty? || reason.empty?

    logger.warn({event: EVENT, user: user, justification: reason, host: Socket.gethostname, pid: Process.pid, at: Time.now}.to_json)
  rescue Aborted => e
    output.puts e.message
    exit 1
  end

  def ask(question, input, output)
    return "" unless input.tty?
    output.print "#{question}: "
    input.gets.to_s.strip
  end
end

require "console_justification/railtie" if defined?(Rails::Railtie)
