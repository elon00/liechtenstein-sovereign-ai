-- Grounded in liechtenstein-sovereign-ai (scripts/rea_inspector.py, scripts/rsi_engine.py, src/conway_consensus.py, src/pqc_layer.py)
namespace LeanVerify
def liechtenstein_sovereign_aiQuotaCap : Nat := 10000
def liechtenstein_sovereign_aiEpochUnit : Nat := 100000
inductive LiechtensteinSovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
