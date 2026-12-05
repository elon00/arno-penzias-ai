import LeanVerify.Transitions
namespace LeanVerify
def arno_penzias_aiCurvePrice (supply : Nat) : Nat :=
  arno_penzias_aiInitialPrice + arno_penzias_aiSlope * supply
end LeanVerify
