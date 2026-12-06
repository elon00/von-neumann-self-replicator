import LeanVerify.Transitions
namespace LeanVerify
def von_neumann_self_replicatorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= von_neumann_self_replicatorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
