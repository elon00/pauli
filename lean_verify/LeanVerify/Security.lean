import LeanVerify.Invariants
namespace LeanVerify
theorem pauli_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pauliMint st amt val = none := by
  simp [pauliMint, hLock]

theorem pauli_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pauliUnitCostWei) : pauliMint st amt val = none := by
  unfold pauliMint
  simp [Nat.not_le_of_lt hUnder]

theorem pauli_zero_owner_rejected (st : ContractState) :
    pauliAcceptOwner st 0 = none := by
  simp [pauliAcceptOwner]
end LeanVerify
