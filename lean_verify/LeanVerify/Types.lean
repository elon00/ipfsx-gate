-- Grounded in ipfsx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ipfsx_gateUnitCostWei : Nat := 100000
def ipfsx_gateMaxCap : Nat := 10000
def ipfsx_gateDecimals : Nat := 18
inductive IpfsxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
