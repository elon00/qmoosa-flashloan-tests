import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_flashloan_tests_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_flashloan_testsMint st amt val = none := by
  simp [qmoosa_flashloan_testsMint, hLock]

theorem qmoosa_flashloan_tests_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_flashloan_testsUnitCostWei) : qmoosa_flashloan_testsMint st amt val = none := by
  unfold qmoosa_flashloan_testsMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_flashloan_tests_zero_owner_rejected (st : ContractState) :
    qmoosa_flashloan_testsAcceptOwner st 0 = none := by
  simp [qmoosa_flashloan_testsAcceptOwner]
end LeanVerify
