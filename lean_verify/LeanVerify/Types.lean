-- Grounded in alan-turing-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def alan_turing_aiUnitCostWei : Nat := 1
def alan_turing_aiMaxCap : Nat := 10000
def alan_turing_aiDecimals : Nat := 9
inductive AlanTuringAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
