import LeanVerify.Transitions
namespace LeanVerify
def terra_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= terra_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
