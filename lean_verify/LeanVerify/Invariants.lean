import LeanVerify.Transitions
namespace LeanVerify
def fermion_exclusion_lockSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fermion_exclusion_lockMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
