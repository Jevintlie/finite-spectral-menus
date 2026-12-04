import TimeRatio

namespace SpectralMenus.SparseStats
open Timing
set_option maxRecDepth 16000

def timeScale : Nat := 34359738368
-- One hundredth is ten thousandths. Rescale the divisor before rounding.
def hundredths (x : SampleRatio) (t : Nat) := rounds (x.1,10*x.2) t
def tenths (x : SampleRatio) (t : Nat) := rounds (x.1,100*x.2) t

def n128r2s6400dense_partial := middle 55604337114 54866970256 54882779172
theorem n128r2s6400dense_partial_seconds : hundredths (n128r2s6400dense_partial,timeScale) 160=true := by decide
def n128r2s6400sparse := middle 225631887520 228796120493 227675384856
theorem n128r2s6400sparse_seconds : hundredths (n128r2s6400sparse,timeScale) 663=true := by decide
def n128r2s6400 : SampleRatio := (n128r2s6400dense_partial,n128r2s6400sparse)
theorem n128r2s6400_ratio : hundredths n128r2s6400 24=true := by decide

def n128r2s6401dense_partial := middle 42602601807 42441224424 42389605789
theorem n128r2s6401dense_partial_seconds : hundredths (n128r2s6401dense_partial,timeScale) 124=true := by decide
def n128r2s6401sparse := middle 172976437156 171808831398 172223903910
theorem n128r2s6401sparse_seconds : hundredths (n128r2s6401sparse,timeScale) 501=true := by decide
def n128r2s6401 : SampleRatio := (n128r2s6401dense_partial,n128r2s6401sparse)
theorem n128r2s6401_ratio : hundredths n128r2s6401 25=true := by decide

def n128r8s6400dense_partial := middle 71537669349 71496341455 71278919903
theorem n128r8s6400dense_partial_seconds : hundredths (n128r8s6400dense_partial,timeScale) 208=true := by decide
def n128r8s6400sparse := middle 263298747270 266283227272 263374321514
theorem n128r8s6400sparse_seconds : hundredths (n128r8s6400sparse,timeScale) 767=true := by decide
def n128r8s6400 : SampleRatio := (n128r8s6400dense_partial,n128r8s6400sparse)
theorem n128r8s6400_ratio : hundredths n128r8s6400 27=true := by decide

def n128r8s6401dense_partial := middle 69079711105 69176598695 68996873211
theorem n128r8s6401dense_partial_seconds : hundredths (n128r8s6401dense_partial,timeScale) 201=true := by decide
def n128r8s6401sparse := middle 245684715304 246030652586 247757490573
theorem n128r8s6401sparse_seconds : hundredths (n128r8s6401sparse,timeScale) 716=true := by decide
def n128r8s6401 : SampleRatio := (n128r8s6401dense_partial,n128r8s6401sparse)
theorem n128r8s6401_ratio : hundredths n128r8s6401 28=true := by decide

def n256r2s6400dense_partial := middle 172017913843 170214140966 170707687684
theorem n256r2s6400dense_partial_seconds : hundredths (n256r2s6400dense_partial,timeScale) 497=true := by decide
def n256r2s6400sparse := middle 335549759147 334072527479 329964508083
theorem n256r2s6400sparse_seconds : hundredths (n256r2s6400sparse,timeScale) 972=true := by decide
def n256r2s6400 : SampleRatio := (n256r2s6400dense_partial,n256r2s6400sparse)
theorem n256r2s6400_ratio : hundredths n256r2s6400 51=true := by decide

def n256r2s6401dense_partial := middle 144352878438 146127002297 145809109434
theorem n256r2s6401dense_partial_seconds : hundredths (n256r2s6401dense_partial,timeScale) 424=true := by decide
def n256r2s6401sparse := middle 240040283026 240633373343 239822662188
theorem n256r2s6401sparse_seconds : hundredths (n256r2s6401sparse,timeScale) 699=true := by decide
def n256r2s6401 : SampleRatio := (n256r2s6401dense_partial,n256r2s6401sparse)
theorem n256r2s6401_ratio : hundredths n256r2s6401 61=true := by decide

