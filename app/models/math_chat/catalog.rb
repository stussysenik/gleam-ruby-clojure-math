module MathChat
  module Catalog
    module_function

    def seed_messages
      [
        message(
          role: :system,
          title: "Attempt lineage",
          body: "This notebook merges three prior threads: graph-first math notes, streaming chat interaction, and Carbon-led interface discipline."
        ),
        message(
          role: :user,
          title: "Current target",
          body: "Build me a streaming chat-style math app with Gleam, Rails, and a Clojure-first XTDB path."
        ),
        message(
          role: :assistant,
          title: "Foundation pass",
          body: "Rails is hosting the shell first. Gleam owns deterministic solver kernels. Clojure owns the history/query boundary. The first UI slice proves transcript, streaming, and token discipline."
        )
      ]
    end

    def example_prompts
      [
        "Solve x'' + 4x = 0",
        "Differentiate x^3 * sin(x)",
        "Explain Laplace transform intuition"
      ]
    end

    def context_cards
      [
        {
          eyebrow: "Rails host",
          title: "Streaming shell",
          body: "Server-rendered transcript, SSE streaming loop, and a quiet composer rail."
        },
        {
          eyebrow: "Gleam kernel",
          title: "Deterministic math primitives",
          body: "Pure normalization and solver steps live in a separate workspace so symbolic rules do not disappear into UI glue."
        },
        {
          eyebrow: "Clojure + XTDB",
          title: "History and retrieval",
          body: "Transcript versions, derivation provenance, and notebook memory are planned against a Clojure-first XTDB boundary."
        }
      ]
    end

    def message(role:, title:, body:)
      { role:, title:, body: }
    end
  end
end
