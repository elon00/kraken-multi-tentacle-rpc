import LeanVerify.Invariants
namespace LeanVerify
theorem kraken_multi_tentacle_rpc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kraken_multi_tentacle_rpcMint st amt val = none := by
  simp [kraken_multi_tentacle_rpcMint, hLock]

theorem kraken_multi_tentacle_rpc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kraken_multi_tentacle_rpcUnitCostWei) : kraken_multi_tentacle_rpcMint st amt val = none := by
  unfold kraken_multi_tentacle_rpcMint
  simp [Nat.not_le_of_lt hUnder]

theorem kraken_multi_tentacle_rpc_zero_owner_rejected (st : ContractState) :
    kraken_multi_tentacle_rpcAcceptOwner st 0 = none := by
  simp [kraken_multi_tentacle_rpcAcceptOwner]
end LeanVerify
