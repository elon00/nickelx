import LeanVerify.Correctness
namespace LeanVerify
def nickelxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nickelxMint nickelxInit 2 (2 * nickelxUnitCostWei)).isSome = true := by decide
example : nickelxMint { nickelxInit with locked := 2 } 1 nickelxUnitCostWei = none := by decide
example : nickelxAcceptOwner nickelxInit 0 = none := by decide
end LeanVerify
