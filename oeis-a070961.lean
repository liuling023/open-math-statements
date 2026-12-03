import Mathlib

/-!
# A070961: a(n) = Card{ k<=n | bigomega(k) != bigomega(n) }.

Source: https://oeis.org/A070961
Credit: @liuling023

The only propositional content of the OEIS entry is its single comment:

  Conjecture: lim (+) n ->infinity a(n)/n = 1 and lim (-) n ->infinity a(n)/n = 0,7....

Read here with lim (+) = limsup and lim (-) = liminf (the notation the entry uses), and
with the decimal comma of the source read as a decimal point, so that 0,7.... becomes 7/10.
The source supplies no further digits of that constant.

Do not prove it here: the theorem body stays sorry.
-/

namespace OMA.S_oeis_a070961

/-- bigomega(n) = Omega(n), the number of prime factors of n counted with multiplicity
(OEIS A001222); this is Mathlib's `ArithmeticFunction.cardFactors`. -/
abbrev bigOmega (n : ℕ) : ℕ := ArithmeticFunction.cardFactors n

/-- A070961: a(n) = Card{ k <= n | bigomega(k) != bigomega(n) }, the count over 1 <= k <= n. -/
def a (n : ℕ) : ℕ := ((Finset.Icc 1 n).filter (fun k => bigOmega k ≠ bigOmega n)).card

/-- Conjecture: limsup a(n)/n = 1 and liminf a(n)/n = 7/10. -/
theorem main :
    Filter.limsup (fun n : ℕ => (a n : ℝ) / (n : ℝ)) Filter.atTop = 1 ∧
      Filter.liminf (fun n : ℕ => (a n : ℝ) / (n : ℝ)) Filter.atTop = 7 / 10 := by
  sorry

end OMA.S_oeis_a070961
