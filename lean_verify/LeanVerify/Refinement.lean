import LeanVerify.Correctness
namespace LeanVerify
def elox_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (elox_lensMint elox_lensInit 2 (2 * elox_lensUnitCostWei)).isSome = true := by decide
example : elox_lensMint { elox_lensInit with locked := 2 } 1 elox_lensUnitCostWei = none := by decide
example : elox_lensAcceptOwner elox_lensInit 0 = none := by decide
end LeanVerify
