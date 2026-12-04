import LeanVerify.Transitions
namespace LeanVerify
def rdl_marketingSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rdl_marketingMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
