import LeanVerify.Transitions
namespace LeanVerify
def elox_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= elox_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
