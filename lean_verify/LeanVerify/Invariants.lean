import LeanVerify.Transitions
namespace LeanVerify
def fhex_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fhex_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
