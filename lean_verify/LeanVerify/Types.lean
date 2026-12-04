-- Grounded in hunt (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def huntUnitCostWei : Nat := 1
def huntMaxCap : Nat := 10000
def huntDecimals : Nat := 9
inductive HuntErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
