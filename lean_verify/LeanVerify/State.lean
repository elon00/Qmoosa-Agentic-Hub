import LeanVerify.Types
namespace LeanVerify
structure LaunchpadCampaign where
  tokensForSale : Nat
  tokensSold : Nat
  totalDotRaised : Nat
  finalized : Bool
  deriving Repr, DecidableEq

structure QdotState where
  paused : Bool
  totalSupply : Nat
  senderBal : Nat
  recipientBal : Nat
  deriving Repr, DecidableEq

structure X402InvoiceState where
  isSettled : Bool
  grossAmount : Nat
  feePaid : Nat
  netPaid : Nat
  deriving Repr, DecidableEq
end LeanVerify
