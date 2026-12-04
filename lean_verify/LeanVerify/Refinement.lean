import LeanVerify.Correctness
namespace LeanVerify
def privkycInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (privkycMint privkycInit 2 (2 * privkycUnitCostWei)).isSome = true := by decide
example : privkycMint { privkycInit with locked := 2 } 1 privkycUnitCostWei = none := by decide
example : privkycAcceptOwner privkycInit 0 = none := by decide
end LeanVerify
