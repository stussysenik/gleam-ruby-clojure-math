class WorkspaceController < ApplicationController
  def show
    @messages = MathChat::Catalog.seed_messages
    @example_prompts = MathChat::Catalog.example_prompts
    @context_cards = MathChat::Catalog.context_cards
  end
end
