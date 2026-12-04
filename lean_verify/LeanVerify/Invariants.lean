import LeanVerify.Transitions
namespace LeanVerify
def aethelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aethelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
