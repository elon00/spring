import LeanVerify.Invariants
namespace LeanVerify
theorem spring_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : springMint st amt val = none := by
  simp [springMint, hLock]

theorem spring_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * springUnitCostWei) : springMint st amt val = none := by
  unfold springMint
  simp [Nat.not_le_of_lt hUnder]

theorem spring_zero_owner_rejected (st : ContractState) :
    springAcceptOwner st 0 = none := by
  simp [springAcceptOwner]
end LeanVerify
