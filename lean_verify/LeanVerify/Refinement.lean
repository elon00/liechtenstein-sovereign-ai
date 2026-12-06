import LeanVerify.Correctness
namespace LeanVerify
def liechtenstein_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (liechtenstein_sovereign_aiExecute liechtenstein_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : liechtenstein_sovereign_aiExecute liechtenstein_sovereign_aiInitNode 101 5 false = none := by decide
example : liechtenstein_sovereign_aiExecute { liechtenstein_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
