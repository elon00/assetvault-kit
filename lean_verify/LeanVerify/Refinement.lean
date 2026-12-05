import LeanVerify.Correctness
namespace LeanVerify
def assetvault_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (assetvault_kitMint assetvault_kitInit 2 (2 * assetvault_kitUnitCostWei)).isSome = true := by decide
example : assetvault_kitMint { assetvault_kitInit with locked := 2 } 1 assetvault_kitUnitCostWei = none := by decide
example : assetvault_kitAcceptOwner assetvault_kitInit 0 = none := by decide
end LeanVerify
