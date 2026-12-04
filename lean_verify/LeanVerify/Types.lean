-- Grounded in rdl-marketing (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def rdl_marketingUnitCostWei : Nat := 100000
def rdl_marketingMaxCap : Nat := 10000
def rdl_marketingDecimals : Nat := 18
inductive RdlMarketingErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
