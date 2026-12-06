import LeanVerify.Security
namespace LeanVerify
theorem thunnus_bluefin_streamer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : thunnus_bluefin_streamerMint st amt val = some st') :
    st'.totalSupply <= thunnus_bluefin_streamerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold thunnus_bluefin_streamerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem thunnus_bluefin_streamer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : thunnus_bluefin_streamerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold thunnus_bluefin_streamerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
