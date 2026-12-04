import LeanVerify.Invariants
namespace LeanVerify
theorem rbacperm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rbacpermMint st amt val = none := by
  simp [rbacpermMint, hLock]

theorem rbacperm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rbacpermUnitCostWei) : rbacpermMint st amt val = none := by
  unfold rbacpermMint
  simp [Nat.not_le_of_lt hUnder]

theorem rbacperm_zero_owner_rejected (st : ContractState) :
    rbacpermAcceptOwner st 0 = none := by
  simp [rbacpermAcceptOwner]
end LeanVerify
