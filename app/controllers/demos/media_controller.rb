class Demos::MediaController < ApplicationController
  before_action :set_stats, only: %i[image audio video native]

  def index
  end

  def image
    @media_type = "image"
    render :show
  end

  def audio
    @media_type = "audio"
    render :show
  end

  def video
    @media_type = "video"
    render :show
  end

  # В нативном приложении этот путь перехватывается NavigatorDelegate
  # (path-configuration: view-controller = "native-player") и открывает
  # нативный AVPlayer. В браузере отдаётся web-фолбэк ниже.
  def native
    @media_type = "native"
    render :show
  end

  private

  def set_stats
    @server_time = Time.current.strftime("%H:%M:%S")
    @request_id  = SecureRandom.hex(4)
    @visit_count = Rails.cache.increment("media:visits:#{action_name}", 1, initial: 0)
  end
end
