-- Grounded in spacetime-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spacetime_runUnitCostWei : Nat := 100000
def spacetime_runMaxCap : Nat := 10000
def spacetime_runDecimals : Nat := 18
inductive SpacetimeRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
