-- Grounded in qmoosa-zk-recursive-engine (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, tests/reality_check_harness.py)
namespace LeanVerify
def qmoosa_zk_recursive_engineUnitCostWei : Nat := 100000
def qmoosa_zk_recursive_engineMaxCap : Nat := 10000
def qmoosa_zk_recursive_engineDecimals : Nat := 18
inductive QmoosaZkRecursiveEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
