import Game.Levels.OTP.L03_A_known_plaintext_reveals_the_pad

World "OTP"
Level 4
Title "Two-time pad leakage"

Introduction "
**Reading:** lecture(s) 01, 02, in the accompanying merged PDF.

With the same key used twice, XOR of ciphertexts equals XOR of plaintexts.

**Hint:** There are eight Boolean cases.
"

/-- With the same key used twice, XOR of ciphertexts equals XOR of plaintexts. -/
Statement (m1 m2 key : Bool) :
  Bool.xor (Crypto.otpEncrypt m1 key) (Crypto.otpEncrypt m2 key) =
  Bool.xor m1 m2 := by
  cases m1 <;> cases m2 <;> cases key <;> rfl

Conclusion "This is the key-reuse failure behind the two-time pad."
