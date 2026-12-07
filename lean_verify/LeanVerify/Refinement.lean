import LeanVerify.Correctness
namespace LeanVerify
def tapir_forage_crawlerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tapir_forage_crawlerMint tapir_forage_crawlerInit 2 (2 * tapir_forage_crawlerUnitCostWei)).isSome = true := by decide
example : tapir_forage_crawlerMint { tapir_forage_crawlerInit with locked := 2 } 1 tapir_forage_crawlerUnitCostWei = none := by decide
example : tapir_forage_crawlerAcceptOwner tapir_forage_crawlerInit 0 = none := by decide
end LeanVerify
