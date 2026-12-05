import LeanVerify.Correctness
namespace LeanVerify
def alan_turing_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (alan_turing_aiMint alan_turing_aiInit 2 (2 * alan_turing_aiUnitCostWei)).isSome = true := by decide
example : alan_turing_aiMint { alan_turing_aiInit with locked := 2 } 1 alan_turing_aiUnitCostWei = none := by decide
example : alan_turing_aiAcceptOwner alan_turing_aiInit 0 = none := by decide
end LeanVerify
