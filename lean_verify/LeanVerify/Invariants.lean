import LeanVerify.Transitions
namespace LeanVerify
def thunnus_bluefin_streamerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= thunnus_bluefin_streamerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
