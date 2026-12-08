/-
MODIFIED COPY. Original file: https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/Util/IncidenceGeometry/Basic.lean
(Boris Alexeev's lean-proofs repository; Apache 2.0, see the header below).
Changes made for the Palomar registry, none of them mathematical: this notice; the `module` header,
`public import` and `@[expose] public section`; local module names renamed with the prefix `Solution.`;
build adaptations, if any, are listed in PORT-CHANGES.md at the repository root.
-/


module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Combinatorics.SimpleGraph.Finite
public import Mathlib.Data.Finset.Prod
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic

@[expose] public section
