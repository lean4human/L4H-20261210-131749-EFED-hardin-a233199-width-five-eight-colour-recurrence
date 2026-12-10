-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.ComplementaryPairs.HardinA233199Recurrence

private theorem hardin233199_count_eq (n : ℕ) :
    Hardin233199Target.a n = D5.S3.Combinatorics.TraceAvoidingArrays.ComplementaryPairs.HardinA233199Recurrence.a n := by
  classical
  unfold Hardin233199Target.a D5.S3.Combinatorics.TraceAvoidingArrays.ComplementaryPairs.HardinA233199Recurrence.a
  apply congrArg Finset.card
  apply Finset.ext
  intro A
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] <;> exact Iff.rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  simpa only [hardin233199_count_eq] using D5.S3.Combinatorics.TraceAvoidingArrays.ComplementaryPairs.HardinA233199Recurrence.result n hn
