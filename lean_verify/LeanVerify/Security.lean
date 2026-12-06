import LeanVerify.Invariants
namespace LeanVerify
theorem robert_hooke_ai_curve_price_nonzero (supply : Nat) :
    robert_hooke_aiCurvePrice supply > 0 := by
  unfold robert_hooke_aiCurvePrice robert_hooke_aiInitialPrice
  omega

theorem robert_hooke_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : robert_hooke_aiDisburse st caller amt = none := by
  simp [robert_hooke_aiDisburse, hAuth]

theorem robert_hooke_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : robert_hooke_aiDisburse st caller amt = none := by
  unfold robert_hooke_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
