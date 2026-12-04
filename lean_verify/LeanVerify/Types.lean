-- Grounded in rram (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rramUnitCostWei : Nat := 1
def rramMaxCap : Nat := 10000
def rramDecimals : Nat := 9
inductive RramErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
