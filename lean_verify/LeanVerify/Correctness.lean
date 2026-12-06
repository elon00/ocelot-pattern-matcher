import LeanVerify.Security
namespace LeanVerify
theorem ocelot_pattern_matcher_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ocelot_pattern_matcherMint st amt val = some st') :
    st'.totalSupply <= ocelot_pattern_matcherMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ocelot_pattern_matcherMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ocelot_pattern_matcher_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ocelot_pattern_matcherMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ocelot_pattern_matcherMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
