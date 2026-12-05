import LeanVerify.Transitions
namespace LeanVerify
def grothx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= grothx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
