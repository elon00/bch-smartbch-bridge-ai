-- Grounded in bch-smartbch-bridge-ai (contracts/BCHBRDGProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_smartbch_bridge_aiUnitCostWei : Nat := 100000
def bch_smartbch_bridge_aiMaxCap : Nat := 10000
def bch_smartbch_bridge_aiDecimals : Nat := 9
inductive BchSmartbchBridgeAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
