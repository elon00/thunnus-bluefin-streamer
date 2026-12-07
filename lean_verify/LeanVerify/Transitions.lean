import LeanVerify.State
namespace LeanVerify
def thunnus_bluefin_streamerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * thunnus_bluefin_streamerUnitCostWei then none
  else if st.totalSupply + amount > thunnus_bluefin_streamerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def thunnus_bluefin_streamerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
