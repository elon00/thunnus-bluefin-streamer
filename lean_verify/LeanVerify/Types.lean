-- Grounded in thunnus-bluefin-streamer (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def thunnus_bluefin_streamerUnitCostWei : Nat := 100000
def thunnus_bluefin_streamerMaxCap : Nat := 10000
def thunnus_bluefin_streamerDecimals : Nat := 18
inductive ThunnusBluefinStreamerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
