# Erdős Problem 607: the number of line-multiplicity spectra of n points is exp(O(√n))

**Label: unconditional classical formalization (port) — not novel mathematics,
not statement-only, not conditional, not a reduction.**

For a finite set P of points of the real plane, its multiplicity spectrum is the set of the numbers of points of P on the lines that P determines, and F(n) is the number of spectra realised by n-point sets. Erdős Problem 607 asks whether F(n) <= exp(O(√n)); Szemerédi and Trotter proved that it is. This project contains a Lean proof that there is an absolute constant C > 0 with F(n) <= exp(C √n) for all large n, with no hypothesis. The Lean proof is Boris Alexeev's formalisation from his lean-proofs repository, ported without mathematical change to a current Lean and Mathlib.

## Scope

Formalized: the existence of an absolute constant C > 0 such that F(n) <= exp(C √n) for all sufficiently large n, as the theorem Erdos607.erdos_607. Not formalized: the matching lower bound F(n) >= exp(c √n).

The registered theorem is `Erdos607.erdos_607` (see `comparator.json`).
`Challenge.lean` is the statement and its definitions verbatim from Boris
Alexeev's [plby/lean-proofs](https://github.com/plby/lean-proofs) formalisation
at commit `8822f7ddef30fadbd92e1c6ab4ed897af356af5e`, with the proof replaced
by `sorry` as the Palomar comparator layout requires; `Solution/` is the port
of that proof to Lean/Mathlib `v4.35.0-rc2`, with every build change listed in
`PORT-CHANGES.md`. No statement and no definition was changed in the port.

Note: `google-deepmind/formal-conjectures` has no
`FormalConjectures/ErdosProblems/607.lean` file (checked against upstream
`main`, December 2026), so there is no formal-conjectures statement to
byte-match; the statement here is Alexeev's, for
[Erdős Problem 607](https://www.erdosproblems.com/607).

Attribution and provenance are recorded in `formalization.yaml`: the Lean
proof is Boris Alexeev's (AI-generated, as recorded there), the underlying
mathematics is the cited literature result, and this repository is only the
port and packaging. License: Apache-2.0 (see `LICENSE`).

## Verify

```bash
python3 scripts/check-lean-sources.py
lake exe cache get
lake build Solution
```

CI (`.github/workflows/ci.yml`) builds `Solution` and audits
`#print axioms Erdos607.erdos_607`, requiring only the standard axioms
`propext`, `Classical.choice`, `Quot.sound` and no `sorry`.
