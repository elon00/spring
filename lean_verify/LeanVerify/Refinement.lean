import LeanVerify.Correctness
namespace LeanVerify
def springInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (springMint springInit 2 (2 * springUnitCostWei)).isSome = true := by decide
example : springMint { springInit with locked := 2 } 1 springUnitCostWei = none := by decide
example : springAcceptOwner springInit 0 = none := by decide
end LeanVerify
