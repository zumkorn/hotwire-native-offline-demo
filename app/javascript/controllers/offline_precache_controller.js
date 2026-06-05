import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { src: String, urls: Array }

  connect() {
    if (this.hasUrlsValue && this.urlsValue.length > 0) {
      this.preloadUrls()
    } else if (this.hasSrcValue) {
      this.reloadManifest()
    }
  }

  async preloadUrls() {
    const registration = await navigator.serviceWorker?.ready
    registration?.active?.postMessage({
      action: "preloadResources",
      params: { urls: this.urlsValue }
    })
  }

  async reloadManifest() {
    const registration = await navigator.serviceWorker?.ready
    registration?.active?.postMessage({
      action: "reloadManifest",
      params: { src: this.srcValue }
    })
  }
}
