import LeanVerify.Invariants
namespace LeanVerify
theorem grothx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : grothx_runMint st amt val = none := by
  simp [grothx_runMint, hLock]

theorem grothx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * grothx_runUnitCostWei) : grothx_runMint st amt val = none := by
  unfold grothx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem grothx_run_zero_owner_rejected (st : ContractState) :
    grothx_runAcceptOwner st 0 = none := by
  simp [grothx_runAcceptOwner]
end LeanVerify
