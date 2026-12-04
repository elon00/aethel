import LeanVerify.Invariants
namespace LeanVerify
theorem aethel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aethelMint st amt val = none := by
  simp [aethelMint, hLock]

theorem aethel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aethelUnitCostWei) : aethelMint st amt val = none := by
  unfold aethelMint
  simp [Nat.not_le_of_lt hUnder]

theorem aethel_zero_owner_rejected (st : ContractState) :
    aethelAcceptOwner st 0 = none := by
  simp [aethelAcceptOwner]
end LeanVerify
