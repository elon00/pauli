-- Grounded in pauli (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pauliUnitCostWei : Nat := 1
def pauliMaxCap : Nat := 10000
def pauliDecimals : Nat := 9
inductive PauliErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
