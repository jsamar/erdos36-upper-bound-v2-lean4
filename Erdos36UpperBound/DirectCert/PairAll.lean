module

public import Erdos36UpperBound.DirectData.All
public import Erdos36UpperBound.DirectCert.PairShard00
public import Erdos36UpperBound.DirectCert.PairShard01
public import Erdos36UpperBound.DirectCert.PairShard02
public import Erdos36UpperBound.DirectCert.PairShard03
public import Erdos36UpperBound.DirectCert.PairShard04
public import Erdos36UpperBound.DirectCert.PairShard05
public import Erdos36UpperBound.DirectCert.PairShard06
public import Erdos36UpperBound.DirectCert.PairShard07
public import Erdos36UpperBound.DirectCert.PairShard08
public import Erdos36UpperBound.DirectCert.PairShard09
public import Erdos36UpperBound.DirectCert.PairShard10
public import Erdos36UpperBound.DirectCert.PairShard11
public import Erdos36UpperBound.DirectCert.PairShard12
public import Erdos36UpperBound.DirectCert.PairShard13
public import Erdos36UpperBound.DirectCert.PairShard14
public import Erdos36UpperBound.DirectCert.PairShard15
public import Erdos36UpperBound.DirectCert.PairShard16
public import Erdos36UpperBound.DirectCert.PairShard17
public import Erdos36UpperBound.DirectCert.PairShard18
public import Erdos36UpperBound.DirectCert.PairShard19
public import Erdos36UpperBound.DirectCert.PairShard20

@[expose] public section

namespace Erdos36UpperBound.DirectCert
open Erdos36UpperBound Erdos36UpperBound.Direct Erdos36UpperBound.DirectData
set_option maxRecDepth 4096

theorem As_list_len : As_list.length = R_blocks := rfl
theorem Bs_list_len : Bs_list.length = R_blocks := rfl
theorem Ss_list_len : Ss_list.length = R_blocks := rfl

private def PAll : List Nat → List Nat → List Nat → Prop
  | [], [], [] => True
  | a :: as, b :: bs, s :: ss =>
      verifyBlockPair a b b_bits D_scale d_depth = some s ∧ PAll as bs ss
  | _, _, _ => False

