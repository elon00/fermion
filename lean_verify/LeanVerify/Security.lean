import LeanVerify.Invariants
namespace LeanVerify
theorem fermion_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fermionMint st amt val = none := by
  simp [fermionMint, hLock]

theorem fermion_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fermionUnitCostWei) : fermionMint st amt val = none := by
  unfold fermionMint
  simp [Nat.not_le_of_lt hUnder]

theorem fermion_zero_owner_rejected (st : ContractState) :
    fermionAcceptOwner st 0 = none := by
  simp [fermionAcceptOwner]
end LeanVerify
