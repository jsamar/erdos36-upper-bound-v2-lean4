module

public import Erdos36UpperBound.DirectConv
public import Erdos36UpperBound.DirectData.All
public import Erdos36UpperBound.DirectData.A03
public import Erdos36UpperBound.DirectData.B17

@[expose] public section

namespace Erdos36UpperBound.DirectCert
open Erdos36UpperBound Erdos36UpperBound.DirectData
set_option maxHeartbeats 0

theorem pair_021 : verifyBlockPair A_021 B_125 126 1125899906842624 16 = some 48248252150669415435 := by decide +kernel
theorem pair_022 : verifyBlockPair A_022 B_124 126 1125899906842624 16 = some 65869891677841463255 := by decide +kernel
theorem pair_023 : verifyBlockPair A_023 B_123 126 1125899906842624 16 = some 71227838121172753909 := by decide +kernel
theorem pair_024 : verifyBlockPair A_024 B_122 126 1125899906842624 16 = some 73670735525373182806 := by decide +kernel
theorem pair_025 : verifyBlockPair A_025 B_121 126 1125899906842624 16 = some 52874005173803344052 := by decide +kernel
theorem pair_026 : verifyBlockPair A_026 B_120 126 1125899906842624 16 = some 7461132267124075836 := by decide +kernel
theorem pair_027 : verifyBlockPair A_027 B_119 126 1125899906842624 16 = some 163087619530654 := by decide +kernel

end Erdos36UpperBound.DirectCert

end
