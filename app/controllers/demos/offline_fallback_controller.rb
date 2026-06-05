class Demos::OfflineFallbackController < ApplicationController
  def index
    sleep(slow_seconds) if slow_seconds.positive?

    @slow_seconds = slow_seconds
    @server_time  = Time.current.strftime("%H:%M:%S")
    @request_id   = SecureRandom.hex(4)
  end

  private

  def slow_seconds
    @slow_seconds ||= params[:slow].to_f.clamp(0, 10)
  end
end
