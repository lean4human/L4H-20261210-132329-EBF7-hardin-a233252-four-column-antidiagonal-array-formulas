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
  unfold HardinA233251TriangleStrip.widthLegal HardinA233252.legal
  have unseen : (false : Bool) ≠ true := by decide
  constructor
  · rintro ⟨htop, hrows, hbonds, hnormal⟩
    refine ⟨htop, hrows, hbonds, ?_⟩
    unfold HardinA233251TriangleStrip.widthNormal at hnormal
    intro i j
    obtain ⟨hOne, hTwo⟩ := hnormal i j
    exact ⟨fun hlabel => (hOne hlabel).resolve_left unseen,
      fun hlabel => (hTwo hlabel).resolve_left unseen⟩
  · rintro ⟨htop, hrows, hbonds, hnormal⟩
    refine ⟨htop, hrows, hbonds, ?_⟩
    unfold HardinA233251TriangleStrip.widthNormal
    intro i j
    obtain ⟨hOne, hTwo⟩ := hnormal i j
    exact ⟨fun hlabel => Or.inr (hOne hlabel),
      fun hlabel => Or.inr (hTwo hlabel)⟩

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, ← hardinA233252_count_eq] using
    HardinA233252TriangleStrip.result
