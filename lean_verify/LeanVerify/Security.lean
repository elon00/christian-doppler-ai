import LeanVerify.Invariants
namespace LeanVerify
theorem christian_doppler_ai_curve_price_nonzero (supply : Nat) :
    christian_doppler_aiCurvePrice supply > 0 := by
  unfold christian_doppler_aiCurvePrice christian_doppler_aiInitialPrice
  omega

theorem christian_doppler_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : christian_doppler_aiDisburse st caller amt = none := by
  simp [christian_doppler_aiDisburse, hAuth]

theorem christian_doppler_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : christian_doppler_aiDisburse st caller amt = none := by
  unfold christian_doppler_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
