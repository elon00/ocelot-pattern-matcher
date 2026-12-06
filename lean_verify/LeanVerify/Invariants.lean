import LeanVerify.Transitions
namespace LeanVerify
def ocelot_pattern_matcherSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ocelot_pattern_matcherMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
