import Main

-- Riemann Hypothesis
#check riemannHypothesis

-- Generalized Riemann Hypothesis
#check LFunction_eq_zero_re

-- Using RH as an established theorem
theorem RH_on_my_Dell : RiemannHypothesis := by
  exact riemannHypothesis
