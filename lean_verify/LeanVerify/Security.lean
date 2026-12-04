import LeanVerify.Invariants
namespace LeanVerify
theorem clankx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : clankxMint st amt val = none := by
  simp [clankxMint, hLock]

theorem clankx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * clankxUnitCostWei) : clankxMint st amt val = none := by
  unfold clankxMint
  simp [Nat.not_le_of_lt hUnder]

theorem clankx_zero_owner_rejected (st : ContractState) :
    clankxAcceptOwner st 0 = none := by
  simp [clankxAcceptOwner]
end LeanVerify
