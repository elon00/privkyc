-- Grounded in privkyc (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def privkycUnitCostWei : Nat := 100000
def privkycMaxCap : Nat := 10000
def privkycDecimals : Nat := 18
inductive PrivkycErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
