-- Grounded in tum-crosschain-relay-ai (contracts/TUMRELAYProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_crosschain_relay_aiUnitCostWei : Nat := 100000
def tum_crosschain_relay_aiMaxCap : Nat := 10000
def tum_crosschain_relay_aiDecimals : Nat := 9
inductive TumCrosschainRelayAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
