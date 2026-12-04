import LeanVerify.Correctness
namespace LeanVerify
def fermionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fermionMint fermionInit 2 (2 * fermionUnitCostWei)).isSome = true := by decide
example : fermionMint { fermionInit with locked := 2 } 1 fermionUnitCostWei = none := by decide
example : fermionAcceptOwner fermionInit 0 = none := by decide
end LeanVerify
