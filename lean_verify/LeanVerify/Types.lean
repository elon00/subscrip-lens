-- Grounded in subscrip-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def subscrip_lensUnitCostWei : Nat := 100000
def subscrip_lensMaxCap : Nat := 10000
def subscrip_lensDecimals : Nat := 18
inductive SubscripLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
