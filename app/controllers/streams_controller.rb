class StreamsController < ApplicationController
  include ActionController::Live

  def show
    response.headers["Content-Type"] = "text/event-stream"
    response.headers["Cache-Control"] = "no-cache"
    response.headers["X-Accel-Buffering"] = "no"

    sse = SSE.new(response.stream)

    MathChat::Stream.for(prompt: params[:prompt].to_s).each do |chunk|
      sse.write({ delta: chunk }, event: "delta")
      sleep(0.035) unless Rails.env.test?
    end

    sse.write({ done: true }, event: "done")
  rescue IOError, ActionController::Live::ClientDisconnected
  ensure
    sse&.close
    response.stream.close
  end
end
