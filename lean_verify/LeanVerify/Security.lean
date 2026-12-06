import LeanVerify.Invariants
namespace LeanVerify
theorem pierre_agostini_ai_curve_price_nonzero (supply : Nat) :
    pierre_agostini_aiCurvePrice supply > 0 := by
  unfold pierre_agostini_aiCurvePrice pierre_agostini_aiInitialPrice
  omega

theorem pierre_agostini_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : pierre_agostini_aiDisburse st caller amt = none := by
  simp [pierre_agostini_aiDisburse, hAuth]

theorem pierre_agostini_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : pierre_agostini_aiDisburse st caller amt = none := by
  unfold pierre_agostini_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
