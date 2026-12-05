import LeanVerify.Transitions
namespace LeanVerify
def sheetSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sheetMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
