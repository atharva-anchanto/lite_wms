# class RequestTimer
#   def initialize(app)
#     @app = app
#   end

#   def call(env)
#     start = Process.clock_gettime(Process::CLOCK_MONOTONIC)
#     status, headers, body = @app.call(env)
#     duration = Process.clock_gettime(Process::CLOCK_MONOTONIC) - start

#     Rails.logger.info "Request took #{duration.round(3)}s"

#     [ status, headers, body ]
#   end
# end
