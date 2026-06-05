class OfflineManifestController < ApplicationController
  def index
    render json: pages
  end

  private

  def pages
    [
      { url: offline_path,                                 label: "Офлайн-страница" },
      { url: demos_media_path,                             label: "Media — список" },
      { url: demos_media_image_path,                       label: "Media — картинка" },
      { url: demos_media_audio_path,                       label: "Media — аудио" },
      { url: demos_media_video_path,                       label: "Media — видео" },
      { url: "/media/image.png",                           label: "Файл — картинка" },
      { url: "/media/audio.mp3",                           label: "Файл — аудио" },
      { url: "/media/video.mp4",                           label: "Файл — видео" },
      { url: demos_strategies_path,                        label: "Стратегии" },
      { url: demos_strategies_network_first_path,          label: "networkFirst" },
      { url: demos_strategies_cache_first_path,            label: "cacheFirst" },
      { url: demos_strategies_stale_while_revalidate_path, label: "staleWhileRevalidate" }
    ]
  end
end
