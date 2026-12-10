module

public import Erdos36UpperBound.DirectConv
public import Erdos36UpperBound.DirectCert.PairShard07
public import Erdos36UpperBound.DirectData.A11
public import Erdos36UpperBound.DirectData.B09

@[expose] public section

namespace Erdos36UpperBound.DirectCert
open Erdos36UpperBound Erdos36UpperBound.DirectData
set_option maxHeartbeats 0

theorem pair_077 : verifyBlockPair A_077 B_069 126 1125899906842624 16 = some 70529333552392044305 := by decide +kernel
theorem pair_078 : verifyBlockPair A_078 B_068 126 1125899906842624 16 = some 62565078180742690882 := by decide +kernel
theorem pair_079 : verifyBlockPair A_079 B_067 126 1125899906842624 16 = some 62181117668318646885 := by decide +kernel
theorem pair_080 : verifyBlockPair A_080 B_066 126 1125899906842624 16 = some 52268788874703231287 := by decide +kernel
theorem pair_081 : verifyBlockPair A_081 B_065 126 1125899906842624 16 = some 57859718857862340714 := by decide +kernel
theorem pair_082 : verifyBlockPair A_082 B_064 126 1125899906842624 16 = some 60911849229415775512 := by decide +kernel
theorem pair_083 : verifyBlockPair A_083 B_063 126 1125899906842624 16 = some 73786976294836846768 := by decide +kernel

end Erdos36UpperBound.DirectCert

end
