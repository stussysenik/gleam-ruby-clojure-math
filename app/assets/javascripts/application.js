(function() {
  function appendMessage(transcript, role, title, body, streaming) {
    const article = document.createElement("article")
    article.className = "math-message math-message--" + role

    if (streaming) {
      article.classList.add("is-streaming")
    }

    const eyebrow = document.createElement("p")
    eyebrow.className = "math-message__eyebrow"
    eyebrow.textContent = role

    const heading = document.createElement("h3")
    heading.className = "cds--productive-heading-01"
    heading.textContent = title

    const content = document.createElement("p")
    content.className = "cds--body-long-01 math-message__body"
    content.textContent = body

    article.appendChild(eyebrow)
    article.appendChild(heading)
    article.appendChild(content)
    transcript.appendChild(article)
    transcript.scrollTop = transcript.scrollHeight

    return content
  }

  function mountChat(root) {
    const form = root.querySelector("[data-chat-form]")
    const prompt = root.querySelector("[data-chat-prompt]")
    const submit = root.querySelector("[data-chat-submit]")
    const status = root.querySelector("[data-chat-status]")
    const transcript = root.querySelector("[data-chat-transcript]")
    const exampleButtons = root.querySelectorAll("[data-chat-example]")

    if (!form || !prompt || !submit || !status || !transcript) {
      return
    }

    let stream = null

    function closeStream() {
      if (stream) {
        stream.close()
        stream = null
      }
    }

    exampleButtons.forEach((button) => {
      button.addEventListener("click", () => {
        prompt.value = button.dataset.prompt || ""
        prompt.focus()
      })
    })

    form.addEventListener("submit", (event) => {
      event.preventDefault()

      const value = prompt.value.trim()

      if (!value) {
        status.textContent = "Add a math prompt first."
        return
      }

      closeStream()
      appendMessage(transcript, "user", "Prompt", value, false)
      const assistantBody = appendMessage(transcript, "assistant", "Streaming pass", "", true)

      prompt.value = ""
      submit.disabled = true
      status.textContent = "Streaming response..."

      const streamUrl = root.dataset.streamUrl + "?prompt=" + encodeURIComponent(value)
      stream = new EventSource(streamUrl)

      stream.addEventListener("delta", (streamEvent) => {
        const payload = JSON.parse(streamEvent.data)
        assistantBody.textContent += payload.delta
        transcript.scrollTop = transcript.scrollHeight
      })

      stream.addEventListener("done", () => {
        assistantBody.closest(".math-message").classList.remove("is-streaming")
        submit.disabled = false
        status.textContent = "Stream complete."
        closeStream()
      })

      stream.onerror = () => {
        assistantBody.textContent += "\n\nStream interrupted."
        assistantBody.closest(".math-message").classList.remove("is-streaming")
        submit.disabled = false
        status.textContent = "Stream interrupted."
        closeStream()
      }
    })
  }

  document.addEventListener("DOMContentLoaded", function() {
    document.querySelectorAll("[data-chat-root]").forEach(mountChat)
  })
})()
