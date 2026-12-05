import LeanVerify.Transitions
namespace LeanVerify
def fxsettle_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fxsettle_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
