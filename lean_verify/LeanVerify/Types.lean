-- Grounded in aethel (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aethelUnitCostWei : Nat := 1
def aethelMaxCap : Nat := 10000
def aethelDecimals : Nat := 9
inductive AethelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
