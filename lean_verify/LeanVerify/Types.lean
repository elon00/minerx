-- Grounded in minerx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def minerxUnitCostWei : Nat := 1
def minerxMaxCap : Nat := 10000
def minerxDecimals : Nat := 9
inductive MinerxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
