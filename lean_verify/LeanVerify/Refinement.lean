import LeanVerify.Correctness
namespace LeanVerify
def grothx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (grothx_runMint grothx_runInit 2 (2 * grothx_runUnitCostWei)).isSome = true := by decide
example : grothx_runMint { grothx_runInit with locked := 2 } 1 grothx_runUnitCostWei = none := by decide
example : grothx_runAcceptOwner grothx_runInit 0 = none := by decide
end LeanVerify
