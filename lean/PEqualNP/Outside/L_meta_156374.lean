import Mathlib
import PEqualNP.Defs

namespace PEqualNP.Outside.L_meta_156374_aux

open PEqualNP.CircuitLowerBounds

def circ : Circuit :=
  { gates := [
      { op := GateOp.and, inputs := [2, 0] },
      { op := GateOp.or, inputs := [2, 6] },
      { op := GateOp.and, inputs := [7, 5] },
      { op := GateOp.or, inputs := [8, 0] },
      { op := GateOp.not, inputs := [9] },
      { op := GateOp.or, inputs := [10, 6] },
      { op := GateOp.not, inputs := [11] }],
    output := 12 }

end PEqualNP.Outside.L_meta_156374_aux

theorem PEqualNP.Outside.L_meta_156374 : (PEqualNP.MetaComplexity.HasCircuitSize 6 (fun x : Fin 6 → Bool => (6510615554079459850 : ℕ).testBit (PEqualNP.MetaComplexity.tableIndex x)) 7) := by
  refine ⟨PEqualNP.Outside.L_meta_156374_aux.circ, ?_, ?_, ?_⟩
  · simp [PEqualNP.MetaComplexity.FanInTwo, PEqualNP.Outside.L_meta_156374_aux.circ]
  · decide
  · decide
