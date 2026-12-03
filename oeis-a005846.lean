import Mathlib

/-!
# A005846: Primes of the form k^2 + k + 41.

Source: https://oeis.org/A005846
Credit: @liuling023

The problem statement is the comment by T. D. Noe (Aug 31 2009) on A005846:

  Contrary to the last comment, Mollin's Theorem 2.1 shows that any A is possible
  if the Prime k-tuples Conjecture is assumed.

The comment it answers (Luis Rodriguez, Jun 22 2008) fixes what A and B are: a
polynomial of the form n^2 + n + B gives primes for n = 0, ..., A, and the question is
how large that run length A can be. So `main` states: assuming the Prime k-tuples
Conjecture, every A is possible -- for each A there is a B such that n^2 + n + B is
prime for all n = 0, ..., A.

Mollin's Theorem 2.1 is the attribution of a proof, not part of the proposition, so it
does not appear in the statement; the theorem body stays `sorry`.

Reading choices fixed by that preceding comment: the constant B of the quadratic is a
natural number, and n ranges over the integers 0, ..., A.

`PrimeTuplesConjecture` below is the Prime k-tuples Conjecture (Dickson's form) as
formalised in FormalConjectures/Paper/PrimeTuples.lean, inlined here because a
statement file may import Mathlib only.
-/

namespace OMA.S_oeis_a005846

/-- The Prime k-tuples Conjecture: for any `k ≥ 2`, positive integers `aᵢ` and integers
`bᵢ`, if for every prime `p` there is `n` with `p ∤ ∏ i, (aᵢ n + bᵢ)`, then there are
infinitely many `n` for which all `aᵢ n + bᵢ` are prime. -/
def PrimeTuplesConjecture : Prop :=
  ∀ (k : ℕ), 2 ≤ k → ∀ (a : Fin k → ℕ+) (b : Fin k → ℕ),
    (∀ p : ℕ, p.Prime → ∃ n : ℕ, ¬ p ∣ ∏ i : Fin k, ((a i : ℕ) * n + b i)) →
    Set.Infinite {n : ℕ | ∀ i : Fin k, ((a i : ℕ) * n + b i).Prime}

theorem main :
    PrimeTuplesConjecture →
      ∀ A : ℕ, ∃ B : ℕ, ∀ n : ℕ, n ≤ A → (n ^ 2 + n + B).Prime := by
  sorry

end OMA.S_oeis_a005846