def n256r8s6400dense_partial := middle 213846792753 214391824102 211474799139
theorem n256r8s6400dense_partial_seconds : hundredths (n256r8s6400dense_partial,timeScale) 622=true := by decide
def n256r8s6400sparse := middle 368179814542 367949429059 367309018512
theorem n256r8s6400sparse_seconds : hundredths (n256r8s6400sparse,timeScale) 1071=true := by decide
def n256r8s6400 : SampleRatio := (n256r8s6400dense_partial,n256r8s6400sparse)
theorem n256r8s6400_ratio : hundredths n256r8s6400 58=true := by decide

def n256r8s6401dense_partial := middle 209996138106 209868495114 212666786566
theorem n256r8s6401dense_partial_seconds : hundredths (n256r8s6401dense_partial,timeScale) 611=true := by decide
def n256r8s6401sparse := middle 380224692982 383492297228 384055343389
theorem n256r8s6401sparse_seconds : hundredths (n256r8s6401sparse,timeScale) 1116=true := by decide
def n256r8s6401 : SampleRatio := (n256r8s6401dense_partial,n256r8s6401sparse)
theorem n256r8s6401_ratio : hundredths n256r8s6401 55=true := by decide

def n512r2s6400dense_partial := middle 812181267175 807906723308 843740728098
theorem n512r2s6400dense_partial_seconds : hundredths (n512r2s6400dense_partial,timeScale) 2364=true := by decide
def n512r2s6400sparse := middle 425035165676 426954799592 428111083815
theorem n512r2s6400sparse_seconds : hundredths (n512r2s6400sparse,timeScale) 1243=true := by decide
def n512r2s6400 : SampleRatio := (n512r2s6400dense_partial,n512r2s6400sparse)
theorem n512r2s6400_ratio : hundredths n512r2s6400 190=true := by decide

def n512r2s6401dense_partial := middle 758349988769 786092024348 758819143509
theorem n512r2s6401dense_partial_seconds : hundredths (n512r2s6401dense_partial,timeScale) 2208=true := by decide
def n512r2s6401sparse := middle 403753334718 404412278909 399583612105
theorem n512r2s6401sparse_seconds : hundredths (n512r2s6401sparse,timeScale) 1175=true := by decide
def n512r2s6401 : SampleRatio := (n512r2s6401dense_partial,n512r2s6401sparse)
theorem n512r2s6401_ratio : hundredths n512r2s6401 188=true := by decide

def n512r8s6400dense_partial := middle 894192547565 872312176837 897940143613
theorem n512r8s6400dense_partial_seconds : hundredths (n512r8s6400dense_partial,timeScale) 2602=true := by decide
def n512r8s6400sparse := middle 489737861866 489346975175 490051549098
theorem n512r8s6400sparse_seconds : hundredths (n512r8s6400sparse,timeScale) 1425=true := by decide
def n512r8s6400 : SampleRatio := (n512r8s6400dense_partial,n512r8s6400sparse)
theorem n512r8s6400_ratio : hundredths n512r8s6400 183=true := by decide

def n512r8s6401dense_partial := middle 1377007114565 1419520917064 1377501475608
theorem n512r8s6401dense_partial_seconds : hundredths (n512r8s6401dense_partial,timeScale) 4009=true := by decide
def n512r8s6401sparse := middle 985272747607 989808346459 990796247348
theorem n512r8s6401sparse_seconds : hundredths (n512r8s6401sparse,timeScale) 2881=true := by decide
def n512r8s6401 : SampleRatio := (n512r8s6401dense_partial,n512r8s6401sparse)
theorem n512r8s6401_ratio : hundredths n512r8s6401 139=true := by decide

