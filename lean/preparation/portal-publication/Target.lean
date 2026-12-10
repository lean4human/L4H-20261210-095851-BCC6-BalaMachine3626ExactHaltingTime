import Mathlib

open scoped BigOperators

inductive BalaA393210.State
  | A | B

/-- The left list begins at the scanned cell. Missing cells to the left are zero.
    The right list contains exactly the cells between the head and the fixed boundary. -/
structure BalaA393210.Cfg where
  state : BalaA393210.State
  left : List Bool
  right : List Bool

/-- Write the bit specified by the caller and move right in state B.
    An empty right list means this move crosses the boundary. -/
def BalaA393210.exitRight (writtenLeft right : List Bool) : Option BalaA393210.Cfg :=
  match right with
  | [] => none
  | b :: rest => some ⟨.B, b :: writtenLeft, rest⟩

/-- One simultaneous read, write, state change and move for machine 3626. -/
def BalaA393210.step : BalaA393210.Cfg → Option BalaA393210.Cfg
  | ⟨.A, [], right⟩ => some ⟨.A, [], false :: right⟩
  | ⟨.A, false :: left, right⟩ => some ⟨.A, left, false :: right⟩
  | ⟨.A, true :: left, right⟩ => BalaA393210.exitRight (true :: left) right
  | ⟨.B, [], right⟩ => some ⟨.A, [], true :: right⟩
  | ⟨.B, false :: left, right⟩ => some ⟨.A, left, true :: right⟩
  | ⟨.B, true :: left, right⟩ => BalaA393210.exitRight (false :: left) right

/-- A trace ending in none reaches the first boundary crossing.
    The crossing transition contributes one step. -/
inductive BalaA393210.Trace : ℕ → BalaA393210.Cfg → Option BalaA393210.Cfg → Prop
  | zero (c : BalaA393210.Cfg) : BalaA393210.Trace 0 c (some c)
  | cons {t : ℕ} {c d : BalaA393210.Cfg} {outcome : Option BalaA393210.Cfg}
      (transition : BalaA393210.step c = some d) (rest : BalaA393210.Trace t d outcome) :
      BalaA393210.Trace (t + 1) c outcome
  | crossing {c : BalaA393210.Cfg} (transition : BalaA393210.step c = none) :
      BalaA393210.Trace 1 c none

/-- Start on the least significant bit in state A at the right edge. -/
def BalaA393210.initial (n : ℕ) : BalaA393210.Cfg := ⟨.A, n.bits, []⟩

/-- Bala's exact halting-time formula in OEIS A393210. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    ∃ t : ℕ, BalaA393210.Trace t (BalaA393210.initial n) none ∧
      (t : ℤ) = ∑ d ∈ n.divisors,
        (∑ e ∈ d.divisors, (-1 : ℤ) ^ (e + 1) * ArithmeticFunction.moebius e) ^ 2 *
          (Nat.totient d : ℤ)
