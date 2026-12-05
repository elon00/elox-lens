import LeanVerify.Invariants
namespace LeanVerify
theorem elox_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : elox_lensMint st amt val = none := by
  simp [elox_lensMint, hLock]

theorem elox_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * elox_lensUnitCostWei) : elox_lensMint st amt val = none := by
  unfold elox_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem elox_lens_zero_owner_rejected (st : ContractState) :
    elox_lensAcceptOwner st 0 = none := by
  simp [elox_lensAcceptOwner]
end LeanVerify
