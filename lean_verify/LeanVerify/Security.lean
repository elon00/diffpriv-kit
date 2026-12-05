import LeanVerify.Invariants
namespace LeanVerify
theorem diffpriv_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : diffpriv_kitMint st amt val = none := by
  simp [diffpriv_kitMint, hLock]

theorem diffpriv_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * diffpriv_kitUnitCostWei) : diffpriv_kitMint st amt val = none := by
  unfold diffpriv_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem diffpriv_kit_zero_owner_rejected (st : ContractState) :
    diffpriv_kitAcceptOwner st 0 = none := by
  simp [diffpriv_kitAcceptOwner]
end LeanVerify
