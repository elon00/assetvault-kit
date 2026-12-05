import LeanVerify.Invariants
namespace LeanVerify
theorem assetvault_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : assetvault_kitMint st amt val = none := by
  simp [assetvault_kitMint, hLock]

theorem assetvault_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * assetvault_kitUnitCostWei) : assetvault_kitMint st amt val = none := by
  unfold assetvault_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem assetvault_kit_zero_owner_rejected (st : ContractState) :
    assetvault_kitAcceptOwner st 0 = none := by
  simp [assetvault_kitAcceptOwner]
end LeanVerify
