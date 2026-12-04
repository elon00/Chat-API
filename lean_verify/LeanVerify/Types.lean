-- Grounded in Chat-API (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def chat_apiUnitCostWei : Nat := 100000
def chat_apiMaxCap : Nat := 10000
def chat_apiDecimals : Nat := 18
inductive ChatApiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
