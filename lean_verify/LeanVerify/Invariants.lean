import LeanVerify.Transitions
namespace LeanVerify
def rramSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rramMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
