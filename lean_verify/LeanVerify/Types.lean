-- Grounded in chemoreceptor-chemical-ph (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chemoreceptor_chemical_phUnitCostWei : Nat := 100000
def chemoreceptor_chemical_phMaxCap : Nat := 10000
def chemoreceptor_chemical_phDecimals : Nat := 18
inductive ChemoreceptorChemicalPhErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
