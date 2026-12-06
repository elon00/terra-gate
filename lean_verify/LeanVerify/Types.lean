-- Grounded in terra-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def terra_gateUnitCostWei : Nat := 100000
def terra_gateMaxCap : Nat := 10000
def terra_gateDecimals : Nat := 18
inductive TerraGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
