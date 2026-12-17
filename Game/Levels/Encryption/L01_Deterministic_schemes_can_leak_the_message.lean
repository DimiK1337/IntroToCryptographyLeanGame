import Game.Core

World "Encryption"
Level 1
Title "Deterministic schemes can leak the message"

Introduction "
**Reading:** lecture(s) 07, 08, 09, in the accompanying merged PDF.

Our deliberately insecure encryption is the identity function. Encrypting `false` and `true` yields distinct results.

**Hint:** The proposition is decidable: try `decide`.
"

/-- Our deliberately insecure encryption is the identity function. Encrypting `false` and `true` yields distinct results. -/
Statement : Crypto.deterministicEncrypt false ≠ Crypto.deterministicEncrypt true := by
  decide

NewTactic decide

NewDefinition Crypto.deterministicEncrypt Crypto.chainEncrypt Crypto.chainDecrypt

Conclusion "This *toy* scheme is trivially distinguishable. The lecture explains why deterministic encryption cannot satisfy standard CPA security."
