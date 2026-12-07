import LeanVerify.Correctness
namespace LeanVerify
def von_neumann_self_replicatorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (von_neumann_self_replicatorMint von_neumann_self_replicatorInit 2 (2 * von_neumann_self_replicatorUnitCostWei)).isSome = true := by decide
example : von_neumann_self_replicatorMint { von_neumann_self_replicatorInit with locked := 2 } 1 von_neumann_self_replicatorUnitCostWei = none := by decide
example : von_neumann_self_replicatorAcceptOwner von_neumann_self_replicatorInit 0 = none := by decide
end LeanVerify
