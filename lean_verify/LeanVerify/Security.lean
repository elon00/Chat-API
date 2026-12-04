import LeanVerify.Invariants
namespace LeanVerify
theorem chat_api_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chat_apiMint st amt val = none := by
  simp [chat_apiMint, hLock]

theorem chat_api_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chat_apiUnitCostWei) : chat_apiMint st amt val = none := by
  unfold chat_apiMint
  simp [Nat.not_le_of_lt hUnder]

theorem chat_api_zero_owner_rejected (st : ContractState) :
    chat_apiAcceptOwner st 0 = none := by
  simp [chat_apiAcceptOwner]
end LeanVerify
