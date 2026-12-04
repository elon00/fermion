import LeanVerify.Transitions
namespace LeanVerify
def fermionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fermionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
