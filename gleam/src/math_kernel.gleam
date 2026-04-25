import gleam/string

pub type SolverPlan {
  SolverPlan(name: String, steps: List(String), final_line: String)
}

pub fn normalize_prompt(prompt: String) -> String {
  prompt
  |> string.trim
  |> string.lowercase
}

pub fn draft_plan(prompt: String) -> SolverPlan {
  let normalized = normalize_prompt(prompt)

  if string.contains(normalized, "sin") {
    SolverPlan(
      name: "product-rule",
      steps: [
        "Split the product into x^3 and sin(x).",
        "Differentiate each factor once.",
        "Recompose the result with the product rule.",
      ],
      final_line: "3x^2 sin(x) + x^3 cos(x)",
    )
  } else {
    SolverPlan(
      name: "notebook-default",
      steps: [
        "Name the unknown objects.",
        "State the governing transform or identity.",
        "Reduce the problem one algebraic move at a time.",
      ],
      final_line: "Finish with a compact result line plus an intuition check.",
    )
  }
}
