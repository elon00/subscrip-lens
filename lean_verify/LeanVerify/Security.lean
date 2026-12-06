import LeanVerify.Invariants
namespace LeanVerify
theorem subscrip_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : subscrip_lensMint st amt val = none := by
  simp [subscrip_lensMint, hLock]

theorem subscrip_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * subscrip_lensUnitCostWei) : subscrip_lensMint st amt val = none := by
  unfold subscrip_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem subscrip_lens_zero_owner_rejected (st : ContractState) :
    subscrip_lensAcceptOwner st 0 = none := by
  simp [subscrip_lensAcceptOwner]
end LeanVerify
