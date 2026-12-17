import Game.Metadata

/-!
# Small *teaching* models used in the cryptography proof game

Everything below is deliberately finite and tiny. One-bit OTP identities are exact
for that model. A repeated-bit PRG, the deterministic encryptor, and the lossy hash
are intentionally INSECURE counterexamples. Other statements use hypotheses to
represent assumptions from the lectures. These are not formalizations of full
IND-CPA, IND-CCA, or computational indistinguishability security experiments.
-/

namespace Crypto

/-- Encrypt one bit with a one-bit one-time pad. -/
def otpEncrypt (message key : Bool) : Bool := Bool.xor message key

/-- Decrypt a one-bit one-time-pad ciphertext. -/
def otpDecrypt (ciphertext key : Bool) : Bool := Bool.xor ciphertext key

/-- A 2-of-2 XOR secret split: either share alone reveals nothing in the intended random-pad model. -/
def splitSecret (secret pad : Bool) : Bool × Bool :=
  (pad, Bool.xor secret pad)

/-- Reconstruct a two-share XOR secret. -/
def reconstruct (shares : Bool × Bool) : Bool :=
  Bool.xor shares.1 shares.2

/-- A toy generator that is manifestly not pseudorandom; it always repeats its bit. -/
def repeatedPRG (seed : Bool) : Bool × Bool := (seed, seed)

/-- A distinguisher that tests whether two output bits are identical. -/
def repeatDistinguisher (output : Bool × Bool) : Bool :=
  decide (output.1 = output.2)

/-- A deliberately insecure deterministic encryption scheme. -/
def deterministicEncrypt (message : Bool) : Bool := message

/-- Flip a bit. -/
def flip (bit : Bool) : Bool := Bool.xor bit true

/-- One-bit CBC-like block transformation; demonstrates algebra, not security. -/
def chainEncrypt (message previous key : Bool) : Bool :=
  otpEncrypt (Bool.xor message previous) key

/-- Inverse for one-bit CBC-like block transformation. -/
def chainDecrypt (ciphertext previous key : Bool) : Bool :=
  Bool.xor (otpDecrypt ciphertext key) previous

/-- A deliberately simple key-dependent tag. This is NOT a secure MAC construction. -/
def toyTag (key message : Bool) : Bool := Bool.xor key message

/-- Check the toy tag by recomputing it. -/
def toyVerify (key message tag : Bool) : Bool :=
  decide (toyTag key message = tag)

/-- An intentionally collision-prone one-bit hash of a two-bit message. -/
def lossyHash (message : Bool × Bool) : Bool := message.1

end Crypto
