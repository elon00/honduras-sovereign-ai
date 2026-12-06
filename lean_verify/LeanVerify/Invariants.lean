import LeanVerify.Transitions
namespace LeanVerify
def honduras_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= honduras_sovereign_aiQuotaCap
end LeanVerify
