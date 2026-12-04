import LeanVerify.Correctness
namespace LeanVerify
def jouleInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (jouleMint jouleInit 2 (2 * jouleUnitCostWei)).isSome = true := by decide
example : jouleMint { jouleInit with locked := 2 } 1 jouleUnitCostWei = none := by decide
example : jouleAcceptOwner jouleInit 0 = none := by decide
end LeanVerify
