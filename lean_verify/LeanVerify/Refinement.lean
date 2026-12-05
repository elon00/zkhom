import LeanVerify.Correctness
namespace LeanVerify
def zkhomInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkhomMint zkhomInit 2 (2 * zkhomUnitCostWei)).isSome = true := by decide
example : zkhomMint { zkhomInit with locked := 2 } 1 zkhomUnitCostWei = none := by decide
example : zkhomAcceptOwner zkhomInit 0 = none := by decide
end LeanVerify
