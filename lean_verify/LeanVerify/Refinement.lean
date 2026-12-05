import LeanVerify.Correctness
namespace LeanVerify
def diffpriv_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (diffpriv_kitMint diffpriv_kitInit 2 (2 * diffpriv_kitUnitCostWei)).isSome = true := by decide
example : diffpriv_kitMint { diffpriv_kitInit with locked := 2 } 1 diffpriv_kitUnitCostWei = none := by decide
example : diffpriv_kitAcceptOwner diffpriv_kitInit 0 = none := by decide
end LeanVerify
