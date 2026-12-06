import LeanVerify.Correctness
namespace LeanVerify
def chemoreceptor_chemical_phInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chemoreceptor_chemical_phMint chemoreceptor_chemical_phInit 2 (2 * chemoreceptor_chemical_phUnitCostWei)).isSome = true := by decide
example : chemoreceptor_chemical_phMint { chemoreceptor_chemical_phInit with locked := 2 } 1 chemoreceptor_chemical_phUnitCostWei = none := by decide
example : chemoreceptor_chemical_phAcceptOwner chemoreceptor_chemical_phInit 0 = none := by decide
end LeanVerify
