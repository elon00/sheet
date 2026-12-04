import LeanVerify.Correctness
namespace LeanVerify
def sheetInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sheetMint sheetInit 2 (2 * sheetUnitCostWei)).isSome = true := by decide
example : sheetMint { sheetInit with locked := 2 } 1 sheetUnitCostWei = none := by decide
example : sheetAcceptOwner sheetInit 0 = none := by decide
end LeanVerify
