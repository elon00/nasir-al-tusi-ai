import LeanVerify.Correctness
namespace LeanVerify
def nasir_al_tusi_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (nasir_al_tusi_aiDisburse nasir_al_tusi_aiInitReserve 7 200).isSome = true := by decide
example : nasir_al_tusi_aiDisburse nasir_al_tusi_aiInitReserve 9 200 = none := by decide
example : nasir_al_tusi_aiDisburse nasir_al_tusi_aiInitReserve 7 600 = none := by decide
end LeanVerify
