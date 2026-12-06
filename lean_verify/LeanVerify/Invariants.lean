import LeanVerify.Transitions
namespace LeanVerify
def spacetime_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spacetime_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
