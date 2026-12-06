import LeanVerify.State
namespace LeanVerify
def nasir_al_tusi_aiMintCurve (st : ReserveState) (paidUnits minted : Nat) : Option ReserveState :=
  if !st.initialized || paidUnits = 0 then none
  else some { st with
    totalSupply := st.totalSupply + minted,
    reserveLamports := st.reserveLamports + paidUnits }

def nasir_al_tusi_aiDisburse (st : ReserveState) (caller amt : Nat) : Option ReserveState :=
  if !st.initialized || caller != st.authority || amt > st.reserveLamports then none
  else some { st with reserveLamports := st.reserveLamports - amt }
end LeanVerify
