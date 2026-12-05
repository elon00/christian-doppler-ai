import LeanVerify.Transitions
namespace LeanVerify
def christian_doppler_aiCurvePrice (supply : Nat) : Nat :=
  christian_doppler_aiInitialPrice + christian_doppler_aiSlope * supply
end LeanVerify
