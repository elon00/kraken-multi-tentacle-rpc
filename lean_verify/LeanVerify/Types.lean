-- Grounded in kraken-multi-tentacle-rpc (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kraken_multi_tentacle_rpcUnitCostWei : Nat := 100000
def kraken_multi_tentacle_rpcMaxCap : Nat := 10000
def kraken_multi_tentacle_rpcDecimals : Nat := 18
inductive KrakenMultiTentacleRpcErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
