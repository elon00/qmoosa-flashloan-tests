import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_flashloan_testsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_flashloan_testsMint qmoosa_flashloan_testsInit 2 (2 * qmoosa_flashloan_testsUnitCostWei)).isSome = true := by decide
example : qmoosa_flashloan_testsMint { qmoosa_flashloan_testsInit with locked := 2 } 1 qmoosa_flashloan_testsUnitCostWei = none := by decide
example : qmoosa_flashloan_testsAcceptOwner qmoosa_flashloan_testsInit 0 = none := by decide
end LeanVerify
