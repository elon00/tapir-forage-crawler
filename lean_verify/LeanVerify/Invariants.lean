import LeanVerify.Transitions
namespace LeanVerify
def tapir_forage_crawlerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tapir_forage_crawlerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
