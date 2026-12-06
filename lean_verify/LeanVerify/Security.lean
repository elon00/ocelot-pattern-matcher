import LeanVerify.Invariants
namespace LeanVerify
theorem ocelot_pattern_matcher_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ocelot_pattern_matcherMint st amt val = none := by
  simp [ocelot_pattern_matcherMint, hLock]

theorem ocelot_pattern_matcher_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ocelot_pattern_matcherUnitCostWei) : ocelot_pattern_matcherMint st amt val = none := by
  unfold ocelot_pattern_matcherMint
  simp [Nat.not_le_of_lt hUnder]

theorem ocelot_pattern_matcher_zero_owner_rejected (st : ContractState) :
    ocelot_pattern_matcherAcceptOwner st 0 = none := by
  simp [ocelot_pattern_matcherAcceptOwner]
end LeanVerify
