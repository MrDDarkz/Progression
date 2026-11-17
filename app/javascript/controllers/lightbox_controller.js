import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="lightbox"
export default class extends Controller {
  connect() {
    console.log("Lightbox loaded")
  }
  open(event) {
    console.log("opened")
    const url = event.currentTarget.dataset.lightboxUrl

    const overlay = document.createElement("div")
    overlay.className = "fixed inset-0 flex items-center justify-center cursor-zoom-out opacity-0 bg-black/0 transition duration-300"

    const image = document.createElement("img")
    image.src = url
    image.className = "max-w-[95vw] max-h-[80vh] object-contain scale-85 transition duration-300 ease-in-out"

    overlay.appendChild(image)
    document.body.appendChild(overlay)

    requestAnimationFrame(() => {
      overlay.classList.replace("opacity-0", "opacity-100")
      overlay.classList.replace("bg-black/0", "bg-black/50")
      image.classList.replace("scale-85", "scale-100")
    })

    overlay.addEventListener("click", () => this.close(overlay, image))
  }
  close(overlay, image) {
    overlay.classList.replace("opacity-100", "opacity-0")
    overlay.classList.replace("bg-black/50", "bg-black/0")
    image.classList.replace("scale-100", "scale-85")

    overlay.addEventListener("transitionend", () => { overlay.remove() }, { once: true })
  }
}
