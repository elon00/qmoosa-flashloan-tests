-- Grounded in qmoosa-flashloan-tests (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_flashloan_testsUnitCostWei : Nat := 100000
def qmoosa_flashloan_testsMaxCap : Nat := 10000
def qmoosa_flashloan_testsDecimals : Nat := 18
inductive QmoosaFlashloanTestsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
