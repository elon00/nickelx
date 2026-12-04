-- Grounded in nickelx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nickelxUnitCostWei : Nat := 1
def nickelxMaxCap : Nat := 10000
def nickelxDecimals : Nat := 9
inductive NickelxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
