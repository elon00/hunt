import LeanVerify.Transitions
namespace LeanVerify
def huntSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= huntMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
