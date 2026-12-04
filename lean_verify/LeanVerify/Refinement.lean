import LeanVerify.Correctness
namespace LeanVerify
def emptyInv : X402InvoiceState := { isSettled := false, grossAmount := 0, feePaid := 0, netPaid := 0 }
example : (settleX402Invoice emptyInv 10000).map (fun x => (x.feePaid, x.netPaid)) = some (100, 9900) := by decide
example : treasuryFeeBps = 250 /\ x402ProtocolFeeBps = 100 := by decide
end LeanVerify
