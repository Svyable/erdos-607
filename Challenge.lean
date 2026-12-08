/- Original license: Apache 2.0. Note: This file has been modified. -/
/-
EXCERPT, MODIFIED. Excerpts of
https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/ErdosProblems/Erdos607.lean
and
https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/Util/IncidenceGeometry/IsAffineLine.lean
(Boris Alexeev's lean-proofs repository, Apache 2.0): the definitions used by the statement of
`Erdos607.erdos_607`, the two local instances they rely on, and that statement, verbatim, with their
docstrings. Changes: everything else is left out; the proof of the theorem is replaced by `sorry`; the
`module` header, the import, this notice and the module docstring below are new.
-/

module

public import Mathlib

/-!
# Erdős Problem 607: the statement

For a finite set `P` of points of the real plane, its multiplicity spectrum is the set of numbers of
points of `P` on the lines that `P` determines; `F n` is the number of spectra realised by `n`-point
sets. Erdős asked whether `F n ≤ exp (O (√n))`; Szemerédi and Trotter proved it. The statement below
asks for an absolute constant `C > 0` with `F n ≤ exp (C √n)` for all large `n`.
-/

@[expose] public section

def IsAffineLine (ℓ : AffineSubspace ℝ (EuclideanSpace ℝ (Fin 2))) : Prop :=
  (ℓ : Set (EuclideanSpace ℝ (Fin 2))).Nonempty ∧ Module.finrank ℝ ℓ.direction = 1

open Filter
open scoped BigOperators Real

noncomputable section

namespace Erdos607

local instance instDecidableProp (p : Prop) : Decidable p :=
  Classical.propDecidable p

/-- The real Euclidean plane. -/
abbrev Point := EuclideanSpace ℝ (Fin 2)

/-- Affine lines in the real Euclidean plane. -/
abbrev Line := {ℓ : AffineSubspace ℝ Point // IsAffineLine ℓ}

local instance : DecidableEq Line := Classical.decEq Line

/-- The line determined by an off-diagonal ordered pair of points of `P`. -/
noncomputable def pairLine (P : Finset Point) (pq : P.offDiag) : Line :=
  ⟨affineSpan ℝ ({pq.1.1, pq.1.2} : Set Point),
    ⟨⟨pq.1.1, subset_affineSpan ℝ _ (by simp)⟩, by
      rw [direction_affineSpan, vectorSpan_pair]
      exact finrank_span_singleton
        (vsub_ne_zero.2 (Finset.mem_offDiag.mp pq.2).2.2)⟩⟩

/-- The finite set of distinct affine lines determined by two points of `P`. -/
noncomputable def determinedLines (P : Finset Point) : Finset Line :=
  P.offDiag.attach.image (pairLine P)

/-- The points of `P` lying on `ℓ`. -/
noncomputable def pointsOn (P : Finset Point) (ℓ : Line) : Finset Point :=
  P.filter fun p ↦ p ∈ (ℓ.1 : Set Point)

/-- The number of points of `P` lying on `ℓ`. -/
noncomputable def richness (P : Finset Point) (ℓ : Line) : ℕ :=
  (pointsOn P ℓ).card

/-- The set of distinct line multiplicities determined by `P`. -/
noncomputable def multiplicitySpectrum (P : Finset Point) : Finset ℕ :=
  (determinedLines P).image (richness P)

/-- `A` is realized as the exact line-multiplicity spectrum of an `n`-point
set in the real plane. -/
def IsRealizableSpectrum (n : ℕ) (A : Finset ℕ) : Prop :=
  ∃ P : Finset Point, P.card = n ∧ multiplicitySpectrum P = A

/-- The finite set of all spectra realized by `n`-point configurations. -/
noncomputable def possibleSpectra (n : ℕ) : Finset (Finset ℕ) :=
  ((Finset.Icc 2 n).powerset).filter (IsRealizableSpectrum n)

/-- The function `F(n)` in Erdős Problem 607. -/
noncomputable def F (n : ℕ) : ℕ :=
  (possibleSpectra n).card

/-- Affirmative resolution of Erdős Problem 607.  This is the literal
eventual-bound meaning of `F(n) ≤ exp(O(sqrt n))`, with the absolute constant
made explicit. -/
theorem erdos_607 :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ n : ℕ in atTop,
      (F n : ℝ) ≤ Real.exp (C * Real.sqrt n) := by
  sorry

end Erdos607
