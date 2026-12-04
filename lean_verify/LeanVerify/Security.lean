import LeanVerify.Invariants
namespace LeanVerify
theorem rdl_marketing_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rdl_marketingMint st amt val = none := by
  simp [rdl_marketingMint, hLock]

theorem rdl_marketing_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rdl_marketingUnitCostWei) : rdl_marketingMint st amt val = none := by
  unfold rdl_marketingMint
  simp [Nat.not_le_of_lt hUnder]

theorem rdl_marketing_zero_owner_rejected (st : ContractState) :
    rdl_marketingAcceptOwner st 0 = none := by
  simp [rdl_marketingAcceptOwner]
end LeanVerify
