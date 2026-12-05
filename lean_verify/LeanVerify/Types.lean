-- Grounded in assetvault-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def assetvault_kitUnitCostWei : Nat := 100000
def assetvault_kitMaxCap : Nat := 10000
def assetvault_kitDecimals : Nat := 18
inductive AssetvaultKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
