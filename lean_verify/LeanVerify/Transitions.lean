import LeanVerify.State
namespace LeanVerify
def kraken_multi_tentacle_rpcMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * kraken_multi_tentacle_rpcUnitCostWei then none
  else if st.totalSupply + amount > kraken_multi_tentacle_rpcMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def kraken_multi_tentacle_rpcAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
