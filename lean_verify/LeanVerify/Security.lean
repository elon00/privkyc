import LeanVerify.Invariants
namespace LeanVerify
theorem privkyc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : privkycMint st amt val = none := by
  simp [privkycMint, hLock]

theorem privkyc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * privkycUnitCostWei) : privkycMint st amt val = none := by
  unfold privkycMint
  simp [Nat.not_le_of_lt hUnder]

theorem privkyc_zero_owner_rejected (st : ContractState) :
    privkycAcceptOwner st 0 = none := by
  simp [privkycAcceptOwner]
end LeanVerify
