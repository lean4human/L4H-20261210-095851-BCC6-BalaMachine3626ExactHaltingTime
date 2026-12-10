-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S0.Computability.BinaryMachine.Machine3626

open D5.S0.Computability.BinaryMachine

private def toBalaCfg (c : Machine3626.Cfg) : BalaA393210.Cfg :=
  { state := match c.state with
      | .A => .A
      | .B => .B
    left := c.left
    right := c.right }

private theorem toBalaStep (c : Machine3626.Cfg) :
    BalaA393210.step (toBalaCfg c) = (Machine3626.step c).map toBalaCfg := by
  rcases c with ⟨state, left, right⟩
  cases left with
  | nil => cases state <;> rfl
  | cons bit rest => cases state <;> cases bit <;> cases right <;> rfl

private theorem toBalaTrace {t : ℕ} {c : Machine3626.Cfg}
    {outcome : Option Machine3626.Cfg} (trace : Machine3626.Trace t c outcome) :
    BalaA393210.Trace t (toBalaCfg c) (outcome.map toBalaCfg) := by
  induction trace with
  | zero c => exact BalaA393210.Trace.zero (toBalaCfg c)
  | cons transition rest ih =>
    exact BalaA393210.Trace.cons
      ((toBalaStep _).trans (congrArg (Option.map toBalaCfg) transition)) ih
  | crossing transition =>
    exact BalaA393210.Trace.crossing
      ((toBalaStep _).trans (congrArg (Option.map toBalaCfg) transition))

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  obtain ⟨t, trace, count⟩ := Machine3626.result n hn
  exact ⟨t, toBalaTrace trace, count⟩
