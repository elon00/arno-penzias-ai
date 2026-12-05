import LeanVerify.Invariants
namespace LeanVerify
theorem arno_penzias_ai_curve_price_nonzero (supply : Nat) :
    arno_penzias_aiCurvePrice supply > 0 := by
  unfold arno_penzias_aiCurvePrice arno_penzias_aiInitialPrice
  omega

theorem arno_penzias_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : arno_penzias_aiDisburse st caller amt = none := by
  simp [arno_penzias_aiDisburse, hAuth]

theorem arno_penzias_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : arno_penzias_aiDisburse st caller amt = none := by
  unfold arno_penzias_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
