# All levels


## Proof tools and security statements

1. **Reflexivity** — A proof begins with a goal. Equality of an object with itself is definitional reflexivity.
2. **Use a hypothesis** — The local context contains an assumption `h : P`. To prove `P`, supply exactly that proof.
3. **Implication means a function** — To prove `P → Q`, assume `P` and construct `Q`. Here `P` alone suffices.
4. **Conjunction, both parts** — The security requirement `Correct ∧ Secret` needs a proof of each conjunct.
5. **An OR case split** — To prove something from `P ∨ Q`, inspect both possibilities. This is how case analyses work in attacks.
6. **Universal claims** — A security statement commonly quantifies over all messages or all adversaries. Instantiate a `∀` hypothesis.
7. **Negation as contradiction** — To prove `¬ P`, assume `P` and obtain `False`. This pattern recurs in reductions.

## Games, distinguishers and bad events

1. **Same experiment, same observation** — A distinguisher is a function of its transcript. If two transcripts are equal, any distinguisher gives the same answer.
2. **A short game hop** — Hybrid arguments relate game 0 to game 1, then game 1 to game 2. Equality is transitive.
3. **What a bad event excludes** — Suppose real and ideal games agree whenever `good ω` occurs. If their outputs differ, `good ω` cannot have occurred.
4. **A union is an OR** — An event is often a set of outcomes. Membership in `A ∪ B` is represented by `A ω ∨ B ω`.
5. **A bound survives a game hop** — When bounding a quantity by an intermediate quantity, use transitivity of ≤.

## One-time pads and key reuse

1. **Encrypt and decrypt** — For XOR, applying the SAME pad twice cancels it. Prove correctness for all one-bit messages and pads.
2. **Key and message swap** — One-bit XOR encryption is symmetric in its two arguments. This is an algebraic identity, not a secrecy statement.
3. **A known plaintext reveals the pad** — Given known plaintext and its ciphertext, XOR gives back the key used for that one-time pad.
4. **Two-time pad leakage** — With the same key used twice, XOR of ciphertexts equals XOR of plaintexts.
5. **Ciphertext flip changes plaintext** — Flipping an XOR ciphertext bit flips the recovered plaintext bit. This is malleability, not a CCA-secure property.

## Threshold secret sharing

1. **The first share is the pad** — In a 2-of-2 XOR split, the first share is the randomly chosen pad.
2. **Reconstruction from both shares** — XORing the two shares recovers the secret.
3. **Share alone cannot determine a unique secret** — For the same first share `pad`, we can construct different second shares for the two possible secrets.
4. **The second share can be any bit** — For any pad bit, there is some secret whose second share equals `true`.

## PRGs, PRFs and distinguishers

1. **A generator is a function** — The example generator outputs two bits from one bit of seed; it just repeats the seed.
2. **The simple distinguisher always accepts** — Our test checks whether the two bits are identical. It always accepts outputs of the repeated-bit generator.
3. **But a mixed pair is rejected** — The same test rejects the output `(false, true)`, which is possible under a uniformly random 2-bit output.
4. **Different functions need a distinguishing input** — Two Boolean functions are equal if they agree at every input; `funext` proves this extensionality.
5. **Fixing the key gives a function** — Given a keyed function `F`, fixing the key `k` produces the ordinary function of inputs `x`.

## CPA, block modes and CCA

1. **Deterministic schemes can leak the message** — Our deliberately insecure encryption is the identity function. Encrypting `false` and `true` yields distinct results.
2. **CBC-like round-trip** — A one-bit chained block encrypts `message XOR previous` then XORs a key. Prove that decryption inverts it.
3. **The previous ciphertext matters** — For CBC-like decryption, use the same previous block/IV as encryption.
4. **Tampering is visible algebraically** — The one-bit OTP is malleable: flipping the message before encryption is the same as flipping the ciphertext after encryption.
5. **An oracle exposes information** — If an oracle returns the plaintext of any permitted ciphertext, applying it to an encrypted message recovers that message.

## MACs, collision resistance and hashing

1. **A valid MAC verifies** — Our toy tag is key XOR message. Verify recomputes this tag.
2. **A flipped tag fails** — Keeping the message fixed while flipping the tag invalidates it.
3. **Simultaneously flipping both passes!** — Our toy MAC is vulnerable: flipping the message AND the tag preserves acceptance.
4. **A collision in a lossy hash** — Two distinct two-bit inputs share the first bit; our toy hash discards the second bit.
5. **The hash is not injective** — A collision disproves injectivity. Formalize that the hash cannot be injective.

## Diffie-Hellman, encryption and signatures

1. **Exponent order begins with commutativity** — Diffie-Hellman symmetry uses the fact that multiplying private exponents commutes.
2. **The DH shared-secret equation** — Assume the defining exponentiation law `(g^a)^b = g^(a*b)` for an abstract `power`. Derive that Alice and Bob agree.
3. **Encapsulation-decapsulation correctness** — Given correctness of a key encapsulation mechanism for all keys, instantiate it for one key.
4. **Public-key encryption correctness** — Encryption under the public key must decrypt under its matching private key to the original message.
5. **A signature verifies** — For a correctly generated signature, the public verifier should return `true`.
6. **A signature exists for a legitimate message** — Construct an existential witness: the signature made with the secret key.

## Zero knowledge, PQC and MPC

1. **Exhibiting a witness** — A proof of existence is a pair: a witness and evidence that it satisfies a predicate.
2. **Transcript equality fools every test** — If a simulated transcript equals a real transcript, every Boolean distinguisher produces the same output.
3. **MPC XOR sharing is associative** — Three parties holding XOR shares can reconstruct regardless of which pair is combined first.
4. **LWE-like expression: regroup the noise** — This deliberately simplified natural-number expression illustrates keeping the linear term and the error term straight.
5. **The proof capstone** — Combine correct reconstruction with a claim about a verified property, using function application.
