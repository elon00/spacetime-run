import LeanVerify.Correctness
namespace LeanVerify
def spacetime_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spacetime_runMint spacetime_runInit 2 (2 * spacetime_runUnitCostWei)).isSome = true := by decide
example : spacetime_runMint { spacetime_runInit with locked := 2 } 1 spacetime_runUnitCostWei = none := by decide
example : spacetime_runAcceptOwner spacetime_runInit 0 = none := by decide
end LeanVerify
