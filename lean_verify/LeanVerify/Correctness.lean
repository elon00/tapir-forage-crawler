import LeanVerify.Security
namespace LeanVerify
theorem tapir_forage_crawler_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tapir_forage_crawlerMint st amt val = some st') :
    st'.totalSupply <= tapir_forage_crawlerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tapir_forage_crawlerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tapir_forage_crawler_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tapir_forage_crawlerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tapir_forage_crawlerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
