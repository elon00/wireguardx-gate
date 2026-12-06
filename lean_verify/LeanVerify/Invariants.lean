import LeanVerify.Transitions
namespace LeanVerify
def wireguardx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wireguardx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
