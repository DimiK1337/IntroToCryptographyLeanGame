import Game.Levels.Beyond.L01_Exhibiting_a_witness

World "Beyond"
Level 2
Title "Transcript equality fools every test"

Introduction "
**Reading:** lecture(s) 15, 16, 17, in the accompanying merged PDF.

If a simulated transcript equals a real transcript, every Boolean distinguisher produces the same output.

**Hint:** Rewrite with `h`.
"

/-- If a simulated transcript equals a real transcript, every Boolean distinguisher produces the same output. -/
Statement (Transcript : Type) (real simulated : Transcript)
  (h : real = simulated) (D : Transcript → Bool) :
  D real = D simulated := by
  rw [h]

Conclusion "Actual zero knowledge generally asks for indistinguishable distributions, not identical transcript values."