private theorem PAll_getElem :
    ∀ (as bs ss : List Nat), PAll as bs ss →
      ∀ (r : Nat) (ha : r < as.length) (hb : r < bs.length) (hs : r < ss.length),
        verifyBlockPair (as[r]'ha) (bs[r]'hb) b_bits D_scale d_depth = some (ss[r]'hs)
  | [], _, _, _, _, ha, _, _ => absurd ha (Nat.not_lt_zero _)
  | _ :: _, [], _, h, _, _, _, _ => False.elim h
  | _ :: _, _ :: _, [], h, _, _, _, _ => False.elim h
  | _ :: _as, _ :: _bs, _ :: _ss, ⟨h0, _ht⟩, 0, _, _, _ => h0
  | _ :: as, _ :: bs, _ :: ss, ⟨_, ht⟩, r + 1, ha, hb, hs =>
      PAll_getElem as bs ss ht r (Nat.lt_of_succ_lt_succ ha) (Nat.lt_of_succ_lt_succ hb) (Nat.lt_of_succ_lt_succ hs)

private theorem all_pairs_pall : PAll As_list Bs_list.reverse Ss_list := by
  unfold As_list Bs_list Ss_list
  dsimp only [List.reverse, List.reverseAux]
  exact ⟨pair_000, ⟨pair_001, ⟨pair_002, ⟨pair_003, ⟨pair_004, ⟨pair_005, ⟨pair_006, ⟨pair_007, ⟨pair_008, ⟨pair_009, ⟨pair_010, ⟨pair_011, ⟨pair_012, ⟨pair_013, ⟨pair_014, ⟨pair_015, ⟨pair_016, ⟨pair_017, ⟨pair_018, ⟨pair_019, ⟨pair_020, ⟨pair_021, ⟨pair_022, ⟨pair_023, ⟨pair_024, ⟨pair_025, ⟨pair_026, ⟨pair_027, ⟨pair_028, ⟨pair_029, ⟨pair_030, ⟨pair_031, ⟨pair_032, ⟨pair_033, ⟨pair_034, ⟨pair_035, ⟨pair_036, ⟨pair_037, ⟨pair_038, ⟨pair_039, ⟨pair_040, ⟨pair_041, ⟨pair_042, ⟨pair_043, ⟨pair_044, ⟨pair_045, ⟨pair_046, ⟨pair_047, ⟨pair_048, ⟨pair_049, ⟨pair_050, ⟨pair_051, ⟨pair_052, ⟨pair_053, ⟨pair_054, ⟨pair_055, ⟨pair_056, ⟨pair_057, ⟨pair_058, ⟨pair_059, ⟨pair_060, ⟨pair_061, ⟨pair_062, ⟨pair_063, ⟨pair_064, ⟨pair_065, ⟨pair_066, ⟨pair_067, ⟨pair_068, ⟨pair_069, ⟨pair_070, ⟨pair_071, ⟨pair_072, ⟨pair_073, ⟨pair_074, ⟨pair_075, ⟨pair_076, ⟨pair_077, ⟨pair_078, ⟨pair_079, ⟨pair_080, ⟨pair_081, ⟨pair_082, ⟨pair_083, ⟨pair_084, ⟨pair_085, ⟨pair_086, ⟨pair_087, ⟨pair_088, ⟨pair_089, ⟨pair_090, ⟨pair_091, ⟨pair_092, ⟨pair_093, ⟨pair_094, ⟨pair_095, ⟨pair_096, ⟨pair_097, ⟨pair_098, ⟨pair_099, ⟨pair_100, ⟨pair_101, ⟨pair_102, ⟨pair_103, ⟨pair_104, ⟨pair_105, ⟨pair_106, ⟨pair_107, ⟨pair_108, ⟨pair_109, ⟨pair_110, ⟨pair_111, ⟨pair_112, ⟨pair_113, ⟨pair_114, ⟨pair_115, ⟨pair_116, ⟨pair_117, ⟨pair_118, ⟨pair_119, ⟨pair_120, ⟨pair_121, ⟨pair_122, ⟨pair_123, ⟨pair_124, ⟨pair_125, ⟨pair_126, ⟨pair_127, ⟨pair_128, ⟨pair_129, ⟨pair_130, ⟨pair_131, ⟨pair_132, ⟨pair_133, ⟨pair_134, ⟨pair_135, ⟨pair_136, ⟨pair_137, ⟨pair_138, ⟨pair_139, ⟨pair_140, ⟨pair_141, ⟨pair_142, ⟨pair_143, ⟨pair_144, ⟨pair_145, ⟨pair_146, trivial⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

theorem all_pairs_ok : ∀ (r : Nat) (hr : r < R_blocks),
    verifyBlockPair (As_list[r]'(by rw [As_list_len]; exact hr))
                    (Bs_list[R_blocks - 1 - r]'(by rw [Bs_list_len]; omega))
                    b_bits D_scale d_depth = some (Ss_list[r]'(by rw [Ss_list_len]; exact hr)) := by
  intro r hr
  have h := PAll_getElem As_list Bs_list.reverse Ss_list all_pairs_pall r
    (by rw [As_list_len]; exact hr)
    (by rw [List.length_reverse, Bs_list_len]; exact hr)
    (by rw [Ss_list_len]; exact hr)
  have hrev : Bs_list.reverse[r]'(by rw [List.length_reverse, Bs_list_len]; exact hr) =
              Bs_list[R_blocks - 1 - r]'(by rw [Bs_list_len]; omega) := by
    simp only [List.getElem_reverse, Bs_list_len]
  rw [hrev] at h
  exact h

end Erdos36UpperBound.DirectCert

end
