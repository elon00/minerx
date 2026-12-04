import LeanVerify.Correctness
namespace LeanVerify
def minerxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (minerxMint minerxInit 2 (2 * minerxUnitCostWei)).isSome = true := by decide
example : minerxMint { minerxInit with locked := 2 } 1 minerxUnitCostWei = none := by decide
example : minerxAcceptOwner minerxInit 0 = none := by decide
end LeanVerify
