import LeanVerify.Correctness
namespace LeanVerify
def huntInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (huntMint huntInit 2 (2 * huntUnitCostWei)).isSome = true := by decide
example : huntMint { huntInit with locked := 2 } 1 huntUnitCostWei = none := by decide
example : huntAcceptOwner huntInit 0 = none := by decide
end LeanVerify
