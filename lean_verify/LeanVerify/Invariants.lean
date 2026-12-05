import LeanVerify.Transitions
namespace LeanVerify
def zkhomSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkhomMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