def cells128 := [n128r2s6400, n128r2s6401, n128r8s6400, n128r8s6401]
theorem median128 : rounds (median cells128) 259=true := by decide
def cells256 := [n256r2s6400, n256r2s6401, n256r8s6400, n256r8s6401]
theorem median256 : rounds (median cells256) 564=true := by decide
def cells512 := [n512r2s6400, n512r2s6401, n512r8s6400, n512r8s6401]
theorem median512 : rounds (median cells512) 1853=true := by decide
theorem median_all : rounds (median (cells128++cells256++cells512)) 564=true := by decide

def path1024sparse : Nat := 587106340706
theorem path1024sparse_seconds : hundredths (path1024sparse,timeScale) 1709=true := by decide
theorem path1024sparse_MiB : tenths (122820+33538000+29851648,2^20) 606=true := by decide
def path1024tridiagonal : Nat := 172761204319
theorem path1024tridiagonal_seconds : hundredths (path1024tridiagonal,timeScale) 503=true := by decide
theorem path1024tridiagonal_MiB : tenths (122820+33538000+23445504,2^20) 545=true := by decide
def path4096sparse : Nat := 2210786171108
theorem path4096sparse_seconds : hundredths (path4096sparse,timeScale) 6434=true := by decide
theorem path4096sparse_MiB : tenths (491460+33431520+113672192,2^20) 1408=true := by decide
def path4096tridiagonal : Nat := 823928906390
theorem path4096tridiagonal_seconds : hundredths (path4096tridiagonal,timeScale) 2398=true := by decide
theorem path4096tridiagonal_MiB : tenths (491460+33431520+113672192,2^20) 1408=true := by decide
def grid1024dense_partial : Nat := 4620989673504
theorem grid1024dense_partial_seconds : hundredths (grid1024dense_partial,timeScale) 13449=true := by decide
theorem grid1024dense_partial_MiB : tenths (25165824+33538000+28999680,2^20) 836=true := by decide
def grid1024sparse : Nat := 609213234881
theorem grid1024sparse_seconds : hundredths (grid1024sparse,timeScale) 1773=true := by decide
theorem grid1024sparse_MiB : tenths (192012+33538000+28999680,2^20) 598=true := by decide
def grid4096sparse : Nat := 6521335350760
theorem grid4096sparse_seconds : hundredths (grid4096sparse,timeScale) 18980=true := by decide
theorem grid4096sparse_MiB : tenths (777228+33431520+339378176,2^20) 3563=true := by decide
theorem grid1024_ratio : hundredths (grid1024dense_partial,grid1024sparse) 759=true := by decide
def sparseFallbacks : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
theorem zero_fallbacks : sparseFallbacks.length=40 ∧ sparseFallbacks.sum=0 := by decide

def lossPairs : List (Nat × Nat) := [(193469440522684,193469440522679), (193469447965774,193469447965766), (100190282690710,100190282690708), (100190282690706,100190282690704), (514123097476760,514123097476764), (514123097476592,514123097476588), (473199131040808,473199131040800), (473199131040800,473199131040792), (81341779427166,81341779427163), (81341784974191,81341784974184), (161847445553348,161847445553351), (161847438648444,161847438648444), (365983002827988,365983002827972), (365983002827984,365983002827956), (529209282304040,529209282304048), (529209282304048,529209282304044), (102119392128161,102119392128162), (102119392128171,102119392128167), (152541982731674,152541982731673), (152541982731668,152541982731675), (441506350746128,441506350746144), (441506350746136,441506350746144), (582894925963896,582894925963892), (582894925964356,582894925964348), (72041269262657,72041269262655), (72041269262658,72041269262658), (96062320234598,96062320234597), (96062320234598,96062320234599), (128877195523397,128877195523392), (128877195523403,128877195523394), (126806002095727,126806002095753)]
def maxDifference := (lossPairs.map (fun (x,y) => max x y - min x y)).foldl max 0
theorem max_loss_difference : tenths (maxDifference*10^14,1125899906842624) 25=true := by decide

end SpectralMenus.SparseStats
