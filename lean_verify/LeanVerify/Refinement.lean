import LeanVerify.Correctness
namespace LeanVerify
def thunnus_bluefin_streamerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (thunnus_bluefin_streamerMint thunnus_bluefin_streamerInit 2 (2 * thunnus_bluefin_streamerUnitCostWei)).isSome = true := by decide
example : thunnus_bluefin_streamerMint { thunnus_bluefin_streamerInit with locked := 2 } 1 thunnus_bluefin_streamerUnitCostWei = none := by decide
example : thunnus_bluefin_streamerAcceptOwner thunnus_bluefin_streamerInit 0 = none := by decide
end LeanVerify
