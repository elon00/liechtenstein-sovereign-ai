import LeanVerify.Invariants
namespace LeanVerify
theorem liechtenstein_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : liechtenstein_sovereign_aiExecute st n c sig = none := by
  simp [liechtenstein_sovereign_aiExecute, hP]

theorem liechtenstein_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    liechtenstein_sovereign_aiExecute st n c false = none := by
  simp [liechtenstein_sovereign_aiExecute]

theorem liechtenstein_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : liechtenstein_sovereign_aiExecute st n c sig = none := by
  unfold liechtenstein_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
