import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="submission-image-preview"
export default class extends Controller {
  static targets = ["input", "container"]

  connect() {
    console.log("Image preview is functional")
  }

  preview() {
    this.containerTarget.replaceChildren()

    Array.from(this.inputTarget.files).forEach(file => {
      const url = URL.createObjectURL(file)
      const image = document.createElement("img")
      image.src = url
      image.className = "rounded-lg h-96 m-2"
      this.containerTarget.appendChild(image)
    })
  }
}
