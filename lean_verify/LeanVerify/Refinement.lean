import LeanVerify.Correctness
namespace LeanVerify
def rbacpermInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rbacpermMint rbacpermInit 2 (2 * rbacpermUnitCostWei)).isSome = true := by decide
example : rbacpermMint { rbacpermInit with locked := 2 } 1 rbacpermUnitCostWei = none := by decide
example : rbacpermAcceptOwner rbacpermInit 0 = none := by decide
end LeanVerify
