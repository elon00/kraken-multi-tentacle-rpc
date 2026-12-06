import LeanVerify.Transitions
namespace LeanVerify
def kraken_multi_tentacle_rpcSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kraken_multi_tentacle_rpcMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
