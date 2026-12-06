import LeanVerify.Transitions
namespace LeanVerify
def tum_crosschain_relay_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_crosschain_relay_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
