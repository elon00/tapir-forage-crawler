import LeanVerify.Invariants
namespace LeanVerify
theorem tapir_forage_crawler_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tapir_forage_crawlerMint st amt val = none := by
  simp [tapir_forage_crawlerMint, hLock]

theorem tapir_forage_crawler_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tapir_forage_crawlerUnitCostWei) : tapir_forage_crawlerMint st amt val = none := by
  unfold tapir_forage_crawlerMint
  simp [Nat.not_le_of_lt hUnder]

theorem tapir_forage_crawler_zero_owner_rejected (st : ContractState) :
    tapir_forage_crawlerAcceptOwner st 0 = none := by
  simp [tapir_forage_crawlerAcceptOwner]
end LeanVerify
