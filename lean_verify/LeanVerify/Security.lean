import LeanVerify.Invariants
namespace LeanVerify
theorem zkhom_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkhomMint st amt val = none := by
  simp [zkhomMint, hLock]

theorem zkhom_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkhomUnitCostWei) : zkhomMint st amt val = none := by
  unfold zkhomMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkhom_zero_owner_rejected (st : ContractState) :
    zkhomAcceptOwner st 0 = none := by
  simp [zkhomAcceptOwner]
end LeanVerify
