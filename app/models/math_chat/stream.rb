module MathChat
  module Stream
    module_function

    def for(prompt:)
      response_for(prompt).scan(/.{1,24}(?:\s+|$)|\n/)
    end

    def response_for(prompt)
      normalized = prompt.to_s.downcase

      case normalized
      when /x''|x\^?2|differential|ode/
        <<~TEXT
          Let's stabilize the differential-equation attempt.

          1. Assume a trial solution of the form e^(rt).
          2. Substitute into x'' + 4x = 0 to get r^2 + 4 = 0.
          3. Solve the characteristic equation: r = ±2i.
          4. Convert the imaginary roots into the real basis.

          Final form:
          x(t) = C1 cos(2t) + C2 sin(2t)
        TEXT
      when /differentiat|deriv|sin/
        <<~TEXT
          Start by separating the product.

          f(x) = x^3
          g(x) = sin(x)

          Product rule:
          d/dx[f(x)g(x)] = f'(x)g(x) + f(x)g'(x)

          So the derivative is:
          3x^2 sin(x) + x^3 cos(x)
        TEXT
      else
        <<~TEXT
          Treat the prompt like a notebook state machine.

          1. Name the objects you are solving for.
          2. State the governing rule or transform.
          3. Reduce the problem into one algebraic move at a time.
          4. Finish with a result line and a quick intuition check.

          Ask for a derivative, Laplace transform, proof sketch, or ODE and I will stream a tighter walkthrough.
        TEXT
      end
    end
  end
end
