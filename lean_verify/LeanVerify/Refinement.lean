import LeanVerify.Correctness
namespace LeanVerify
def fhex_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fhex_kitMint fhex_kitInit 2 (2 * fhex_kitUnitCostWei)).isSome = true := by decide
example : fhex_kitMint { fhex_kitInit with locked := 2 } 1 fhex_kitUnitCostWei = none := by decide
example : fhex_kitAcceptOwner fhex_kitInit 0 = none := by decide
end LeanVerify
