-- Grounded in diffpriv-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def diffpriv_kitUnitCostWei : Nat := 100000
def diffpriv_kitMaxCap : Nat := 10000
def diffpriv_kitDecimals : Nat := 18
inductive DiffprivKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
