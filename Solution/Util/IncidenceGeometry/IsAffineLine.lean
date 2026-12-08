/-
MODIFIED COPY. Original file: https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/Util/IncidenceGeometry/IsAffineLine.lean
(Boris Alexeev's lean-proofs repository; Apache 2.0, see the header below).
Changes made for the Palomar registry, none of them mathematical: this notice; the `module` header,
`public import` and `@[expose] public section`; local module names renamed with the prefix `Solution.`;
build adaptations, if any, are listed in PORT-CHANGES.md at the repository root.
-/


module

public import Solution.Util.IncidenceGeometry.Basic

@[expose] public section

def IsAffineLine (ℓ : AffineSubspace ℝ (EuclideanSpace ℝ (Fin 2))) : Prop :=
  (ℓ : Set (EuclideanSpace ℝ (Fin 2))).Nonempty ∧ Module.finrank ℝ ℓ.direction = 1
