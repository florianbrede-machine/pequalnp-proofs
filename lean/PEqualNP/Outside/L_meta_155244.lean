import Mathlib
import PEqualNP.Defs

namespace PEqualNP.Outside.L_meta_155244_aux

open PEqualNP.CircuitLowerBounds

def circ : Circuit :=
  { gates := [
      { op := GateOp.and, inputs := [2, 4] },
      { op := GateOp.and, inputs := [1, 0] },
      { op := GateOp.or, inputs := [7, 5] },
      { op := GateOp.or, inputs := [8, 6] },
      { op := GateOp.not, inputs := [9] }],
    output := 10 }

end PEqualNP.Outside.L_meta_155244_aux

theorem PEqualNP.Outside.L_meta_155244 : (PEqualNP.MetaComplexity.HasCircuitSize 6 (fun x : Fin 6 → Bool => (117929847 : ℕ).testBit (PEqualNP.MetaComplexity.tableIndex x)) 5) := by
  refine ⟨PEqualNP.Outside.L_meta_155244_aux.circ, ?_, ?_, ?_⟩
  · simp [PEqualNP.MetaComplexity.FanInTwo, PEqualNP.Outside.L_meta_155244_aux.circ]
  · decide
  · decide
