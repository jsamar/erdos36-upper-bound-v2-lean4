module

public import Erdos36UpperBound.DirectConv
public import Erdos36UpperBound.DirectCert.PairShard04
public import Erdos36UpperBound.DirectData.A08
public import Erdos36UpperBound.DirectData.B12

@[expose] public section

namespace Erdos36UpperBound.DirectCert
open Erdos36UpperBound Erdos36UpperBound.DirectData
set_option maxHeartbeats 0

theorem pair_056 : verifyBlockPair A_056 B_090 126 1125899906842624 16 = some 64448570554525820939 := by decide +kernel
theorem pair_057 : verifyBlockPair A_057 B_089 126 1125899906842624 16 = some 66212029801551858873 := by decide +kernel
theorem pair_058 : verifyBlockPair A_058 B_088 126 1125899906842624 16 = some 47435108393417388776 := by decide +kernel
theorem pair_059 : verifyBlockPair A_059 B_087 126 1125899906842624 16 = some 37587214778732671407 := by decide +kernel
theorem pair_060 : verifyBlockPair A_060 B_086 126 1125899906842624 16 = some 41500556238428618214 := by decide +kernel
theorem pair_061 : verifyBlockPair A_061 B_085 126 1125899906842624 16 = some 63670678276731849506 := by decide +kernel
theorem pair_062 : verifyBlockPair A_062 B_084 126 1125899906842624 16 = some 72857034280319513892 := by decide +kernel

end Erdos36UpperBound.DirectCert

end
