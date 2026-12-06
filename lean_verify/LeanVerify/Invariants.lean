import LeanVerify.Transitions
namespace LeanVerify
def jesus_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= jesus_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
