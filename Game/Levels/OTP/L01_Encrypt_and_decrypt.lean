import Game.Core

World "OTP"
Level 1
Title "Encrypt and decrypt"

Introduction "
**Reading:** lecture(s) 01, 02, in the accompanying merged PDF.

For XOR, applying the SAME pad twice cancels it. Prove correctness for all one-bit messages and pads.

**Hint:** Split `message` and `key` into `true`/`false`.
"

/-- For XOR, applying the SAME pad twice cancels it. Prove correctness for all one-bit messages and pads. -/
Statement (message key : Bool) :
  Crypto.otpDecrypt (Crypto.otpEncrypt message key) key = message := by
  cases message <;> cases key <;> rfl

NewDefinition Crypto.otpEncrypt Crypto.otpDecrypt Crypto.flip

Conclusion "A complete correctness proof: all four Boolean cases are covered."
