import LeanVerify.Correctness
namespace LeanVerify
def ocelot_pattern_matcherInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ocelot_pattern_matcherMint ocelot_pattern_matcherInit 2 (2 * ocelot_pattern_matcherUnitCostWei)).isSome = true := by decide
example : ocelot_pattern_matcherMint { ocelot_pattern_matcherInit with locked := 2 } 1 ocelot_pattern_matcherUnitCostWei = none := by decide
example : ocelot_pattern_matcherAcceptOwner ocelot_pattern_matcherInit 0 = none := by decide
end LeanVerify
