class Demos::StrategiesController < ApplicationController
  before_action :set_strategy_stats, only: %i[network_first cache_first stale_while_revalidate]

  def index
  end

  def network_first
    render :show
  end

  def cache_first
    render :show
  end

  def stale_while_revalidate
    render :show
  end

  private

  def set_strategy_stats
    @strategy_key   = action_name
    @strategy_title = strategy_titles.fetch(action_name)
    @strategy_rule  = strategy_rules.fetch(action_name)
    @strategy_meta  = strategy_meta.fetch(action_name)
    @server_time    = Time.current.strftime("%H:%M:%S")
    @request_id     = SecureRandom.hex(4)
    @visit_count    = Rails.cache.increment("strategy:visits:#{action_name}", 1, initial: 0)
  end

  def strategy_titles
    {
      "network_first"          => "Network First",
      "cache_first"            => "Cache First",
      "stale_while_revalidate" => "Stale While Revalidate"
    }
  end

  def strategy_rules
    {
      "network_first"          => "TurboOffline.handlers.networkFirst",
      "cache_first"            => "TurboOffline.handlers.cacheFirst",
      "stale_while_revalidate" => "TurboOffline.handlers.staleWhileRevalidate"
    }
  end

  def strategy_meta
    {
      "network_first" =>
        "Сначала сеть, кеш на подхвате. " \
        "Каждый заход блокирующе ждёт сервер (или networkTimeout). " \
        "Если сеть упала — отдаём из кеша. " \
        "Свежесть важнее скорости.",

      "cache_first" =>
        "Сначала кеш, в сеть только если в кеше пусто. " \
        "Повторные заходы — мгновенно, БЕЗ обращения к серверу. " \
        "Сервер увидит запрос только при первом заходе. " \
        "Скорость важнее свежести.",

      "stale_while_revalidate" =>
        "Мгновенно отдаём из кеша, параллельно в фоне дёргаем сеть и обновляем кеш. " \
        "На этом заходе видим СТАРУЮ версию, новая попадёт в следующий. " \
        "Сервер дёргается каждый раз, но пользователь не ждёт."
    }
  end
end
