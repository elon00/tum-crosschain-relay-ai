import LeanVerify.Invariants
namespace LeanVerify
theorem tum_crosschain_relay_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_crosschain_relay_aiMint st amt val = none := by
  simp [tum_crosschain_relay_aiMint, hLock]

theorem tum_crosschain_relay_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_crosschain_relay_aiUnitCostWei) : tum_crosschain_relay_aiMint st amt val = none := by
  unfold tum_crosschain_relay_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_crosschain_relay_ai_zero_owner_rejected (st : ContractState) :
    tum_crosschain_relay_aiAcceptOwner st 0 = none := by
  simp [tum_crosschain_relay_aiAcceptOwner]
end LeanVerify
