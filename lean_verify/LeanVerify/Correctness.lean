import LeanVerify.Security
namespace LeanVerify
theorem chemoreceptor_chemical_ph_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : chemoreceptor_chemical_phMint st amt val = some st') :
    st'.totalSupply <= chemoreceptor_chemical_phMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold chemoreceptor_chemical_phMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem chemoreceptor_chemical_ph_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : chemoreceptor_chemical_phMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold chemoreceptor_chemical_phMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
