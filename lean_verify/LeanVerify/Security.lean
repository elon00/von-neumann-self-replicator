import LeanVerify.Invariants
namespace LeanVerify
theorem von_neumann_self_replicator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : von_neumann_self_replicatorMint st amt val = none := by
  simp [von_neumann_self_replicatorMint, hLock]

theorem von_neumann_self_replicator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * von_neumann_self_replicatorUnitCostWei) : von_neumann_self_replicatorMint st amt val = none := by
  unfold von_neumann_self_replicatorMint
  simp [Nat.not_le_of_lt hUnder]

theorem von_neumann_self_replicator_zero_owner_rejected (st : ContractState) :
    von_neumann_self_replicatorAcceptOwner st 0 = none := by
  simp [von_neumann_self_replicatorAcceptOwner]
end LeanVerify
