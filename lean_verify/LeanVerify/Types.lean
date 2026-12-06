-- Grounded in tapir-forage-crawler (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tapir_forage_crawlerUnitCostWei : Nat := 100000
def tapir_forage_crawlerMaxCap : Nat := 10000
def tapir_forage_crawlerDecimals : Nat := 18
inductive TapirForageCrawlerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
