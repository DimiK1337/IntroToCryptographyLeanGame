import Game.Core

/-!
# Zero knowledge, PQC and MPC

Actual beginner exercises. Replace each `sorry` with proof tactics,
then inspect the Lean 4 InfoView for goal states and diagnostics.
-/


-- Level 1: Exhibiting a witness
-- Hint: Construct an existential pair.
example (W : Type) (Valid : W → Prop) (w : W) (hw : Valid w) :
  ∃ candidate : W, Valid candidate := by
  sorry


-- Level 2: Transcript equality fools every test
-- Hint: Rewrite with `h`.
example (Transcript : Type) (real simulated : Transcript)
  (h : real = simulated) (D : Transcript → Bool) :
  D real = D simulated := by
  sorry


-- Level 3: MPC XOR sharing is associative
-- Hint: Eight Boolean cases cover the identity.
example (a b c : Bool) :
  Bool.xor (Bool.xor a b) c = Bool.xor a (Bool.xor b c) := by
  sorry


-- Level 4: LWE-like expression: regroup the noise
-- Hint: Use commutativity of addition.
example (a secret error : Nat) :
  (a * secret) + error = error + (a * secret) := by
  sorry


-- Level 5: The proof capstone
-- Hint: Apply `sound` to `w` and `proof`.
example (W : Type) (accepted : W → Prop) (sound : ∀ w, accepted w → True)
  (w : W) (proof : accepted w) : True := by
  sorry
