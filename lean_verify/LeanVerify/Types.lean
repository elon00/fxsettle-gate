-- Grounded in fxsettle-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fxsettle_gateUnitCostWei : Nat := 100000
def fxsettle_gateMaxCap : Nat := 10000
def fxsettle_gateDecimals : Nat := 18
inductive FxsettleGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
