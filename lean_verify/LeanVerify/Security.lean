import LeanVerify.Invariants
namespace LeanVerify
theorem alan_turing_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : alan_turing_aiMint st amt val = none := by
  simp [alan_turing_aiMint, hLock]

theorem alan_turing_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * alan_turing_aiUnitCostWei) : alan_turing_aiMint st amt val = none := by
  unfold alan_turing_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem alan_turing_ai_zero_owner_rejected (st : ContractState) :
    alan_turing_aiAcceptOwner st 0 = none := by
  simp [alan_turing_aiAcceptOwner]
end LeanVerify
