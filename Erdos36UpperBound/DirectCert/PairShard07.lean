module

public import Erdos36UpperBound.DirectConv
public import Erdos36UpperBound.DirectCert.PairShard03
public import Erdos36UpperBound.DirectData.A07
public import Erdos36UpperBound.DirectData.B13

@[expose] public section

namespace Erdos36UpperBound.DirectCert
open Erdos36UpperBound Erdos36UpperBound.DirectData
set_option maxHeartbeats 0

theorem pair_049 : verifyBlockPair A_049 B_097 126 1125899906842624 16 = some 54208968121912538494 := by decide +kernel
theorem pair_050 : verifyBlockPair A_050 B_096 126 1125899906842624 16 = some 73150662619271174626 := by decide +kernel
theorem pair_051 : verifyBlockPair A_051 B_095 126 1125899906842624 16 = some 58742171005811032126 := by decide +kernel
theorem pair_052 : verifyBlockPair A_052 B_094 126 1125899906842624 16 = some 31785527025040461845 := by decide +kernel
theorem pair_053 : verifyBlockPair A_053 B_093 126 1125899906842624 16 = some 31500197185363179965 := by decide +kernel
theorem pair_054 : verifyBlockPair A_054 B_092 126 1125899906842624 16 = some 59521739017971309076 := by decide +kernel
theorem pair_055 : verifyBlockPair A_055 B_091 126 1125899906842624 16 = some 73383103634792464752 := by decide +kernel

end Erdos36UpperBound.DirectCert

end
