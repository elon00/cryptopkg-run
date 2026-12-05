-- Grounded in cryptopkg-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cryptopkg_runUnitCostWei : Nat := 100000
def cryptopkg_runMaxCap : Nat := 10000
def cryptopkg_runDecimals : Nat := 18
inductive CryptopkgRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
