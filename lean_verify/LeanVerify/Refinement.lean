import LeanVerify.Correctness
namespace LeanVerify
def terra_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (terra_gateMint terra_gateInit 2 (2 * terra_gateUnitCostWei)).isSome = true := by decide
example : terra_gateMint { terra_gateInit with locked := 2 } 1 terra_gateUnitCostWei = none := by decide
example : terra_gateAcceptOwner terra_gateInit 0 = none := by decide
end LeanVerify
