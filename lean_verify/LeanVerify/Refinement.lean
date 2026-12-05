import LeanVerify.Correctness
namespace LeanVerify
def fxsettle_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fxsettle_gateMint fxsettle_gateInit 2 (2 * fxsettle_gateUnitCostWei)).isSome = true := by decide
example : fxsettle_gateMint { fxsettle_gateInit with locked := 2 } 1 fxsettle_gateUnitCostWei = none := by decide
example : fxsettle_gateAcceptOwner fxsettle_gateInit 0 = none := by decide
end LeanVerify
