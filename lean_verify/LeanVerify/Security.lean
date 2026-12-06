import LeanVerify.Invariants
namespace LeanVerify
theorem honduras_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : honduras_sovereign_aiExecute st n c sig = none := by
  simp [honduras_sovereign_aiExecute, hP]

theorem honduras_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    honduras_sovereign_aiExecute st n c false = none := by
  simp [honduras_sovereign_aiExecute]

theorem honduras_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : honduras_sovereign_aiExecute st n c sig = none := by
  unfold honduras_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
