import LeanVerify.Transitions
namespace LeanVerify
def launchpadWithinCap (c : LaunchpadCampaign) : Prop :=
  c.tokensSold <= c.tokensForSale

def x402SplitConserved (inv : X402InvoiceState) : Prop :=
  inv.feePaid + inv.netPaid = inv.grossAmount
end LeanVerify
