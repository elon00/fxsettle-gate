import LeanVerify.Invariants
namespace LeanVerify
theorem fxsettle_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fxsettle_gateMint st amt val = none := by
  simp [fxsettle_gateMint, hLock]

theorem fxsettle_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fxsettle_gateUnitCostWei) : fxsettle_gateMint st amt val = none := by
  unfold fxsettle_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem fxsettle_gate_zero_owner_rejected (st : ContractState) :
    fxsettle_gateAcceptOwner st 0 = none := by
  simp [fxsettle_gateAcceptOwner]
end LeanVerify
