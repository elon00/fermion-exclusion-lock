import LeanVerify.Security
namespace LeanVerify
theorem fermion_exclusion_lock_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : fermion_exclusion_lockMint st amt val = some st') :
    st'.totalSupply <= fermion_exclusion_lockMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold fermion_exclusion_lockMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem fermion_exclusion_lock_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : fermion_exclusion_lockMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold fermion_exclusion_lockMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
