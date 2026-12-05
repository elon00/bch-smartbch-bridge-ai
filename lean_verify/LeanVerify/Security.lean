import LeanVerify.Invariants
namespace LeanVerify
theorem bch_smartbch_bridge_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_smartbch_bridge_aiMint st amt val = none := by
  simp [bch_smartbch_bridge_aiMint, hLock]

theorem bch_smartbch_bridge_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_smartbch_bridge_aiUnitCostWei) : bch_smartbch_bridge_aiMint st amt val = none := by
  unfold bch_smartbch_bridge_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_smartbch_bridge_ai_zero_owner_rejected (st : ContractState) :
    bch_smartbch_bridge_aiAcceptOwner st 0 = none := by
  simp [bch_smartbch_bridge_aiAcceptOwner]
end LeanVerify
