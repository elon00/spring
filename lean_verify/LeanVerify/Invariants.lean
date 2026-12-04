import LeanVerify.Transitions
namespace LeanVerify
def springSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= springMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
