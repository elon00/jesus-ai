import LeanVerify.Correctness
namespace LeanVerify
def jesus_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (jesus_aiMint jesus_aiInit 2 (2 * jesus_aiUnitCostWei)).isSome = true := by decide
example : jesus_aiMint { jesus_aiInit with locked := 2 } 1 jesus_aiUnitCostWei = none := by decide
example : jesus_aiAcceptOwner jesus_aiInit 0 = none := by decide
end LeanVerify
