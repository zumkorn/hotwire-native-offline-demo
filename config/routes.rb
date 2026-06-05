Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  root to: redirect("/demos", status: 302)

  # Офлайн-страница, которую SW отдаёт, когда сеть не ответила за networkTimeout.
  get "offline", to: "offline#index", as: :offline

  get "demos", to: "demos#index", as: :demos

  # Офлайн-прекеш: server-driven список страниц для service worker.
  # Намеренно вне /demos, чтобы SW-правило не кешировало сам манифест.
  get "offline_manifest", to: "offline_manifest#index", as: :offline_manifest

  namespace :demos do
    get "html",             to: "html#index",        as: :html
    get "html/no_cache",    to: "html#no_cache",     as: :html_no_cache
    get "html/turbo_cache", to: "html#turbo_cache",  as: :html_turbo_cache

    get "media",       to: "media#index", as: :media
    get "media/image", to: "media#image", as: :media_image
    get "media/audio", to: "media#audio", as: :media_audio
    get "media/video",  to: "media#video",  as: :media_video
    get "media/native", to: "media#native", as: :media_native

    get "strategies",                        to: "strategies#index",                  as: :strategies
    get "strategies/network_first",          to: "strategies#network_first",          as: :strategies_network_first
    get "strategies/cache_first",            to: "strategies#cache_first",            as: :strategies_cache_first
    get "strategies/stale_while_revalidate", to: "strategies#stale_while_revalidate", as: :strategies_stale_while_revalidate

    # Демо офлайн-фолбэка: страница ходит на намеренно медленный сервер,
    # SW не дожидается ответа за networkTimeout и подменяет её на /offline.
    get "offline_fallback", to: "offline_fallback#index", as: :offline_fallback
  end
end
