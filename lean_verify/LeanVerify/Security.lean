import LeanVerify.Invariants
namespace LeanVerify
theorem rram_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rramMint st amt val = none := by
  simp [rramMint, hLock]

theorem rram_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rramUnitCostWei) : rramMint st amt val = none := by
  unfold rramMint
  simp [Nat.not_le_of_lt hUnder]

theorem rram_zero_owner_rejected (st : ContractState) :
    rramAcceptOwner st 0 = none := by
  simp [rramAcceptOwner]
end LeanVerify
