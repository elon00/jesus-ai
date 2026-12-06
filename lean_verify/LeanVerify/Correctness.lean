import LeanVerify.Security
namespace LeanVerify
theorem jesus_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : jesus_aiMint st amt val = some st') :
    st'.totalSupply <= jesus_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold jesus_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem jesus_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : jesus_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold jesus_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
