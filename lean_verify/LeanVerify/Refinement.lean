import LeanVerify.Correctness
namespace LeanVerify
def chat_apiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chat_apiMint chat_apiInit 2 (2 * chat_apiUnitCostWei)).isSome = true := by decide
example : chat_apiMint { chat_apiInit with locked := 2 } 1 chat_apiUnitCostWei = none := by decide
example : chat_apiAcceptOwner chat_apiInit 0 = none := by decide
end LeanVerify
