import LeanVerify.Transitions
namespace LeanVerify
def nickelxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nickelxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
