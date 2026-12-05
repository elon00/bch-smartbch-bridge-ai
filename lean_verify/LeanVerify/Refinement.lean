import LeanVerify.Correctness
namespace LeanVerify
def bch_smartbch_bridge_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_smartbch_bridge_aiMint bch_smartbch_bridge_aiInit 2 (2 * bch_smartbch_bridge_aiUnitCostWei)).isSome = true := by decide
example : bch_smartbch_bridge_aiMint { bch_smartbch_bridge_aiInit with locked := 2 } 1 bch_smartbch_bridge_aiUnitCostWei = none := by decide
example : bch_smartbch_bridge_aiAcceptOwner bch_smartbch_bridge_aiInit 0 = none := by decide
end LeanVerify
