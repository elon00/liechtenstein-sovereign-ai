import LeanVerify.Transitions
namespace LeanVerify
def liechtenstein_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= liechtenstein_sovereign_aiQuotaCap
end LeanVerify
