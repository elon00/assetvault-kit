import LeanVerify.Transitions
namespace LeanVerify
def assetvault_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= assetvault_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
