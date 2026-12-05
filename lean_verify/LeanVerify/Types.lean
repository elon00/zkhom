-- Grounded in zkhom (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkhomUnitCostWei : Nat := 100000
def zkhomMaxCap : Nat := 10000
def zkhomDecimals : Nat := 18
inductive ZkhomErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
