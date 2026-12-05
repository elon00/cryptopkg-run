import LeanVerify.Transitions
namespace LeanVerify
def cryptopkg_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cryptopkg_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
