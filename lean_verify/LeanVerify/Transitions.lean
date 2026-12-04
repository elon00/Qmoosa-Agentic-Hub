import LeanVerify.State
namespace LeanVerify
def buyLaunchpadTokens (c : LaunchpadCampaign) (tokenAmt dotPaid : Nat) :
    Option LaunchpadCampaign :=
  if c.finalized then none
  else if dotPaid = 0 then none
  else if c.tokensSold + tokenAmt > c.tokensForSale then none
  else some { c with tokensSold := c.tokensSold + tokenAmt, totalDotRaised := c.totalDotRaised + dotPaid }

def qdotTransfer (q : QdotState) (amount : Nat) : Option QdotState :=
  if q.paused then none
  else if q.senderBal < amount then none
  else some { q with senderBal := q.senderBal - amount, recipientBal := q.recipientBal + amount }

def settleX402Invoice (inv : X402InvoiceState) (paymentAmt : Nat) : Option X402InvoiceState :=
  if inv.isSettled then none
  else if paymentAmt = 0 then none
  else
    let fee := (paymentAmt * x402ProtocolFeeBps) / bpsDenominator
    let net := paymentAmt - fee
    some { isSettled := true, grossAmount := paymentAmt, feePaid := fee, netPaid := net }
end LeanVerify
