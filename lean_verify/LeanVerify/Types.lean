-- Grounded in elox-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def elox_lensUnitCostWei : Nat := 100000
def elox_lensMaxCap : Nat := 10000
def elox_lensDecimals : Nat := 18
inductive EloxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
