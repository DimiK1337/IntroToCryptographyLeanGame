import Game.Levels.Logic
import Game.Levels.Games
import Game.Levels.OTP
import Game.Levels.Sharing
import Game.Levels.Pseudorandom
import Game.Levels.Encryption
import Game.Levels.Authentication
import Game.Levels.PublicKey
import Game.Levels.Beyond

Title "Cryptography Proof Quest"
Introduction "
# Cryptography Proof Quest

Prove the structural ideas behind the **Foundations of Cryptography** lectures in real Lean 4.

Select a world, select a level, and fill in the tactic proof. Every accepted proof
is checked by the Lean kernel. Start with `rfl`, `intro`, and `exact` and work toward
one-time-pad correctness, distinguishers, game hops, malleability, hashes, signatures,
and zero-knowledge proof structure.

The Boolean examples and abstract assumptions are **teaching models**, not formal
proofs that real-world cryptographic constructions are secure.
"

Conclusion "You completed all proof worlds. Review the matching lecture slides and practice exam for full cryptographic security definitions."

Info "
Adapted as an independent educational exercise companion to the 2026 Foundations of Cryptography lecture slides by Sabine Oechsner.

Built for the **Lean Game Server / GameSkeleton** framework. Cryptographic toy models are in `Game/Core.lean`.

Source and installation instructions are in `README.md`. This project is not affiliated with the university or the Lean Game Server maintainers.
"

Languages "en"
CaptionShort "Write real Lean 4 proofs for cryptography"
CaptionLong "From logical games and one-time pads to PRGs, CCA, hash collisions, Diffie-Hellman and zero knowledge. Learn to prove miniature versions of cryptographic properties."
Dependency Logic → Games
Dependency Games → OTP
Dependency OTP → Sharing
Dependency Sharing → Pseudorandom
Dependency Pseudorandom → Encryption
Dependency Encryption → Authentication
Dependency Authentication → PublicKey
Dependency PublicKey → Beyond

MakeGame
