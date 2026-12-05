import LeanVerify.Transitions
namespace LeanVerify
def alan_turing_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= alan_turing_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
