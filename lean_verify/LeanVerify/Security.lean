import LeanVerify.Invariants
namespace LeanVerify
theorem thunnus_bluefin_streamer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : thunnus_bluefin_streamerMint st amt val = none := by
  simp [thunnus_bluefin_streamerMint, hLock]

theorem thunnus_bluefin_streamer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * thunnus_bluefin_streamerUnitCostWei) : thunnus_bluefin_streamerMint st amt val = none := by
  unfold thunnus_bluefin_streamerMint
  simp [Nat.not_le_of_lt hUnder]

theorem thunnus_bluefin_streamer_zero_owner_rejected (st : ContractState) :
    thunnus_bluefin_streamerAcceptOwner st 0 = none := by
  simp [thunnus_bluefin_streamerAcceptOwner]
end LeanVerify
