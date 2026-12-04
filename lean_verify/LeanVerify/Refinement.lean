import LeanVerify.Correctness
namespace LeanVerify
def pauliInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pauliMint pauliInit 2 (2 * pauliUnitCostWei)).isSome = true := by decide
example : pauliMint { pauliInit with locked := 2 } 1 pauliUnitCostWei = none := by decide
example : pauliAcceptOwner pauliInit 0 = none := by decide
end LeanVerify
