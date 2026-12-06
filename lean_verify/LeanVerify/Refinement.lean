import LeanVerify.Correctness
namespace LeanVerify
def subscrip_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (subscrip_lensMint subscrip_lensInit 2 (2 * subscrip_lensUnitCostWei)).isSome = true := by decide
example : subscrip_lensMint { subscrip_lensInit with locked := 2 } 1 subscrip_lensUnitCostWei = none := by decide
example : subscrip_lensAcceptOwner subscrip_lensInit 0 = none := by decide
end LeanVerify
