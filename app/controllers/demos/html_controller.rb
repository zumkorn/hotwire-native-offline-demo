class Demos::HtmlController < ApplicationController
  before_action :set_demo_stats, only: %i[no_cache turbo_cache]

  def index
  end

  def no_cache
    render :show
  end

  def turbo_cache
    render :show
  end

  private

  def set_demo_stats
    @demo_key       = action_name
    @demo_title     = demo_titles.fetch(action_name)
    @demo_subtitle  = demo_subtitles.fetch(action_name)
    @demo_meta      = demo_meta.fetch(action_name)
    @server_time    = Time.current.strftime("%H:%M:%S")
    @request_id     = SecureRandom.hex(4)
    @visit_count    = Rails.cache.increment("demo:visits:#{action_name}", 1, initial: 0)
  end

  def demo_titles
    {
      "no_cache"    => "3.1 — Без кеша",
      "turbo_cache" => "3.2 — Стандартный Turbo cache"
    }
  end

  def demo_subtitles
    {
      "no_cache"    => "data-turbo-cache=false / meta turbo-cache-control no-cache",
      "turbo_cache" => "Поведение Turbo по умолчанию (in-memory snapshot)"
    }
  end

  def demo_meta
    {
      "no_cache"    => "Каждый клик — полный roundtrip к серверу. Turbo не делает snapshot preview. " \
                       "Если сеть пропадёт — может вернуться из HTTP-кеша браузера (NSURLCache на iOS).",
      "turbo_cache" => "Turbo держит snapshot в RAM. При повторном клике на 50-100мс показывает старый snapshot " \
                       "и тихо обновляет свежим ответом. Snapshot пропадает при рестарте приложения."
    }
  end
end
