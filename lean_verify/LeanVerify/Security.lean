import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_zk_recursive_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_zk_recursive_engineMint st amt val = none := by
  simp [qmoosa_zk_recursive_engineMint, hLock]

theorem qmoosa_zk_recursive_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_zk_recursive_engineUnitCostWei) : qmoosa_zk_recursive_engineMint st amt val = none := by
  unfold qmoosa_zk_recursive_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_zk_recursive_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_zk_recursive_engineAcceptOwner st 0 = none := by
  simp [qmoosa_zk_recursive_engineAcceptOwner]
end LeanVerify
