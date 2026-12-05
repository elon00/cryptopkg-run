import LeanVerify.Correctness
namespace LeanVerify
def cryptopkg_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cryptopkg_runMint cryptopkg_runInit 2 (2 * cryptopkg_runUnitCostWei)).isSome = true := by decide
example : cryptopkg_runMint { cryptopkg_runInit with locked := 2 } 1 cryptopkg_runUnitCostWei = none := by decide
example : cryptopkg_runAcceptOwner cryptopkg_runInit 0 = none := by decide
end LeanVerify
