import LeanVerify.Transitions
namespace LeanVerify
def bch_smartbch_bridge_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_smartbch_bridge_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
