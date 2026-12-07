import LeanVerify.Invariants
namespace LeanVerify
theorem chemoreceptor_chemical_ph_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chemoreceptor_chemical_phMint st amt val = none := by
  simp [chemoreceptor_chemical_phMint, hLock]

theorem chemoreceptor_chemical_ph_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chemoreceptor_chemical_phUnitCostWei) : chemoreceptor_chemical_phMint st amt val = none := by
  unfold chemoreceptor_chemical_phMint
  simp [Nat.not_le_of_lt hUnder]

theorem chemoreceptor_chemical_ph_zero_owner_rejected (st : ContractState) :
    chemoreceptor_chemical_phAcceptOwner st 0 = none := by
  simp [chemoreceptor_chemical_phAcceptOwner]
end LeanVerify
