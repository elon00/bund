-- Grounded in bund (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bundUnitCostWei : Nat := 1
def bundMaxCap : Nat := 10000
def bundDecimals : Nat := 9
inductive BundErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
