import Game.Levels.Encryption.L01_Deterministic_schemes_can_leak_the_message

World "Encryption"
Level 2
Title "CBC-like round-trip"

Introduction "
**Reading:** lecture(s) 07, 08, 09, in the accompanying merged PDF.

A one-bit chained block encrypts `message XOR previous` then XORs a key. Prove that decryption inverts it.

**Hint:** Eight Boolean cases suffice.
"

/-- A one-bit chained block encrypts `message XOR previous` then XORs a key. Prove that decryption inverts it. -/
Statement (message previous key : Bool) :
  Crypto.chainDecrypt (Crypto.chainEncrypt message previous key) previous key = message := by
  cases message <;> cases previous <;> cases key <;> rfl

Conclusion "This checks correctness of the toy chaining equation, NOT security of real CBC."
