import LeanVerify.Invariants
namespace LeanVerify
theorem fermion_exclusion_lock_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fermion_exclusion_lockMint st amt val = none := by
  simp [fermion_exclusion_lockMint, hLock]

theorem fermion_exclusion_lock_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fermion_exclusion_lockUnitCostWei) : fermion_exclusion_lockMint st amt val = none := by
  unfold fermion_exclusion_lockMint
  simp [Nat.not_le_of_lt hUnder]

theorem fermion_exclusion_lock_zero_owner_rejected (st : ContractState) :
    fermion_exclusion_lockAcceptOwner st 0 = none := by
  simp [fermion_exclusion_lockAcceptOwner]
end LeanVerify
