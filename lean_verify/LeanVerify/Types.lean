-- Grounded in fermion-exclusion-lock (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fermion_exclusion_lockUnitCostWei : Nat := 100000
def fermion_exclusion_lockMaxCap : Nat := 10000
def fermion_exclusion_lockDecimals : Nat := 18
inductive FermionExclusionLockErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
