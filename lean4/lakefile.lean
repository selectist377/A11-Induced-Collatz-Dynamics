import Lake
open Lake DSL

/-- A11 formalization package: Lean 4.19.0 + Mathlib v4.19.0. -/
package a11

require mathlib from git
  "https://github.com/leanprover-community/mathlib4" @ "v4.19.0"

/-- The single-module library built by `lake build`. -/
@[default_target]
lean_lib A11
