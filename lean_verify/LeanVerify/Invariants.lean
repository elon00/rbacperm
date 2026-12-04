import LeanVerify.Transitions
namespace LeanVerify
def rbacpermSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rbacpermMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
