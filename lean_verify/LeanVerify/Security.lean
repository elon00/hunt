import LeanVerify.Invariants
namespace LeanVerify
theorem hunt_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : huntMint st amt val = none := by
  simp [huntMint, hLock]

theorem hunt_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * huntUnitCostWei) : huntMint st amt val = none := by
  unfold huntMint
  simp [Nat.not_le_of_lt hUnder]

theorem hunt_zero_owner_rejected (st : ContractState) :
    huntAcceptOwner st 0 = none := by
  simp [huntAcceptOwner]
end LeanVerify
