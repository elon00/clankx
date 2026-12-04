import LeanVerify.Correctness
namespace LeanVerify
def clankxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (clankxMint clankxInit 2 (2 * clankxUnitCostWei)).isSome = true := by decide
example : clankxMint { clankxInit with locked := 2 } 1 clankxUnitCostWei = none := by decide
example : clankxAcceptOwner clankxInit 0 = none := by decide
end LeanVerify
