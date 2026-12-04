import LeanVerify.Invariants
namespace LeanVerify
theorem nickelx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nickelxMint st amt val = none := by
  simp [nickelxMint, hLock]

theorem nickelx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nickelxUnitCostWei) : nickelxMint st amt val = none := by
  unfold nickelxMint
  simp [Nat.not_le_of_lt hUnder]

theorem nickelx_zero_owner_rejected (st : ContractState) :
    nickelxAcceptOwner st 0 = none := by
  simp [nickelxAcceptOwner]
end LeanVerify
