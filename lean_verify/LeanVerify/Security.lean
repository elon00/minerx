import LeanVerify.Invariants
namespace LeanVerify
theorem minerx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : minerxMint st amt val = none := by
  simp [minerxMint, hLock]

theorem minerx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * minerxUnitCostWei) : minerxMint st amt val = none := by
  unfold minerxMint
  simp [Nat.not_le_of_lt hUnder]

theorem minerx_zero_owner_rejected (st : ContractState) :
    minerxAcceptOwner st 0 = none := by
  simp [minerxAcceptOwner]
end LeanVerify
