class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  # Skip the check for Hotwire Native — its WebView is always a modern WKWebView/WebView2.
  allow_browser versions: :modern, if: -> { !hotwire_native_app? }

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  helper_method :hotwire_native_app?

  private

  def hotwire_native_app?
    request.user_agent.to_s.include?("Hotwire Native")
  end
end
