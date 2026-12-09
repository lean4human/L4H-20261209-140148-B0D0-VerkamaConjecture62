-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Permutation.Verkama62Result

theorem wishpool_solution : wishpool_target_prop := by
  intro n π hn havoid hconnected hdelete
  change (7 / 4 : ℚ) * n - 3 ≤
    (D5.S3.Combinatorics.Permutation.Verkama62Local.inversions π Finset.univ : ℚ)
  rw [← D5.S3.Combinatorics.Permutation.Verkama62Local.word_inversions π]
  exact D5.S3.Combinatorics.Permutation.Verkama62Local.result π hn havoid hconnected hdelete
