import LeanVerify.Invariants
namespace LeanVerify
theorem joule_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : jouleMint st amt val = none := by
  simp [jouleMint, hLock]

theorem joule_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * jouleUnitCostWei) : jouleMint st amt val = none := by
  unfold jouleMint
  simp [Nat.not_le_of_lt hUnder]

theorem joule_zero_owner_rejected (st : ContractState) :
    jouleAcceptOwner st 0 = none := by
  simp [jouleAcceptOwner]
end LeanVerify
