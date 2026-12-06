import LeanVerify.Transitions
namespace LeanVerify
def pierre_agostini_aiCurvePrice (supply : Nat) : Nat :=
  pierre_agostini_aiInitialPrice + pierre_agostini_aiSlope * supply
end LeanVerify
