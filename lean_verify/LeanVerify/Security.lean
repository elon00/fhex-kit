import LeanVerify.Invariants
namespace LeanVerify
theorem fhex_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fhex_kitMint st amt val = none := by
  simp [fhex_kitMint, hLock]

theorem fhex_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fhex_kitUnitCostWei) : fhex_kitMint st amt val = none := by
  unfold fhex_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem fhex_kit_zero_owner_rejected (st : ContractState) :
    fhex_kitAcceptOwner st 0 = none := by
  simp [fhex_kitAcceptOwner]
end LeanVerify
