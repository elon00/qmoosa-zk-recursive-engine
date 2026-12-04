import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_zk_recursive_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_zk_recursive_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
