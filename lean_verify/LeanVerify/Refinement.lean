import LeanVerify.Correctness
namespace LeanVerify
def rdl_marketingInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rdl_marketingMint rdl_marketingInit 2 (2 * rdl_marketingUnitCostWei)).isSome = true := by decide
example : rdl_marketingMint { rdl_marketingInit with locked := 2 } 1 rdl_marketingUnitCostWei = none := by decide
example : rdl_marketingAcceptOwner rdl_marketingInit 0 = none := by decide
end LeanVerify
