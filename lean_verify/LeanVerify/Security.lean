import LeanVerify.Invariants
namespace LeanVerify
theorem jesus_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : jesus_aiMint st amt val = none := by
  simp [jesus_aiMint, hLock]

theorem jesus_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * jesus_aiUnitCostWei) : jesus_aiMint st amt val = none := by
  unfold jesus_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem jesus_ai_zero_owner_rejected (st : ContractState) :
    jesus_aiAcceptOwner st 0 = none := by
  simp [jesus_aiAcceptOwner]
end LeanVerify
