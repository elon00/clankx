import LeanVerify.Transitions
namespace LeanVerify
def clankxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= clankxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
