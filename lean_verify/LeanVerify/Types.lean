-- Grounded in grothx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def grothx_runUnitCostWei : Nat := 100000
def grothx_runMaxCap : Nat := 10000
def grothx_runDecimals : Nat := 18
inductive GrothxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
