import LeanVerify.Security
namespace LeanVerify
theorem rdl_marketing_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : rdl_marketingMint st amt val = some st') :
    st'.totalSupply <= rdl_marketingMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold rdl_marketingMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem rdl_marketing_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : rdl_marketingMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold rdl_marketingMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
