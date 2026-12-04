import LeanVerify.Security
namespace LeanVerify
theorem chat_api_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : chat_apiMint st amt val = some st') :
    st'.totalSupply <= chat_apiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold chat_apiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem chat_api_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : chat_apiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold chat_apiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
