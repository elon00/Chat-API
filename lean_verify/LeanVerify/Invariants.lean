import LeanVerify.Transitions
namespace LeanVerify
def chat_apiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chat_apiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
