import LeanVerify.Transitions
namespace LeanVerify
def pauliSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pauliMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
