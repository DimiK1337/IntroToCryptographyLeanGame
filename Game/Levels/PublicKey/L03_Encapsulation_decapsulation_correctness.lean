import Game.Levels.PublicKey.L02_The_DH_shared_secret_equation

World "PublicKey"
Level 3
Title "Encapsulation-decapsulation correctness"

Introduction "
**Reading:** lecture(s) 12, 13, 14, in the accompanying merged PDF.

Given correctness of a key encapsulation mechanism for all keys, instantiate it for one key.

**Hint:** Apply `hcorrect` to `key`.
"

/-- Given correctness of a key encapsulation mechanism for all keys, instantiate it for one key. -/
Statement (K C : Type) (encaps : K → C) (decaps : C → K)
  (hcorrect : ∀ k, decaps (encaps k) = k) (key : K) :
  decaps (encaps key) = key := by
  exact hcorrect key

Conclusion "KEM correctness and KEM IND-CCA security are distinct properties."
