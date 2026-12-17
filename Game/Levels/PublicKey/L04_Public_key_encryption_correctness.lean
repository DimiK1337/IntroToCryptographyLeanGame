import Game.Levels.PublicKey.L03_Encapsulation_decapsulation_correctness

World "PublicKey"
Level 4
Title "Public-key encryption correctness"

Introduction "
**Reading:** lecture(s) 12, 13, 14, in the accompanying merged PDF.

Encryption under the pk key must decrypt under its matching private key to the original message.

**Hint:** Instantiate the hypothesis with the message.
"

/-- Encryption under the pk key must decrypt under its matching private key to the original message. -/
Statement (M PK SK C : Type) (enc : PK → M → C) (dec : SK → C → M)
  (pk : PK) (secret : SK) (message : M)
  (hcorrect : ∀ m, dec secret (enc pk m) = m) :
  dec secret (enc pk message) = message := by
  exact hcorrect message

Conclusion "This models correctness, not one-time or many-time confidentiality."
