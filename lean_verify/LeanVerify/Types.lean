-- Grounded in rbacperm (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rbacpermUnitCostWei : Nat := 100000
def rbacpermMaxCap : Nat := 10000
def rbacpermDecimals : Nat := 18
inductive RbacpermErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
