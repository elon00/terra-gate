import LeanVerify.Invariants
namespace LeanVerify
theorem terra_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : terra_gateMint st amt val = none := by
  simp [terra_gateMint, hLock]

theorem terra_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * terra_gateUnitCostWei) : terra_gateMint st amt val = none := by
  unfold terra_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem terra_gate_zero_owner_rejected (st : ContractState) :
    terra_gateAcceptOwner st 0 = none := by
  simp [terra_gateAcceptOwner]
end LeanVerify
