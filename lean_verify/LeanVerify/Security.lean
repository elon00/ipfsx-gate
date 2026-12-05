import LeanVerify.Invariants
namespace LeanVerify
theorem ipfsx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ipfsx_gateMint st amt val = none := by
  simp [ipfsx_gateMint, hLock]

theorem ipfsx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ipfsx_gateUnitCostWei) : ipfsx_gateMint st amt val = none := by
  unfold ipfsx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem ipfsx_gate_zero_owner_rejected (st : ContractState) :
    ipfsx_gateAcceptOwner st 0 = none := by
  simp [ipfsx_gateAcceptOwner]
end LeanVerify
