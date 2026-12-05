import LeanVerify.Correctness
namespace LeanVerify
def christian_doppler_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (christian_doppler_aiDisburse christian_doppler_aiInitReserve 7 200).isSome = true := by decide
example : christian_doppler_aiDisburse christian_doppler_aiInitReserve 9 200 = none := by decide
example : christian_doppler_aiDisburse christian_doppler_aiInitReserve 7 600 = none := by decide
end LeanVerify
