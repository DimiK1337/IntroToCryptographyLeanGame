import Game.Levels.OTP.L04_Two_time_pad_leakage

World "OTP"
Level 5
Title "Ciphertext flip changes plaintext"

Introduction "
**Reading:** lecture(s) 01, 02, in the accompanying merged PDF.

Flipping an XOR ciphertext bit flips the recovered plaintext bit. This is malleability, not a CCA-secure property.

**Hint:** Split on two Boolean values.
"

/-- Flipping an XOR ciphertext bit flips the recovered plaintext bit. This is malleability, not a CCA-secure property. -/
Statement (message key : Bool) :
  Crypto.otpDecrypt (Crypto.flip (Crypto.otpEncrypt message key)) key =
  Crypto.flip message := by
  cases message <;> cases key <;> rfl

Conclusion "Correctness does not imply resistance to ciphertext tampering."
