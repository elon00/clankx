-- Grounded in clankx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def clankxUnitCostWei : Nat := 1
def clankxMaxCap : Nat := 10000
def clankxDecimals : Nat := 9
inductive ClankxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
