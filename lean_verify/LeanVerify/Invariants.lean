import LeanVerify.Transitions
namespace LeanVerify
def jouleSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= jouleMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
