-- Grounded in joule (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def jouleUnitCostWei : Nat := 1
def jouleMaxCap : Nat := 10000
def jouleDecimals : Nat := 9
inductive JouleErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
