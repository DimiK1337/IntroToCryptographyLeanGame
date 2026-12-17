import Game.Levels.Sharing.L03_Share_alone_cannot_determine_a_unique_secret

World "Sharing"
Level 4
Title "The second share can be any bit"

Introduction "
**Reading:** lecture(s) 03, in the accompanying merged PDF.

For any pad bit, there is some secret whose second share equals `true`.

**Hint:** Case-split on `pad` and choose `true` or `false` accordingly.
"

/-- For any pad bit, there is some secret whose second share equals `true`. -/
Statement (pad : Bool) :
  ∃ secret : Bool, (Crypto.splitSecret secret pad).2 = true := by
  cases pad with
    | false => exact ⟨true, rfl⟩
    | true => exact ⟨false, rfl⟩

Conclusion "This finite existence property supports the intuition of a single share not fixing the secret."
