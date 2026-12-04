import LeanVerify.Transitions
namespace LeanVerify
def minerxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= minerxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
