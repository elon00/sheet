import LeanVerify.Invariants
namespace LeanVerify
theorem sheet_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sheetMint st amt val = none := by
  simp [sheetMint, hLock]

theorem sheet_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sheetUnitCostWei) : sheetMint st amt val = none := by
  unfold sheetMint
  simp [Nat.not_le_of_lt hUnder]

theorem sheet_zero_owner_rejected (st : ContractState) :
    sheetAcceptOwner st 0 = none := by
  simp [sheetAcceptOwner]
end LeanVerify
