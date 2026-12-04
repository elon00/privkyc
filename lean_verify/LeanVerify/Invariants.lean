import LeanVerify.Transitions
namespace LeanVerify
def privkycSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= privkycMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
