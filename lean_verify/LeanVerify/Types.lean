-- Grounded in sheet (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sheetUnitCostWei : Nat := 1
def sheetMaxCap : Nat := 10000
def sheetDecimals : Nat := 9
inductive SheetErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
