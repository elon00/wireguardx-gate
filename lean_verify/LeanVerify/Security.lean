import LeanVerify.Invariants
namespace LeanVerify
theorem wireguardx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wireguardx_gateMint st amt val = none := by
  simp [wireguardx_gateMint, hLock]

theorem wireguardx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wireguardx_gateUnitCostWei) : wireguardx_gateMint st amt val = none := by
  unfold wireguardx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem wireguardx_gate_zero_owner_rejected (st : ContractState) :
    wireguardx_gateAcceptOwner st 0 = none := by
  simp [wireguardx_gateAcceptOwner]
end LeanVerify
