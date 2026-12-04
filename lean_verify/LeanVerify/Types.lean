-- Grounded in fermion (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fermionUnitCostWei : Nat := 1
def fermionMaxCap : Nat := 10000
def fermionDecimals : Nat := 9
inductive FermionErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
