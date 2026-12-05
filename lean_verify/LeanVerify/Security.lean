import LeanVerify.Invariants
namespace LeanVerify
theorem nasir_al_tusi_ai_curve_price_nonzero (supply : Nat) :
    nasir_al_tusi_aiCurvePrice supply > 0 := by
  unfold nasir_al_tusi_aiCurvePrice nasir_al_tusi_aiInitialPrice
  omega

theorem nasir_al_tusi_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : nasir_al_tusi_aiDisburse st caller amt = none := by
  simp [nasir_al_tusi_aiDisburse, hAuth]

theorem nasir_al_tusi_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : nasir_al_tusi_aiDisburse st caller amt = none := by
  unfold nasir_al_tusi_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
