import Mathlib
import PEqualNP.Defs

namespace PEqualNP.Outside.L_meta_150921_aux

open PEqualNP.CircuitLowerBounds

def circ : Circuit :=
  { gates := [
      { op := GateOp.not, inputs := [0] },
      { op := GateOp.and, inputs := [5, 4] },
      { op := GateOp.and, inputs := [3, 7] },
      { op := GateOp.and, inputs := [2, 6] },
      { op := GateOp.and, inputs := [8, 3] },
      { op := GateOp.or, inputs := [9, 10] }],
    output := 11 }

end PEqualNP.Outside.L_meta_150921_aux

theorem PEqualNP.Outside.L_meta_150921 : (PEqualNP.MetaComplexity.HasCircuitSize 6 (fun x : Fin 6 → Bool => (18397292783683522640 : ℕ).testBit (PEqualNP.MetaComplexity.tableIndex x)) 6) := by
  refine ⟨PEqualNP.Outside.L_meta_150921_aux.circ, ?_, ?_, ?_⟩
  · simp [PEqualNP.MetaComplexity.FanInTwo, PEqualNP.Outside.L_meta_150921_aux.circ]
  · decide
  · decide
