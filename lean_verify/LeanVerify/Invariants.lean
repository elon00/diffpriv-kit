import LeanVerify.Transitions
namespace LeanVerify
def diffpriv_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= diffpriv_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
