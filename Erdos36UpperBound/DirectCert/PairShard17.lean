module

public import Erdos36UpperBound.DirectConv
public import Erdos36UpperBound.DirectCert.PairShard13
public import Erdos36UpperBound.DirectData.A17
public import Erdos36UpperBound.DirectData.B03

@[expose] public section

namespace Erdos36UpperBound.DirectCert
open Erdos36UpperBound Erdos36UpperBound.DirectData
set_option maxHeartbeats 0

theorem pair_119 : verifyBlockPair A_119 B_027 126 1125899906842624 16 = some 163087619632789 := by decide +kernel
theorem pair_120 : verifyBlockPair A_120 B_026 126 1125899906842624 16 = some 7461132267111831635 := by decide +kernel
theorem pair_121 : verifyBlockPair A_121 B_025 126 1125899906842624 16 = some 52874005173672338967 := by decide +kernel
theorem pair_122 : verifyBlockPair A_122 B_024 126 1125899906842624 16 = some 73670735525516003336 := by decide +kernel
theorem pair_123 : verifyBlockPair A_123 B_023 126 1125899906842624 16 = some 71227838121452554091 := by decide +kernel
theorem pair_124 : verifyBlockPair A_124 B_022 126 1125899906842624 16 = some 65869891686517557488 := by decide +kernel
theorem pair_125 : verifyBlockPair A_125 B_021 126 1125899906842624 16 = some 48248252141713158394 := by decide +kernel

end Erdos36UpperBound.DirectCert

end
