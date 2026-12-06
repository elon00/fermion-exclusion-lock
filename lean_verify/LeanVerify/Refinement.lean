import LeanVerify.Correctness
namespace LeanVerify
def fermion_exclusion_lockInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fermion_exclusion_lockMint fermion_exclusion_lockInit 2 (2 * fermion_exclusion_lockUnitCostWei)).isSome = true := by decide
example : fermion_exclusion_lockMint { fermion_exclusion_lockInit with locked := 2 } 1 fermion_exclusion_lockUnitCostWei = none := by decide
example : fermion_exclusion_lockAcceptOwner fermion_exclusion_lockInit 0 = none := by decide
end LeanVerify
