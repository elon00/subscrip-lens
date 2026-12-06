import LeanVerify.Transitions
namespace LeanVerify
def subscrip_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= subscrip_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
