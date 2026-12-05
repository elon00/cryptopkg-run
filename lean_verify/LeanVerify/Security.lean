import LeanVerify.Invariants
namespace LeanVerify
theorem cryptopkg_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cryptopkg_runMint st amt val = none := by
  simp [cryptopkg_runMint, hLock]

theorem cryptopkg_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cryptopkg_runUnitCostWei) : cryptopkg_runMint st amt val = none := by
  unfold cryptopkg_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem cryptopkg_run_zero_owner_rejected (st : ContractState) :
    cryptopkg_runAcceptOwner st 0 = none := by
  simp [cryptopkg_runAcceptOwner]
end LeanVerify
