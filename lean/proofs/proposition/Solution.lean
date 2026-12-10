-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233252TriangleStrip

open D5.S3.Combinatorics.TraceAvoidingArrays

private theorem hardinA233252_count_eq (n : ℕ) :
    HardinA233252TriangleStrip.a n = HardinA233252.count n := by
  classical
  unfold HardinA233252TriangleStrip.a HardinA233252.count
  apply congrArg Finset.card
  apply Finset.ext
  intro A
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  have unseen : (false : Bool) ≠ true := by decide
  simp only [HardinA233251TriangleStrip.widthLegal,
    HardinA233251TriangleStrip.widthNormal, HardinA233125SquareStrip.rowLegal,
    HardinA233252.legal, HardinA233252.earlier, unseen, false_or] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, ← hardinA233252_count_eq] using
    HardinA233252TriangleStrip.result
