import LeanVerify.Invariants
namespace LeanVerify
theorem spacetime_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spacetime_runMint st amt val = none := by
  simp [spacetime_runMint, hLock]

theorem spacetime_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spacetime_runUnitCostWei) : spacetime_runMint st amt val = none := by
  unfold spacetime_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem spacetime_run_zero_owner_rejected (st : ContractState) :
    spacetime_runAcceptOwner st 0 = none := by
  simp [spacetime_runAcceptOwner]
end LeanVerify
