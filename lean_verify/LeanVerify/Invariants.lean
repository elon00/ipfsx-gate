import LeanVerify.Transitions
namespace LeanVerify
def ipfsx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ipfsx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
