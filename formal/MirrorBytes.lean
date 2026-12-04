import Binary64
import Mirror

namespace SpectralMenus.MirrorBytes
open Binary64 Mirror
set_option maxRecDepth 12000
set_option exponentiation.threshold 2048

theorem saved_rank : littleEndian [1, 0, 0, 0, 0, 0, 0, 0]=1 := by decide

theorem bytes_A0 : decode (littleEndian [0, 0, 0, 0, 0, 0, 240, 63])=some (A.a:ℝ) := by
  have read : littleEndian [0, 0, 0, 0, 0, 0, 240, 63]=4607182418800017408 := by decide
  have check : ticks (littleEndian [0, 0, 0, 0, 0, 0, 240, 63])*1=(1:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 0, 0, 0, 240, 63]) (a:=1) (b:=1)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_A1 : decode (littleEndian [51, 51, 51, 51, 51, 51, 227, 63])=some (A.off:ℝ) := by
  have read : littleEndian [51, 51, 51, 51, 51, 51, 227, 63]=4603579539098121011 := by decide
  have check : ticks (littleEndian [51, 51, 51, 51, 51, 51, 227, 63])*9007199254740992=(5404319552844595:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[51, 51, 51, 51, 51, 51, 227, 63]) (a:=5404319552844595) (b:=9007199254740992)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_A2 : decode (littleEndian [51, 51, 51, 51, 51, 51, 227, 63])=some (A.off:ℝ) := by
  have read : littleEndian [51, 51, 51, 51, 51, 51, 227, 63]=4603579539098121011 := by decide
  have check : ticks (littleEndian [51, 51, 51, 51, 51, 51, 227, 63])*9007199254740992=(5404319552844595:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[51, 51, 51, 51, 51, 51, 227, 63]) (a:=5404319552844595) (b:=9007199254740992)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_A3 : decode (littleEndian [0, 0, 0, 0, 0, 0, 0, 64])=some (A.c:ℝ) := by
  have read : littleEndian [0, 0, 0, 0, 0, 0, 0, 64]=4611686018427387904 := by decide
  have check : ticks (littleEndian [0, 0, 0, 0, 0, 0, 0, 64])*1=(2:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 0, 0, 0, 0, 64]) (a:=2) (b:=1)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_C0 : decode (littleEndian [154, 153, 153, 153, 153, 153, 201, 63])=some (C0.a:ℝ) := by
  have read : littleEndian [154, 153, 153, 153, 153, 153, 201, 63]=4596373779694328218 := by decide
  have check : ticks (littleEndian [154, 153, 153, 153, 153, 153, 201, 63])*18014398509481984=(3602879701896397:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[154, 153, 153, 153, 153, 153, 201, 63]) (a:=3602879701896397) (b:=18014398509481984)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_C1 : decode (littleEndian [0, 0, 0, 0, 0, 0, 0, 0])=some (C0.off:ℝ) := by
  have read : littleEndian [0, 0, 0, 0, 0, 0, 0, 0]=0 := by decide
  have check : ticks (littleEndian [0, 0, 0, 0, 0, 0, 0, 0])*1=(0:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 0, 0, 0, 0, 0]) (a:=0) (b:=1)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_C2 : decode (littleEndian [0, 0, 0, 0, 0, 0, 0, 0])=some (C0.off:ℝ) := by
  have read : littleEndian [0, 0, 0, 0, 0, 0, 0, 0]=0 := by decide
  have check : ticks (littleEndian [0, 0, 0, 0, 0, 0, 0, 0])*1=(0:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 0, 0, 0, 0, 0]) (a:=0) (b:=1)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_C3 : decode (littleEndian [0, 0, 0, 0, 0, 0, 8, 64])=some (C0.c:ℝ) := by
  have read : littleEndian [0, 0, 0, 0, 0, 0, 8, 64]=4613937818241073152 := by decide
  have check : ticks (littleEndian [0, 0, 0, 0, 0, 0, 8, 64])*1=(3:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 0, 0, 0, 8, 64]) (a:=3) (b:=1)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_C4 : decode (littleEndian [0, 0, 0, 0, 0, 0, 8, 64])=some (C1.a:ℝ) := by
  have read : littleEndian [0, 0, 0, 0, 0, 0, 8, 64]=4613937818241073152 := by decide
  have check : ticks (littleEndian [0, 0, 0, 0, 0, 0, 8, 64])*1=(3:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 0, 0, 0, 8, 64]) (a:=3) (b:=1)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_C5 : decode (littleEndian [0, 0, 0, 0, 0, 0, 0, 0])=some (C1.off:ℝ) := by
  have read : littleEndian [0, 0, 0, 0, 0, 0, 0, 0]=0 := by decide
  have check : ticks (littleEndian [0, 0, 0, 0, 0, 0, 0, 0])*1=(0:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 0, 0, 0, 0, 0]) (a:=0) (b:=1)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_C6 : decode (littleEndian [0, 0, 0, 0, 0, 0, 0, 0])=some (C1.off:ℝ) := by
  have read : littleEndian [0, 0, 0, 0, 0, 0, 0, 0]=0 := by decide
  have check : ticks (littleEndian [0, 0, 0, 0, 0, 0, 0, 0])*1=(0:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 0, 0, 0, 0, 0]) (a:=0) (b:=1)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_C7 : decode (littleEndian [154, 153, 153, 153, 153, 153, 201, 63])=some (C1.c:ℝ) := by
  have read : littleEndian [154, 153, 153, 153, 153, 153, 201, 63]=4596373779694328218 := by decide
  have check : ticks (littleEndian [154, 153, 153, 153, 153, 153, 201, 63])*18014398509481984=(3602879701896397:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[154, 153, 153, 153, 153, 153, 201, 63]) (a:=3602879701896397) (b:=18014398509481984)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_d0 : decode (littleEndian [0, 0, 0, 0, 0, 0, 0, 0])=some (d0:ℝ) := by
  have read : littleEndian [0, 0, 0, 0, 0, 0, 0, 0]=0 := by decide
  have check : ticks (littleEndian [0, 0, 0, 0, 0, 0, 0, 0])*1=(0:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 0, 0, 0, 0, 0]) (a:=0) (b:=1)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_d1 : decode (littleEndian [0, 0, 0, 0, 0, 0, 240, 63])=some (d1:ℝ) := by
  have read : littleEndian [0, 0, 0, 0, 0, 0, 240, 63]=4607182418800017408 := by decide
  have check : ticks (littleEndian [0, 0, 0, 0, 0, 0, 240, 63])*1=(1:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 0, 0, 0, 240, 63]) (a:=1) (b:=1)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_bases0 : decode (littleEndian [253, 4, 33, 33, 27, 88, 209, 63])=some (u0.x:ℝ) := by
  have read : littleEndian [253, 4, 33, 33, 27, 88, 209, 63]=4598553568065160445 := by decide
  have check : ticks (littleEndian [253, 4, 33, 33, 27, 88, 209, 63])*18014398509481984=(4881948147254525:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[253, 4, 33, 33, 27, 88, 209, 63]) (a:=4881948147254525) (b:=18014398509481984)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_bases1 : decode (littleEndian [35, 218, 222, 176, 113, 205, 238, 63])=some (u0.y:ℝ) := by
  have read : littleEndian [35, 218, 222, 176, 113, 205, 238, 63]=4606845357028989475 := by decide
  have check : ticks (littleEndian [35, 218, 222, 176, 113, 205, 238, 63])*9007199254740992=(8670137483713059:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[35, 218, 222, 176, 113, 205, 238, 63]) (a:=8670137483713059) (b:=9007199254740992)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_bases2 : decode (littleEndian [97, 214, 172, 142, 163, 56, 239, 191])=some (u1.x:ℝ) := by
  have read : littleEndian [97, 214, 172, 142, 163, 56, 239, 191]=13830335255802599009 := by decide
  have check : ticks (littleEndian [97, 214, 172, 142, 163, 56, 239, 191])*9007199254740992=(-8787999402546785:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[97, 214, 172, 142, 163, 56, 239, 191]) (a:=-8787999402546785) (b:=9007199254740992)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_bases3 : decode (littleEndian [65, 239, 83, 237, 20, 17, 204, 191])=some (u1.y:ℝ) := by
  have read : littleEndian [65, 239, 83, 237, 20, 17, 204, 191]=13820440138071928641 := by decide
  have check : ticks (littleEndian [65, 239, 83, 237, 20, 17, 204, 191])*36028797018963968=(-7900080926617409:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[65, 239, 83, 237, 20, 17, 204, 191]) (a:=-7900080926617409) (b:=36028797018963968)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_segments0 : decode (littleEndian [0, 0, 0, 0, 0, 0, 0, 0])=some (0:ℝ) := by
  have read : littleEndian [0, 0, 0, 0, 0, 0, 0, 0]=0 := by decide
  have check : ticks (littleEndian [0, 0, 0, 0, 0, 0, 0, 0])*1=(0:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 0, 0, 0, 0, 0]) (a:=0) (b:=1)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_segments1 : decode (littleEndian [0, 0, 0, 144, 42, 238, 235, 63])=some (splitPrice:ℝ) := by
  have read : littleEndian [0, 0, 0, 144, 42, 238, 235, 63]=4606036910488420352 := by decide
  have check : ticks (littleEndian [0, 0, 0, 144, 42, 238, 235, 63])*33554432=(29287081:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 144, 42, 238, 235, 63]) (a:=29287081) (b:=33554432)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_segments2 : decode (littleEndian [0, 0, 0, 144, 42, 238, 235, 63])=some (splitPrice:ℝ) := by
  have read : littleEndian [0, 0, 0, 144, 42, 238, 235, 63]=4606036910488420352 := by decide
  have check : ticks (littleEndian [0, 0, 0, 144, 42, 238, 235, 63])*33554432=(29287081:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 144, 42, 238, 235, 63]) (a:=29287081) (b:=33554432)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_segments3 : decode (littleEndian [0, 0, 0, 0, 0, 0, 0, 64])=some (2:ℝ) := by
  have read : littleEndian [0, 0, 0, 0, 0, 0, 0, 64]=4611686018427387904 := by decide
  have check : ticks (littleEndian [0, 0, 0, 0, 0, 0, 0, 64])*1=(2:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 0, 0, 0, 0, 64]) (a:=2) (b:=1)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

theorem bytes_upper0 : decode (littleEndian [0, 0, 0, 0, 0, 0, 0, 64])=some (2:ℝ) := by
  have read : littleEndian [0, 0, 0, 0, 0, 0, 0, 64]=4611686018427387904 := by decide
  have check : ticks (littleEndian [0, 0, 0, 0, 0, 0, 0, 64])*1=(2:Int)*2^1074 := by
    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]
  convert byte_value (bs:=[0, 0, 0, 0, 0, 0, 0, 64]) (a:=2) (b:=1)
    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]

end SpectralMenus.MirrorBytes
