-- Grounded in ocelot-pattern-matcher (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ocelot_pattern_matcherUnitCostWei : Nat := 100000
def ocelot_pattern_matcherMaxCap : Nat := 10000
def ocelot_pattern_matcherDecimals : Nat := 18
inductive OcelotPatternMatcherErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
