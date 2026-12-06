import LeanVerify.Correctness
namespace LeanVerify
def tum_crosschain_relay_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tum_crosschain_relay_aiMint tum_crosschain_relay_aiInit 2 (2 * tum_crosschain_relay_aiUnitCostWei)).isSome = true := by decide
example : tum_crosschain_relay_aiMint { tum_crosschain_relay_aiInit with locked := 2 } 1 tum_crosschain_relay_aiUnitCostWei = none := by decide
example : tum_crosschain_relay_aiAcceptOwner tum_crosschain_relay_aiInit 0 = none := by decide
end LeanVerify
