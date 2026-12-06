import LeanVerify.Correctness
namespace LeanVerify
def wireguardx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wireguardx_gateMint wireguardx_gateInit 2 (2 * wireguardx_gateUnitCostWei)).isSome = true := by decide
example : wireguardx_gateMint { wireguardx_gateInit with locked := 2 } 1 wireguardx_gateUnitCostWei = none := by decide
example : wireguardx_gateAcceptOwner wireguardx_gateInit 0 = none := by decide
end LeanVerify
