import LeanVerify.Security
namespace LeanVerify
theorem buy_preserves_launchpad_cap (c c' : LaunchpadCampaign) (tAmt dPaid : Nat)
    (hBuy : buyLaunchpadTokens c tAmt dPaid = some c') :
    launchpadWithinCap c' := by
  unfold buyLaunchpadTokens at hBuy
  split at hBuy
  · contradiction
  · split at hBuy
    · contradiction
    · split at hBuy
      · contradiction
      · injection hBuy with hEq
        subst hEq
        unfold launchpadWithinCap
        dsimp only
        omega

theorem x402_fee_split_exact (inv inv' : X402InvoiceState) (amt : Nat)
    (hSettle : settleX402Invoice inv amt = some inv') :
    x402SplitConserved inv' := by
  unfold settleX402Invoice at hSettle
  split at hSettle
  · contradiction
  · split at hSettle
    · contradiction
    · injection hSettle with hEq
      subst hEq
      unfold x402SplitConserved
      dsimp only
      have hFeeBound : (amt * x402ProtocolFeeBps) / bpsDenominator <= amt := by
        unfold x402ProtocolFeeBps bpsDenominator
        omega
      omega

theorem qdot_transfer_conserves_balance (q q' : QdotState) (amt : Nat)
    (hTx : qdotTransfer q amt = some q') :
    q'.senderBal + q'.recipientBal = q.senderBal + q.recipientBal := by
  unfold qdotTransfer at hTx
  split at hTx
  · contradiction
  · split at hTx
    · contradiction
    · injection hTx with hEq
      subst hEq
      dsimp only
      omega
end LeanVerify
