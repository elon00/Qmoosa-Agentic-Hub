import LeanVerify.Invariants
namespace LeanVerify
theorem x402_no_double_settlement (inv : X402InvoiceState) (amt : Nat)
    (hSet : inv.isSettled = true) :
    settleX402Invoice inv amt = none := by
  simp [settleX402Invoice, hSet]

theorem qdot_paused_blocks_transfer (q : QdotState) (amt : Nat)
    (hPaused : q.paused = true) :
    qdotTransfer q amt = none := by
  simp [qdotTransfer, hPaused]

theorem launchpad_finalized_blocks_buy (c : LaunchpadCampaign) (tAmt dPaid : Nat)
    (hFin : c.finalized = true) :
    buyLaunchpadTokens c tAmt dPaid = none := by
  simp [buyLaunchpadTokens, hFin]
end LeanVerify
