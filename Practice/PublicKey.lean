import Game.Core

/-!
# Diffie-Hellman, encryption and signatures

Actual beginner exercises. Replace each `sorry` with proof tactics,
then inspect the Lean 4 InfoView for goal states and diagnostics.
-/


-- Level 1: Exponent order begins with commutativity
-- Hint: Use `Nat.mul_comm`.
example (alice bob : Nat) : alice * bob = bob * alice := by
  sorry


-- Level 2: The DH shared-secret equation
-- Hint: Rewrite both sides using `hpow`, then commute the exponents.
example (power : Nat → Nat → Nat) (g alice bob : Nat)
  (hpow : ∀ x y, power (power g x) y = power g (x * y)) :
  power (power g alice) bob = power (power g bob) alice := by
  sorry


-- Level 3: Encapsulation-decapsulation correctness
-- Hint: Apply `hcorrect` to `key`.
example (K C : Type) (encaps : K → C) (decaps : C → K)
  (hcorrect : ∀ k, decaps (encaps k) = k) (key : K) :
  decaps (encaps key) = key := by
  sorry


-- Level 4: Public-key encryption correctness
-- Hint: Instantiate the hypothesis with the message.
example (M PK SK C : Type) (enc : PK → M → C) (dec : SK → C → M)
  (public : PK) (secret : SK) (message : M)
  (hcorrect : ∀ m, dec secret (enc public m) = m) :
  dec secret (enc public message) = message := by
  sorry


-- Level 5: A signature verifies
-- Hint: Apply the universal correctness hypothesis.
example (M SK PK S : Type)
  (sign : SK → M → S) (verify : PK → M → S → Bool)
  (sk : SK) (pk : PK) (message : M)
  (hcorrect : ∀ m, verify pk m (sign sk m) = true) :
  verify pk message (sign sk message) = true := by
  sorry


-- Level 6: A signature exists for a legitimate message
-- Hint: Supply the witness `sign sk m`.
example (M SK S : Type) (sign : SK → M → S)
  (sk : SK) (m : M) : ∃ sig : S, sig = sign sk m := by
  sorry
