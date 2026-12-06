import LeanVerify.Correctness
namespace LeanVerify
def kraken_multi_tentacle_rpcInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kraken_multi_tentacle_rpcMint kraken_multi_tentacle_rpcInit 2 (2 * kraken_multi_tentacle_rpcUnitCostWei)).isSome = true := by decide
example : kraken_multi_tentacle_rpcMint { kraken_multi_tentacle_rpcInit with locked := 2 } 1 kraken_multi_tentacle_rpcUnitCostWei = none := by decide
example : kraken_multi_tentacle_rpcAcceptOwner kraken_multi_tentacle_rpcInit 0 = none := by decide
end LeanVerify
