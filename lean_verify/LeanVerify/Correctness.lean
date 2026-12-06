import LeanVerify.Security
namespace LeanVerify
theorem kraken_multi_tentacle_rpc_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : kraken_multi_tentacle_rpcMint st amt val = some st') :
    st'.totalSupply <= kraken_multi_tentacle_rpcMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold kraken_multi_tentacle_rpcMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem kraken_multi_tentacle_rpc_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : kraken_multi_tentacle_rpcMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold kraken_multi_tentacle_rpcMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
