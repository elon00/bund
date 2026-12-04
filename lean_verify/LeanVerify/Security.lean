import LeanVerify.Invariants
namespace LeanVerify
theorem bund_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bundMint st amt val = none := by
  simp [bundMint, hLock]

theorem bund_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bundUnitCostWei) : bundMint st amt val = none := by
  unfold bundMint
  simp [Nat.not_le_of_lt hUnder]

theorem bund_zero_owner_rejected (st : ContractState) :
    bundAcceptOwner st 0 = none := by
  simp [bundAcceptOwner]
end LeanVerify
