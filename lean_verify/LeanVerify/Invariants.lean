import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_flashloan_testsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_flashloan_testsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
