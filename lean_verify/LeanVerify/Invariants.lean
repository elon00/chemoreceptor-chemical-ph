import LeanVerify.Transitions
namespace LeanVerify
def chemoreceptor_chemical_phSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chemoreceptor_chemical_phMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
