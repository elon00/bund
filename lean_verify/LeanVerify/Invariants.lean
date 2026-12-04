import LeanVerify.Transitions
namespace LeanVerify
def bundSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bundMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
