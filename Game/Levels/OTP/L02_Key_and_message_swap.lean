import Game.Levels.OTP.L01_Encrypt_and_decrypt

World "OTP"
Level 2
Title "Key and message swap"

Introduction "
**Reading:** lecture(s) 01, 02, in the accompanying merged PDF.

One-bit XOR encryption is symmetric in its two arguments. This is an algebraic identity, not a secrecy statement.

**Hint:** There are four possibilities.
"

/-- One-bit XOR encryption is symmetric in its two arguments. This is an algebraic identity, not a secrecy statement. -/
Statement (message key : Bool) :
  Crypto.otpEncrypt message key = Crypto.otpEncrypt key message := by
  cases message <;> cases key <;> rfl

Conclusion "Commutativity matters in rearranging encryption equations."
