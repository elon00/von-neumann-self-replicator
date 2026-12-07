-- Grounded in von-neumann-self-replicator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def von_neumann_self_replicatorUnitCostWei : Nat := 100000
def von_neumann_self_replicatorMaxCap : Nat := 10000
def von_neumann_self_replicatorDecimals : Nat := 18
inductive VonNeumannSelfReplicatorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
