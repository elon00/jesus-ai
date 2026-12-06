-- Grounded in jesus-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def jesus_aiUnitCostWei : Nat := 1
def jesus_aiMaxCap : Nat := 10000
def jesus_aiDecimals : Nat := 9
inductive JesusAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
