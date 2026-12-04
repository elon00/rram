import LeanVerify.Correctness
namespace LeanVerify
def rramInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rramMint rramInit 2 (2 * rramUnitCostWei)).isSome = true := by decide
example : rramMint { rramInit with locked := 2 } 1 rramUnitCostWei = none := by decide
example : rramAcceptOwner rramInit 0 = none := by decide
end LeanVerify
