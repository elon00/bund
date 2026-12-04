import LeanVerify.Correctness
namespace LeanVerify
def bundInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bundMint bundInit 2 (2 * bundUnitCostWei)).isSome = true := by decide
example : bundMint { bundInit with locked := 2 } 1 bundUnitCostWei = none := by decide
example : bundAcceptOwner bundInit 0 = none := by decide
end LeanVerify
