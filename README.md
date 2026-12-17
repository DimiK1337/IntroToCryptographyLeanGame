# Cryptography Proof Quest — Lean 4 Game Server project

A 47-level proof game across 9 worlds, designed using the material in
`Foundations of Cryptography` (2026), lectures 00–18, and inspired by the HHU Lean
Number Theory Game. Every level is a `Statement ... := by` with a **real Lean proof**.
The server, not a simulated JavaScript answer matcher, checks the player's input.

## Important: deployment required

This ZIP is a **game-content overlay**, not a stand-alone webpage or compiled Lean
installation. To play in the HHU Lean Game Server interface, it must be placed in
a project created from the current GameSkeleton template and built/published. We
could not run `lake build` in the current environment, so exact Lean compatibility
is not certified. The current GameSkeleton uses Lean 4 `v4.36.0` as of Dec 2026;
retain the template's actual `lean-toolchain` and `lakefile.lean`.

### Publish using the existing Lean Game Server

1. Visit <https://github.com/hhu-adam/GameSkeleton> and click **Use this template**
   → **Create a new repository**. Use a name such as `cryptography-proof-quest`.
2. Clone your new repo (or open it in a GitHub Codespace).
3. Run `./install_into_template.sh /path/to/your/new/repo` from this ZIP, or
   copy **`Game.lean`** and the **`Game/`** directory over the template files.
   Remove old template `Game/Levels/HelloWorld*` files if present;
   keep the template's `lakefile.lean`, `.github`, `.devcontainer`, and toolchain.
4. Commit/push the changes. The template's GitHub Action should build the project.
   If building locally, run:
   ```bash
   lake update -R
   lake build
   ```
5. The successful action should provide an import URL. The documented URL format is
   `https://adam.math.hhu.de/import/trigger/YOUR_GITHUB_USERNAME/YOUR_REPO_NAME`.
6. Play at `https://adam.math.hhu.de/#/g/YOUR_GITHUB_USERNAME/YOUR_REPO_NAME`.

Official guidance:
* <https://www.leanprover.cn/lean4game/game-development/create_game/>
* <https://www.leanprover.cn/lean4game/getting-started/publish_game/>

### Practice without publishing

Once the template dependencies are installed, open `Practice/Logic.lean`
and then the other `Practice/*.lean` files in VS Code with the Lean 4 extension.
These contain the same 47 problems with **blank `sorry` proofs**. Replace each
`sorry` with tactics, while the Lean InfoView shows your goal state. The
`Game/Levels/*.lean` files contain reference proofs, so avoid opening those
if you want to try independently.

## Worlds and lecture crosswalk

- **1. Proof tools and security statements** (7 levels) — lectures 00, 02
- **2. Games, distinguishers and bad events** (5 levels) — lectures 02, 04
- **3. One-time pads and key reuse** (5 levels) — lectures 01, 02
- **4. Threshold secret sharing** (4 levels) — lectures 03
- **5. PRGs, PRFs and distinguishers** (5 levels) — lectures 04, 05, 06
- **6. CPA, block modes and CCA** (5 levels) — lectures 07, 08, 09
- **7. MACs, collision resistance and hashing** (5 levels) — lectures 10, 11
- **8. Diffie-Hellman, encryption and signatures** (6 levels) — lectures 12, 13, 14
- **9. Zero knowledge, PQC and MPC** (5 levels) — lectures 15, 16, 17

## Game design / scope

- True Lean tactics: `rfl`, `exact`, `intro`, `constructor`, `cases`, `rw`,
  `funext`, `decide`, `apply`, and `have`.
- Attacker/game concepts are represented through predicates, output equality,
  counterexamples, and assumed algebraic laws. There is NO formalization of
  probability measures, random-oracle distributions, negligible functions, or
  actual IND-CPA/IND-CCA computational security.
- Deliberately insecure examples: repeated-bit generator, identity encryptor,
  XOR tag, lossy hash. They teach **what goes wrong** rather than asserting
  security.
- Some levels duplicate an algebraic goal with a different context, to reinforce
  proof-state reading and map it to CPA, CCA, and CBC terminology.
- The original lecture PDFs and practice exams are not redistributed in this ZIP.

## File layout

```
Game.lean                    # game entry point / dependency graph
Game/Core.lean               # teaching definitions
Game/Levels/<World>.lean     # world introduction
Game/Levels/<World>/LXX...   # individual levels with verified-in-source solutions
```

## Testing status

Files were statically generated and checked for expected imports and counts.
A real Lean 4 / GameServer toolchain was unavailable here, so no successful
Lean compilation is claimed. If `lake build` exposes a compatibility issue,
use the current template and the guide above to address it.
