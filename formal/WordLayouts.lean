import WordCertificate

namespace SpectralMenus.WordLayouts
open WordCertificate Binary64
set_option maxRecDepth 16000
set_option maxHeartbeats 0
-- certificates_v2: mirror_K2_reused.npz (SHA-256 6d699c40099c64852af71ff514cc5b737b2a3cdf59878a17b267866fb55fe1aa)
def q0 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [10,209,119,2,129,53,165,63]),(littleEndian [65,95,208,141,208,54,165,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,144,42,238,235,63])],![(littleEndian [0,0,0,144,42,238,235,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,125,139,236,235,63]),(littleEndian [135,124,21,238,179,240,255,63])]⟩
theorem checked0 : valid q0=true := by decide
-- certificates_v2: mirror_K4_reused.npz (SHA-256 7fa6f198d4757d2bcded26ac5dfb5cfe1bfb451b7f83056d1764fde6ca8421a1)
def q1 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [39,12,116,92,10,20,133,63]),(littleEndian [1,69,214,137,72,25,133,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,192,140,83,211,63]),(littleEndian [236,79,55,92,147,39,236,63]),(littleEndian [78,137,81,19,80,25,243,63])],![(littleEndian [0,0,0,192,140,83,211,63]),(littleEndian [236,79,55,92,147,39,236,63]),(littleEndian [78,137,81,19,80,25,243,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,222,115,80,211,63]),(littleEndian [241,125,223,132,230,32,236,63]),(littleEndian [228,93,0,11,216,216,242,63]),(littleEndian [69,160,62,122,152,99,255,63])]⟩
theorem checked1 : valid q1=true := by decide
-- certificates_v2: n16_r4_s3_seed5100_K2_reused.npz (SHA-256 da2983b0803116e94837b5c8a9904b660089f23debf206835a0b446ef0a904bd)
def q2 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [115,116,84,193,247,181,202,63]),(littleEndian [1,152,42,164,75,182,202,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,208,134,23,234,63])],![(littleEndian [0,0,0,208,134,23,234,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,151,90,23,234,63]),(littleEndian [75,49,80,61,184,255,255,63])]⟩
theorem checked2 : valid q2=true := by decide
-- certificates_v2: n16_r4_s3_seed5100_K4_reused.npz (SHA-256 4a0af5b751f8ed04d0baefa93217a86660f7cd09ec5c246df42fc64100e3f059)
def q3 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [202,96,183,48,144,138,170,63]),(littleEndian [1,239,15,188,223,139,170,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,240,187,93,216,63]),(littleEndian [96,160,80,101,27,249,233,63]),(littleEndian [134,78,242,244,214,25,245,63])],![(littleEndian [0,0,0,240,187,93,216,63]),(littleEndian [96,160,80,101,27,249,233,63]),(littleEndian [134,78,242,244,214,25,245,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,18,28,93,216,63]),(littleEndian [129,174,85,58,102,248,233,63]),(littleEndian [127,246,76,209,45,25,245,63]),(littleEndian [28,87,191,138,211,254,255,63])]⟩
theorem checked3 : valid q3=true := by decide
-- certificates_v2: n16_r4_s3_seed5101_K2_reused.npz (SHA-256 2935ef852d0fbbdfe66965edb66e4ea9d6a96496c447da415407d79810002080)
def q4 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [179,40,169,129,163,64,197,63]),(littleEndian [65,76,127,100,247,64,197,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,48,153,62,240,63])],![(littleEndian [0,0,0,48,153,62,240,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [11,122,47,222,118,62,240,63]),(littleEndian [153,189,230,252,199,255,255,63])]⟩
theorem checked4 : valid q4=true := by decide
-- certificates_v2: n16_r4_s3_seed5101_K4_reused.npz (SHA-256 f1ed2ca5399580494577a301e5006062f572dfb21f089faf9f83afd3d84f0d6f)
def q5 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [74,86,120,95,59,147,164,63]),(littleEndian [129,228,208,234,138,148,164,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,64,14,85,221,63]),(littleEndian [80,216,248,73,211,141,239,63]),(littleEndian [183,56,134,171,195,255,247,63])],![(littleEndian [0,0,0,64,14,85,221,63]),(littleEndian [80,216,248,73,211,141,239,63]),(littleEndian [183,56,134,171,195,255,247,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,8,10,84,221,63]),(littleEndian [185,191,162,124,196,140,239,63]),(littleEndian [159,183,22,196,215,254,247,63]),(littleEndian [35,2,92,19,146,251,255,63])]⟩
theorem checked5 : valid q5=true := by decide
-- certificates_v2: n32_r8_s6_seed5100_K2_reused.npz (SHA-256 a92f3d16ebf697ed649699c3fadd455d6a7404a574fdab402a169f7b0a9e4fa3)
def q6 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [58,179,221,218,71,71,209,63]),(littleEndian [1,197,72,204,113,71,209,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,248,83,148,230,63])],![(littleEndian [0,0,0,248,83,148,230,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,59,50,148,230,63]),(littleEndian [213,158,160,173,208,255,255,63])]⟩
theorem checked6 : valid q6=true := by decide
-- certificates_v2: n32_r8_s6_seed5100_K4_reused.npz (SHA-256 15608ce273393545061f1d28554ec1b8a3916f0a54548e5c75ba230dcb5e6bed)
def q7 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [230,170,49,179,119,16,178,63]),(littleEndian [1,242,221,120,31,17,178,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,64,116,93,212,63]),(littleEndian [160,213,110,45,20,123,231,63]),(littleEndian [146,133,10,247,31,109,245,63])],![(littleEndian [0,0,0,64,116,93,212,63]),(littleEndian [160,213,110,45,20,123,231,63]),(littleEndian [146,133,10,247,31,109,245,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,210,15,93,212,63]),(littleEndian [243,121,99,22,135,122,231,63]),(littleEndian [237,169,130,89,131,108,245,63]),(littleEndian [243,129,253,11,22,255,255,63])]⟩
theorem checked7 : valid q7=true := by decide
-- certificates_v2: n32_r8_s6_seed5101_K2_reused.npz (SHA-256 9ca975bcff59c03b4d5f991310bf32aa2fb759485e01f715a11fe95526ffb983)
def q8 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [58,245,210,154,127,70,209,63]),(littleEndian [1,7,62,140,169,70,209,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,184,228,198,230,63])],![(littleEndian [0,0,0,184,228,198,230,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,18,196,198,230,63]),(littleEndian [211,192,80,44,196,255,255,63])]⟩
theorem checked8 : valid q8=true := by decide
-- certificates_v2: n32_r8_s6_seed5101_K4_reused.npz (SHA-256 be690af40733668b315064103f47cd79a53470b1fcfe57226d9b47fcbd57e671)
def q9 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [230,193,240,115,91,112,177,63]),(littleEndian [1,9,157,57,3,113,177,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,0,81,16,212,63]),(littleEndian [192,209,36,228,129,218,230,63]),(littleEndian [70,234,59,91,120,171,243,63])],![(littleEndian [0,0,0,0,81,16,212,63]),(littleEndian [192,209,36,228,129,218,230,63]),(littleEndian [70,234,59,91,120,171,243,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,190,232,15,212,63]),(littleEndian [13,5,228,145,0,218,230,63]),(littleEndian [137,168,136,172,232,170,243,63]),(littleEndian [121,241,164,213,4,255,255,63])]⟩
theorem checked9 : valid q9=true := by decide
-- certificates_v2: n64_r16_s3_seed5100_K2_reused.npz (SHA-256 cb233dee6d5dfabe8d4bee8b78fa856b8439248dba39078a2bb5da53c5fd8d27)
def q10 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [158,224,79,251,156,176,228,63]),(littleEndian [129,105,5,244,177,176,228,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,120,155,26,230,63])],![(littleEndian [0,0,0,120,155,26,230,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,190,144,26,230,63]),(littleEndian [103,21,50,115,233,255,255,63])]⟩
theorem checked10 : valid q10=true := by decide
-- certificates_v2: n64_r16_s3_seed5100_K4_reused.npz (SHA-256 cc1b236b0ad5afa242c5756fd27a9863804449aa08fb657a8615c10954a67930)
def q11 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [115,120,199,198,43,214,196,63]),(littleEndian [1,156,157,169,127,214,196,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,16,35,226,212,63]),(littleEndian [16,132,124,25,191,45,230,63]),(littleEndian [119,175,194,143,30,216,243,63])],![(littleEndian [0,0,0,16,35,226,212,63]),(littleEndian [16,132,124,25,191,45,230,63]),(littleEndian [119,175,194,143,30,216,243,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,132,250,225,212,63]),(littleEndian [179,174,43,79,142,45,230,63]),(littleEndian [43,196,44,88,230,215,243,63]),(littleEndian [177,237,116,135,167,255,255,63])]⟩
theorem checked11 : valid q11=true := by decide
-- certificates_v2: n64_r16_s3_seed5101_K2_reused.npz (SHA-256 1a5b89444979e0cfc82f5439753761e947f416797659187c215ec852595f7572)
def q12 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [222,100,188,149,6,7,228,63]),(littleEndian [193,237,113,142,27,7,228,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,208,173,29,229,63])],![(littleEndian [0,0,0,208,173,29,229,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,25,161,29,229,63]),(littleEndian [26,237,184,233,228,255,255,63])]⟩
theorem checked12 : valid q12=true := by decide
-- certificates_v2: n64_r16_s3_seed5101_K4_reused.npz (SHA-256 f62dd02b2bd4bfb0ff2366ba0671b935036031c868bde4cc55a601c5b6ce1ca8)
def q13 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [115,63,212,75,42,218,195,63]),(littleEndian [1,99,170,46,126,218,195,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,96,226,106,210,63]),(littleEndian [22,161,24,206,164,87,229,63]),(littleEndian [228,161,4,179,212,104,243,63])],![(littleEndian [0,0,0,96,226,106,210,63]),(littleEndian [22,161,24,206,164,87,229,63]),(littleEndian [228,161,4,179,212,104,243,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,69,188,106,210,63]),(littleEndian [241,75,193,39,109,87,229,63]),(littleEndian [147,9,135,125,151,104,243,63]),(littleEndian [65,126,102,120,154,255,255,63])]⟩
theorem checked13 : valid q13=true := by decide
-- certificates_v2: n64_r4_s3_seed5100_K2_reused.npz (SHA-256 55af63e5675a1dc38d81dcdc69aaf1f9487d1c42a88ff939bbdc8c0f8dac5604)
def q14 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [179,73,248,183,210,248,194,63]),(littleEndian [65,109,206,154,38,249,194,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,144,13,247,231,63])],![(littleEndian [0,0,0,144,13,247,231,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,112,203,246,231,63]),(littleEndian [107,187,210,224,146,255,255,63])]⟩
theorem checked14 : valid q14=true := by decide
-- certificates_v2: n64_r4_s3_seed5100_K4_reused.npz (SHA-256 0a179b1560abf77f0ee3d5993887e66b694e126bee5e28edd861f6183d472ff8)
def q15 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [202,198,255,234,117,24,163,63]),(littleEndian [1,85,88,118,197,25,163,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,96,40,183,212,63]),(littleEndian [102,251,34,242,195,230,231,63]),(littleEndian [48,221,45,67,150,174,244,63])],![(littleEndian [0,0,0,96,40,183,212,63]),(littleEndian [102,251,34,242,195,230,231,63]),(littleEndian [48,221,45,67,150,174,244,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,107,88,182,212,63]),(littleEndian [21,221,6,141,185,229,231,63]),(littleEndian [79,146,38,250,147,173,244,63]),(littleEndian [89,109,45,11,141,254,255,63])]⟩
theorem checked15 : valid q15=true := by decide
-- certificates_v2: n64_r4_s3_seed5101_K2_reused.npz (SHA-256 5e9da6e2ca112fc2b86e5c4f9213a17f9a96038448512113282c79774a70b282)
def q16 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [179,246,237,169,161,37,196,63]),(littleEndian [65,26,196,140,245,37,196,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,56,219,92,231,63])],![(littleEndian [0,0,0,56,219,92,231,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,207,160,92,231,63]),(littleEndian [123,51,98,216,156,255,255,63])]⟩
theorem checked16 : valid q16=true := by decide
-- certificates_v2: n64_r4_s3_seed5101_K4_reused.npz (SHA-256 0d7b0595ff0f8d282a1864d71628e500c1154ce75cc655b1c160d9add7d8be48)
def q17 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [202,167,159,158,216,42,164,63]),(littleEndian [1,54,248,41,40,44,164,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,64,161,254,212,63]),(littleEndian [168,5,114,189,2,120,231,63]),(littleEndian [242,186,81,121,9,126,244,63])],![(littleEndian [0,0,0,64,161,254,212,63]),(littleEndian [168,5,114,189,2,120,231,63]),(littleEndian [242,186,81,121,9,126,244,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,38,229,253,212,63]),(littleEndian [112,134,104,167,15,119,231,63]),(littleEndian [227,57,50,95,18,125,244,63]),(littleEndian [203,101,50,127,120,254,255,63])]⟩
theorem checked17 : valid q17=true := by decide
-- certificates_v2: n8_r1_s1_seed5100_K2_reused.npz (SHA-256 2e4f5095687537b26bf68fc4509a7f5f8cdf9ddf191efb67d7fa380c36f26504)
def q18 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [230,188,243,75,117,8,190,63]),(littleEndian [1,4,160,17,29,9,190,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,16,37,70,237,63])],![(littleEndian [0,0,0,16,37,70,237,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,254,229,69,237,63]),(littleEndian [195,214,186,247,109,255,255,63])]⟩
theorem checked18 : valid q18=true := by decide
-- certificates_v2: n8_r1_s1_seed5100_K4_reused.npz (SHA-256 7f07c7ca74618a3cd61c8adeee7d73721c69fb22f0ad08487c35efc3a00ef4fe)
def q19 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [148,65,81,91,49,139,157,63]),(littleEndian [1,94,2,114,208,141,157,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,88,127,47,224,63]),(littleEndian [0,95,70,13,146,4,237,63]),(littleEndian [52,223,39,218,227,35,245,63])],![(littleEndian [0,0,0,88,127,47,224,63]),(littleEndian [0,95,70,13,146,4,237,63]),(littleEndian [52,223,39,218,227,35,245,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,46,218,46,224,63]),(littleEndian [5,119,175,128,131,3,237,63]),(littleEndian [231,220,155,196,220,34,245,63]),(littleEndian [205,251,48,28,108,253,255,63])]⟩
theorem checked19 : valid q19=true := by decide
-- certificates_v2: n8_r1_s1_seed5101_K2_reused.npz (SHA-256 04b0363b0778c4466ee21cd104bc67e1b2d20a2bb1e70513482e06a6faf7acff)
def q20 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [102,20,127,241,239,50,179,63]),(littleEndian [129,91,43,183,151,51,179,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,32,161,28,208,63])],![(littleEndian [0,0,0,32,161,28,208,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,100,114,28,208,63]),(littleEndian [193,120,242,197,69,254,255,63])]⟩
theorem checked20 : valid q20=true := by decide
-- certificates_v2: n8_r1_s1_seed5101_K4_reused.npz (SHA-256 67d62a467cc0821ac34fb27d2615b889164f64e9561f52892abcd716b91ad6eb)
def q21 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [39,61,26,87,2,47,141,63]),(littleEndian [1,118,124,132,64,52,141,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,160,251,147,198,63]),(littleEndian [96,215,21,89,165,239,212,63]),(littleEndian [208,203,122,113,146,103,232,63])],![(littleEndian [0,0,0,160,251,147,198,63]),(littleEndian [96,215,21,89,165,239,212,63]),(littleEndian [208,203,122,113,146,103,232,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [91,208,123,41,48,147,198,63]),(littleEndian [49,183,236,223,226,233,212,63]),(littleEndian [102,142,222,78,44,95,232,63]),(littleEndian [245,188,80,235,18,241,255,63])]⟩
theorem checked21 : valid q21=true := by decide
-- dictionary_certificates_v1: commuting_collision_K1_reused.npz (SHA-256 f3b9a08fd3ccc5f723dc68065a26c70cb8e457744f7e1f0628811ef99bedfd76)
def q22 : Layout 1 := ⟨(littleEndian [0,0,0,0,0,0,240,63]),(littleEndian [219,238,148,14,214,255,223,63]),(littleEndian [81,0,0,0,0,0,224,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0])],![(littleEndian [0,0,0,0,0,0,240,63])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,39,216,255,239,63])]⟩
theorem checked22 : valid q22=true := by decide
-- dictionary_certificates_v1: mirror_K1_reused.npz (SHA-256 66c5031dff49d03f55fa456a00e62dfd9078abd1082bf4786044091485324f6e)
def q23 : Layout 1 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [92,252,131,97,27,86,226,63]),(littleEndian [63,133,57,90,48,86,226,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0])],![(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [11,122,175,123,199,255,255,63])]⟩
theorem checked23 : valid q23=true := by decide
-- dictionary_certificates_v1: mirror_K2_reused.npz (SHA-256 6d699c40099c64852af71ff514cc5b737b2a3cdf59878a17b267866fb55fe1aa)
def q24 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [10,209,119,2,129,53,165,63]),(littleEndian [65,95,208,141,208,54,165,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,144,42,238,235,63])],![(littleEndian [0,0,0,144,42,238,235,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,125,139,236,235,63]),(littleEndian [135,124,21,238,179,240,255,63])]⟩
theorem checked24 : valid q24=true := by decide
-- dictionary_certificates_v1: mirror_K4_reused.npz (SHA-256 7fa6f198d4757d2bcded26ac5dfb5cfe1bfb451b7f83056d1764fde6ca8421a1)
def q25 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [39,12,116,92,10,20,133,63]),(littleEndian [1,69,214,137,72,25,133,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,192,140,83,211,63]),(littleEndian [236,79,55,92,147,39,236,63]),(littleEndian [78,137,81,19,80,25,243,63])],![(littleEndian [0,0,0,192,140,83,211,63]),(littleEndian [236,79,55,92,147,39,236,63]),(littleEndian [78,137,81,19,80,25,243,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,222,115,80,211,63]),(littleEndian [241,125,223,132,230,32,236,63]),(littleEndian [228,93,0,11,216,216,242,63]),(littleEndian [69,160,62,122,152,99,255,63])]⟩
theorem checked25 : valid q25=true := by decide
-- dictionary_certificates_v1: n16_r4_s3_seed5200_K2_reused.npz (SHA-256 06cf12f4e03beed77498e2aa589de60fd3cc17b6e8ad6cac44c550a5c26d7791)
def q26 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [51,189,251,213,71,73,202,63]),(littleEndian [193,224,209,184,155,73,202,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,96,92,43,230,63])],![(littleEndian [0,0,0,96,92,43,230,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,62,43,43,230,63]),(littleEndian [181,58,4,98,165,255,255,63])]⟩
theorem checked26 : valid q26=true := by decide
-- dictionary_certificates_v1: n16_r4_s3_seed5200_K4_reused.npz (SHA-256 d6702fbcada2074f384bfc8e04a4ad8b271f39e91403d7598e9a4cb7e9693937)
def q27 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [202,126,139,64,108,110,167,63]),(littleEndian [1,13,228,203,187,111,167,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,64,152,91,213,63]),(littleEndian [188,151,95,105,31,161,231,63]),(littleEndian [14,212,195,17,68,59,244,63])],![(littleEndian [0,0,0,64,152,91,213,63]),(littleEndian [188,151,95,105,31,161,231,63]),(littleEndian [14,212,195,17,68,59,244,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,11,37,91,213,63]),(littleEndian [87,161,185,68,106,160,231,63]),(littleEndian [213,192,148,12,138,58,244,63]),(littleEndian [225,168,206,155,141,254,255,63])]⟩
theorem checked27 : valid q27=true := by decide
-- dictionary_certificates_v1: n32_r8_s6_seed5200_K2_reused.npz (SHA-256 3ed96fe12ed76c99cc0a4911324f29c6e99f1b8fec05d4a47840c7fe57190915)
def q28 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [250,138,40,227,166,142,211,63]),(littleEndian [193,156,147,212,208,142,211,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,240,88,237,231,63])],![(littleEndian [0,0,0,240,88,237,231,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,68,58,237,231,63]),(littleEndian [71,178,104,126,207,255,255,63])]⟩
theorem checked28 : valid q28=true := by decide
-- dictionary_certificates_v1: n32_r8_s6_seed5200_K4_reused.npz (SHA-256 457d8fb038cfd71d9faa7466f75352b7124aa47848a60810cafd72d416b95cb2)
def q29 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [230,26,20,193,119,192,179,63]),(littleEndian [1,98,192,134,31,193,179,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,80,122,179,212,63]),(littleEndian [190,41,121,25,197,217,231,63]),(littleEndian [98,18,21,195,2,136,244,63])],![(littleEndian [0,0,0,80,122,179,212,63]),(littleEndian [190,41,121,25,197,217,231,63]),(littleEndian [98,18,21,195,2,136,244,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,46,24,179,212,63]),(littleEndian [91,148,48,208,73,217,231,63]),(littleEndian [43,193,21,26,136,135,244,63]),(littleEndian [3,213,200,43,60,255,255,63])]⟩
theorem checked29 : valid q29=true := by decide
-- dictionary_certificates_v1: n64_r4_s3_seed5200_K2_reused.npz (SHA-256 0c1f21d7f7c0cb5c3a7ab4f618d6f208128b8546f18dfa4092c0baea0ad3d6a2)
def q30 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [115,172,255,39,49,216,202,63]),(littleEndian [1,208,213,10,133,216,202,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,224,160,144,232,63])],![(littleEndian [0,0,0,224,160,144,232,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,171,93,144,232,63]),(littleEndian [121,253,17,188,176,255,255,63])]⟩
theorem checked30 : valid q30=true := by decide
-- dictionary_certificates_v1: n64_r4_s3_seed5200_K4_reused.npz (SHA-256 8ff8fe3c2ebc0e773aaae6e1934abd5e28e0b334660c45b87f34b19bda2112b4)
def q31 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [202,108,194,51,63,6,166,63]),(littleEndian [1,251,26,191,142,7,166,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,64,76,250,212,63]),(littleEndian [204,41,62,89,199,224,233,63]),(littleEndian [178,210,139,140,51,225,245,63])],![(littleEndian [0,0,0,64,76,250,212,63]),(littleEndian [204,41,62,89,199,224,233,63]),(littleEndian [178,210,139,140,51,225,245,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,251,157,249,212,63]),(littleEndian [3,202,113,90,109,223,233,63]),(littleEndian [112,233,33,236,159,224,245,63]),(littleEndian [81,232,86,234,243,254,255,63])]⟩
theorem checked31 : valid q31=true := by decide
-- warm_certificates_v1: mirror_K2_reused.npz (SHA-256 6d699c40099c64852af71ff514cc5b737b2a3cdf59878a17b267866fb55fe1aa)
def q32 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [10,209,119,2,129,53,165,63]),(littleEndian [65,95,208,141,208,54,165,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,144,42,238,235,63])],![(littleEndian [0,0,0,144,42,238,235,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,125,139,236,235,63]),(littleEndian [135,124,21,238,179,240,255,63])]⟩
theorem checked32 : valid q32=true := by decide
-- warm_certificates_v1: mirror_K4_reused.npz (SHA-256 7fa6f198d4757d2bcded26ac5dfb5cfe1bfb451b7f83056d1764fde6ca8421a1)
def q33 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [39,12,116,92,10,20,133,63]),(littleEndian [1,69,214,137,72,25,133,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,192,140,83,211,63]),(littleEndian [236,79,55,92,147,39,236,63]),(littleEndian [78,137,81,19,80,25,243,63])],![(littleEndian [0,0,0,192,140,83,211,63]),(littleEndian [236,79,55,92,147,39,236,63]),(littleEndian [78,137,81,19,80,25,243,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,222,115,80,211,63]),(littleEndian [241,125,223,132,230,32,236,63]),(littleEndian [228,93,0,11,216,216,242,63]),(littleEndian [69,160,62,122,152,99,255,63])]⟩
theorem checked33 : valid q33=true := by decide
-- warm_certificates_v1: n16_r4_s3_seed5400_K2_reused.npz (SHA-256 425d733d59b47f172cf8c59d9af5614965c311408c7fe345d0321d9844c61fcd)
def q34 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [102,170,100,123,51,83,181,63]),(littleEndian [129,241,16,65,219,83,181,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,224,14,11,234,63])],![(littleEndian [0,0,0,224,14,11,234,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,182,144,10,234,63]),(littleEndian [71,86,37,67,111,255,255,63])]⟩
theorem checked34 : valid q34=true := by decide
-- warm_certificates_v1: n16_r4_s3_seed5400_K4_reused.npz (SHA-256 eb7b58a060c8efc7135be4e3d65c5664f9f80014f1366cef0a80e48a0b188b4f)
def q35 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [148,27,55,139,62,108,149,63]),(littleEndian [1,56,232,161,221,110,149,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,240,177,229,214,63]),(littleEndian [115,40,124,167,15,253,233,63]),(littleEndian [6,210,171,238,126,189,245,63])],![(littleEndian [0,0,0,240,177,229,214,63]),(littleEndian [115,40,124,167,15,253,233,63]),(littleEndian [6,210,171,238,126,189,245,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,40,31,228,214,63]),(littleEndian [43,199,230,81,28,251,233,63]),(littleEndian [213,87,33,27,197,187,245,63]),(littleEndian [139,204,76,4,120,253,255,63])]⟩
theorem checked35 : valid q35=true := by decide
-- warm_certificates_v1: n16_r4_s3_seed5401_K2_reused.npz (SHA-256 45dd5d37fb907356855006d288c30b9ad08877ebef6509b9cfaad8029b7fa257)
def q36 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [243,210,72,220,97,66,203,63]),(littleEndian [129,246,30,191,181,66,203,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,144,108,232,232,63])],![(littleEndian [0,0,0,144,108,232,232,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,200,54,232,232,63]),(littleEndian [178,51,198,101,108,255,255,63])]⟩
theorem checked36 : valid q36=true := by decide
-- warm_certificates_v1: n16_r4_s3_seed5401_K4_reused.npz (SHA-256 4c19227c0e4d1b7113c7c082a3de608d2607f0aecbd663b72c500fad49072a3f)
def q37 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [74,73,195,184,150,160,167,63]),(littleEndian [129,215,27,68,230,161,167,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,224,176,47,210,63]),(littleEndian [220,10,135,13,87,81,230,63]),(littleEndian [24,186,108,165,77,211,242,63])],![(littleEndian [0,0,0,224,176,47,210,63]),(littleEndian [220,10,135,13,87,81,230,63]),(littleEndian [24,186,108,165,77,211,242,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,245,24,47,210,63]),(littleEndian [27,112,250,29,124,80,230,63]),(littleEndian [25,248,124,173,220,210,242,63]),(littleEndian [173,211,184,65,12,254,255,63])]⟩
theorem checked37 : valid q37=true := by decide
-- warm_certificates_v1: n32_r8_s6_seed5400_K2_reused.npz (SHA-256 4da2a89cfb40c0f0e746f4d9f6f33164eecc0857216222b7745f7570d2180d3a)
def q38 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [186,134,94,93,182,153,208,63]),(littleEndian [129,152,201,78,224,153,208,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,88,166,170,230,63])],![(littleEndian [0,0,0,88,166,170,230,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,245,128,170,230,63]),(littleEndian [246,244,70,201,191,255,255,63])]⟩
theorem checked38 : valid q38=true := by decide
-- warm_certificates_v1: n32_r8_s6_seed5400_K4_reused.npz (SHA-256 8847ef0fd0a6b6a077504f323f6bba019afe45744db8a6551b669e6f1b8d5a07)
def q39 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [230,130,159,141,232,159,176,63]),(littleEndian [1,202,75,83,144,160,176,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,240,45,220,210,63]),(littleEndian [245,47,126,142,71,161,230,63]),(littleEndian [218,13,119,240,208,18,244,63])],![(littleEndian [0,0,0,240,45,220,210,63]),(littleEndian [245,47,126,142,71,161,230,63]),(littleEndian [218,13,119,240,208,18,244,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,174,194,219,210,63]),(littleEndian [77,240,190,67,178,160,230,63]),(littleEndian [252,243,127,94,60,18,244,63]),(littleEndian [83,98,196,156,243,254,255,63])]⟩
theorem checked39 : valid q39=true := by decide
-- warm_certificates_v1: n32_r8_s6_seed5401_K2_reused.npz (SHA-256 cd83fe312e01c832d9f33a04712532ea1da4d20e1fd0a6d569a8c57ba0cd78d4)
def q40 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [250,90,41,128,99,70,211,63]),(littleEndian [193,108,148,113,141,70,211,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,160,209,176,230,63])],![(littleEndian [0,0,0,160,209,176,230,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,49,185,176,230,63]),(littleEndian [95,57,123,250,204,255,255,63])]⟩
theorem checked40 : valid q40=true := by decide
-- warm_certificates_v1: n32_r8_s6_seed5401_K4_reused.npz (SHA-256 5702916b23e5e81eb4a5bd03e687f5460c18369893ec2ef28533123c68fb009a)
def q41 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [230,239,29,127,30,242,179,63]),(littleEndian [1,55,202,68,198,242,179,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,96,199,199,214,63]),(littleEndian [78,167,101,219,107,55,230,63]),(littleEndian [28,204,49,54,149,217,243,63])],![(littleEndian [0,0,0,96,199,199,214,63]),(littleEndian [78,167,101,219,107,55,230,63]),(littleEndian [28,204,49,54,149,217,243,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,124,102,199,214,63]),(littleEndian [59,198,110,85,197,54,230,63]),(littleEndian [179,77,66,48,249,216,243,63]),(littleEndian [64,66,138,50,1,255,255,63])]⟩
theorem checked41 : valid q41=true := by decide
-- warm_certificates_v1: n64_r16_s3_seed5400_K2_reused.npz (SHA-256 369ead48372756612c575c7190393f11b476e150df302887731945258ebd6cfe)
def q42 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [254,37,250,54,43,183,227,63]),(littleEndian [225,174,175,47,64,183,227,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,144,168,90,231,63])],![(littleEndian [0,0,0,144,168,90,231,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,14,155,90,231,63]),(littleEndian [17,101,252,95,234,255,255,63])]⟩
theorem checked42 : valid q42=true := by decide
-- warm_certificates_v1: n64_r16_s3_seed5400_K4_reused.npz (SHA-256 0e64ede3b2dd6785671ccd15c4913bfa10fd09a98a65b05bb48d83e2d226edc8)
def q43 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [115,221,64,184,182,213,195,63]),(littleEndian [1,1,23,155,10,214,195,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,80,25,198,212,63]),(littleEndian [178,186,23,24,179,126,231,63]),(littleEndian [136,228,141,93,131,90,244,63])],![(littleEndian [0,0,0,80,25,198,212,63]),(littleEndian [178,186,23,24,179,126,231,63]),(littleEndian [136,228,141,93,131,90,244,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,199,236,197,212,63]),(littleEndian [153,211,41,228,121,126,231,63]),(littleEndian [167,160,146,144,69,90,244,63]),(littleEndian [49,27,90,200,147,255,255,63])]⟩
theorem checked43 : valid q43=true := by decide
-- warm_certificates_v1: n64_r16_s3_seed5401_K2_reused.npz (SHA-256 82b12debb1513d936c6b46ef680f7e04076e845c3c75f03bd69cad133ab0b025)
def q44 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [158,13,57,157,83,224,228,63]),(littleEndian [129,150,238,149,104,224,228,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,64,174,61,231,63])],![(littleEndian [0,0,0,64,174,61,231,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,242,162,61,231,63]),(littleEndian [80,75,214,40,235,255,255,63])]⟩
theorem checked44 : valid q44=true := by decide
-- warm_certificates_v1: n64_r16_s3_seed5401_K4_reused.npz (SHA-256 13c4b1a4704f996df397ee2ec41255e66acaffa28ddcffec5a091a7ebd11062e)
def q45 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [115,158,127,232,132,252,196,63]),(littleEndian [1,194,85,203,216,252,196,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,224,1,187,213,63]),(littleEndian [62,200,70,117,48,34,231,63]),(littleEndian [104,92,213,108,144,22,244,63])],![(littleEndian [0,0,0,224,1,187,213,63]),(littleEndian [62,200,70,117,48,34,231,63]),(littleEndian [104,92,213,108,144,22,244,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,199,214,186,213,63]),(littleEndian [52,248,49,175,0,34,231,63]),(littleEndian [66,138,85,103,92,22,244,63]),(littleEndian [43,173,168,248,158,255,255,63])]⟩
theorem checked45 : valid q45=true := by decide
-- warm_certificates_v1: n64_r4_s3_seed5400_K2_reused.npz (SHA-256 748c0b2d85b44aa81a8d835544719bd2586898e4883473aa1a4ece505fd87ce8)
def q46 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [243,112,147,186,97,45,195,63]),(littleEndian [129,148,105,157,181,45,195,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,32,207,125,234,63])],![(littleEndian [0,0,0,32,207,125,234,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,166,137,125,234,63]),(littleEndian [13,178,118,89,169,255,255,63])]⟩
theorem checked46 : valid q46=true := by decide
-- warm_certificates_v1: n64_r4_s3_seed5400_K4_reused.npz (SHA-256 51331faeb14c619acbba2d48ad712a5354f66b607c8f6ef0453e98528964b8a7)
def q47 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [202,4,157,176,154,63,163,63]),(littleEndian [1,147,245,59,234,64,163,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,112,179,105,215,63]),(littleEndian [52,210,180,248,58,100,234,63]),(littleEndian [147,240,58,157,233,226,245,63])],![(littleEndian [0,0,0,112,179,105,215,63]),(littleEndian [52,210,180,248,58,100,234,63]),(littleEndian [147,240,58,157,233,226,245,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,81,208,104,215,63]),(littleEndian [75,19,19,32,38,99,234,63]),(littleEndian [103,24,7,224,248,225,245,63]),(littleEndian [0,152,212,204,182,254,255,63])]⟩
theorem checked47 : valid q47=true := by decide
-- warm_certificates_v1: n64_r4_s3_seed5401_K2_reused.npz (SHA-256 076d05bdd8cb4cfb4259da035543637fa2126f35fcdce741492f788ccfbcb00f)
def q48 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [243,70,212,2,44,163,197,63]),(littleEndian [129,106,170,229,127,163,197,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,160,114,71,229,63])],![(littleEndian [0,0,0,160,114,71,229,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,110,61,71,229,63]),(littleEndian [110,129,153,184,177,255,255,63])]⟩
theorem checked48 : valid q48=true := by decide
-- warm_certificates_v1: n64_r4_s3_seed5401_K4_reused.npz (SHA-256 da4a07999ddeaf56358f2d3696d7a9f52a1e4f5e3b7702ace65b6b11f739185c)
def q49 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [202,15,190,98,254,34,165,63]),(littleEndian [1,158,22,238,77,36,165,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,160,181,88,213,63]),(littleEndian [72,78,63,80,158,60,231,63]),(littleEndian [240,101,218,212,199,97,245,63])],![(littleEndian [0,0,0,160,181,88,213,63]),(littleEndian [72,78,63,80,158,60,231,63]),(littleEndian [240,101,218,212,199,97,245,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,153,48,88,213,63]),(littleEndian [221,124,142,64,217,59,231,63]),(littleEndian [133,175,188,238,167,96,245,63]),(littleEndian [202,41,120,214,1,255,255,63])]⟩
theorem checked49 : valid q49=true := by decide
-- warm_certificates_v1: n8_r1_s1_seed5400_K2_reused.npz (SHA-256 c1025387540df18241c15364696e438fcfa92a8211cafa02ddb47e78c7e8825d)
def q50 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [230,118,94,221,10,41,182,63]),(littleEndian [1,190,10,163,178,41,182,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,88,238,173,228,63])],![(littleEndian [0,0,0,88,238,173,228,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,169,136,173,228,63]),(littleEndian [225,250,199,119,29,255,255,63])]⟩
theorem checked50 : valid q50=true := by decide
-- warm_certificates_v1: n8_r1_s1_seed5400_K4_reused.npz (SHA-256 44865d16564e16c92414d6c098af433dc10d530be10a58203180829dd7745cd4)
def q51 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [148,250,247,51,10,211,149,63]),(littleEndian [1,23,169,74,169,213,149,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,48,186,251,209,63]),(littleEndian [129,131,167,209,242,186,228,63]),(littleEndian [78,69,108,16,15,215,242,63])],![(littleEndian [0,0,0,48,186,251,209,63]),(littleEndian [129,131,167,209,242,186,228,63]),(littleEndian [78,69,108,16,15,215,242,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,73,143,250,209,63]),(littleEndian [184,212,15,139,77,185,228,63]),(littleEndian [9,188,133,170,62,213,242,63]),(littleEndian [111,199,207,188,73,252,255,63])]⟩
theorem checked51 : valid q51=true := by decide
-- warm_certificates_v1: n8_r1_s1_seed5401_K2_reused.npz (SHA-256 565e4285878104978d09b56f0729f12bbca7767c9fc3128081d9475c4285c738)
def q52 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [74,111,66,247,69,212,170,63]),(littleEndian [129,253,154,130,149,213,170,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,144,87,204,236,63])],![(littleEndian [0,0,0,144,87,204,236,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,59,154,203,236,63]),(littleEndian [249,123,229,58,26,255,255,63])]⟩
theorem checked52 : valid q52=true := by decide
-- warm_certificates_v1: n8_r1_s1_seed5401_K4_reused.npz (SHA-256 14e9d080cff807587f02e50f7e069838a8d20cbcba061142b3e45ddbf31c7db1)
def q53 : Layout 4 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [39,153,115,217,36,184,138,63]),(littleEndian [1,210,213,6,99,189,138,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,32,54,40,220,63]),(littleEndian [132,50,78,34,186,226,236,63]),(littleEndian [90,238,214,166,135,176,246,63])],![(littleEndian [0,0,0,32,54,40,220,63]),(littleEndian [132,50,78,34,186,226,236,63]),(littleEndian [90,238,214,166,135,176,246,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,29,113,37,220,63]),(littleEndian [143,84,139,169,181,223,236,63]),(littleEndian [239,105,37,253,247,173,246,63]),(littleEndian [25,134,131,237,156,252,255,63])]⟩
theorem checked53 : valid q53=true := by decide
-- sparse_path_certificates_v1: path_n1024_r2_s2_seed6300_sparse.npz (SHA-256 13447e11aaca59f60bfc814637643d9640652095613ffbf95c0d615109b65a45)
def q54 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [166,70,58,203,178,96,176,63]),(littleEndian [193,141,230,144,90,97,176,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,192,191,15,209,63])],![(littleEndian [0,0,0,192,191,15,209,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,136,111,15,209,63]),(littleEndian [145,192,163,91,140,254,255,63])]⟩
theorem checked54 : valid q54=true := by decide
-- sparse_path_certificates_v1: path_n1024_r2_s2_seed6300_tridiagonal.npz (SHA-256 24fdf4aea0e34892531b2a24c47620319405aef63487b4da06853c39d3547a44)
def q55 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [102,71,58,203,178,96,176,63]),(littleEndian [129,142,230,144,90,97,176,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,192,191,15,209,63])],![(littleEndian [0,0,0,192,191,15,209,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,136,111,15,209,63]),(littleEndian [145,192,163,91,140,254,255,63])]⟩
theorem checked55 : valid q55=true := by decide
-- sparse_path_certificates_v1: path_n4096_r2_s2_seed6300_sparse.npz (SHA-256 0796dc7d1969c65771df92256a4b74ae12f75223a1a28f75dfa5e8c8b5926fea)
def q56 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [102,95,57,90,232,214,181,63]),(littleEndian [129,166,229,31,144,215,181,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,72,214,83,231,63])],![(littleEndian [0,0,0,72,214,83,231,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,223,82,83,231,63]),(littleEndian [253,233,255,170,44,255,255,63])]⟩
theorem checked56 : valid q56=true := by decide
-- sparse_path_certificates_v1: path_n4096_r2_s2_seed6300_tridiagonal.npz (SHA-256 aa4f4a092f99fcaee1aacd54a5416cce99be06330b4710bb78dea2182f8e3628)
def q57 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [230,95,57,90,232,214,181,63]),(littleEndian [1,167,229,31,144,215,181,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,72,214,83,231,63])],![(littleEndian [0,0,0,72,214,83,231,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,223,82,83,231,63]),(littleEndian [253,233,255,170,44,255,255,63])]⟩
theorem checked57 : valid q57=true := by decide
-- sparse_grid_certificates_v1: grid_n128_r2_s2_seed6400_sparse.npz (SHA-256 fabd612280a25ce3b3eb7ff91fadb1677881843f75618657d180a535d4e18684)
def q58 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [115,134,60,212,95,254,197,63]),(littleEndian [1,170,18,183,179,254,197,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,0,110,239,225,63])],![(littleEndian [0,0,0,0,110,239,225,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,40,72,239,225,63]),(littleEndian [61,207,120,90,148,255,255,63])]⟩
theorem checked58 : valid q58=true := by decide
-- sparse_grid_certificates_v1: grid_n128_r2_s2_seed6401_sparse.npz (SHA-256 f7041ef58ef42d2d41bf8452977f26d1c0b2c0efc4565a9fd366e01c6c304aa9)
def q59 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [166,96,194,199,47,199,182,63]),(littleEndian [193,167,110,141,215,199,182,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,176,47,35,234,63])],![(littleEndian [0,0,0,176,47,35,234,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,114,184,34,234,63]),(littleEndian [71,74,185,223,134,255,255,63])]⟩
theorem checked59 : valid q59=true := by decide
-- sparse_grid_certificates_v1: grid_n128_r8_s2_seed6400_sparse.npz (SHA-256 0404380aceb0304c6ad9bf9194a9f57140acc41ec21c4b5ee91db2f733518afc)
def q60 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [90,212,12,24,80,57,221,63]),(littleEndian [33,230,119,9,122,57,221,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,88,35,57,229,63])],![(littleEndian [0,0,0,88,35,57,229,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,96,25,57,229,63]),(littleEndian [133,238,167,124,192,255,255,63])]⟩
theorem checked60 : valid q60=true := by decide
-- sparse_grid_certificates_v1: grid_n128_r8_s2_seed6401_sparse.npz (SHA-256 422b8fbc6ec67bc158c99b38209c084e2b944e0d5e2c44ad8c583e51034c5398)
def q61 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [58,58,105,48,202,229,218,63]),(littleEndian [1,76,212,33,244,229,218,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,72,126,176,230,63])],![(littleEndian [0,0,0,72,126,176,230,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,170,110,176,230,63]),(littleEndian [143,19,127,166,202,255,255,63])]⟩
theorem checked61 : valid q61=true := by decide
-- banded_certificates_v2: results/sparse_confirmation_v2/grid_n128_r2_s2_seed6400_sparse.npz (SHA-256 fabd612280a25ce3b3eb7ff91fadb1677881843f75618657d180a535d4e18684)
def q62 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [115,134,60,212,95,254,197,63]),(littleEndian [193,246,56,183,179,254,197,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,0,110,239,225,63])],![(littleEndian [0,0,0,0,110,239,225,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,40,72,239,225,63]),(littleEndian [61,207,120,90,148,255,255,63])]⟩
theorem checked62 : valid q62=true := by decide
-- banded_certificates_v2: results/sparse_confirmation_v2/grid_n128_r2_s2_seed6401_sparse.npz (SHA-256 f7041ef58ef42d2d41bf8452977f26d1c0b2c0efc4565a9fd366e01c6c304aa9)
def q63 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [166,96,194,199,47,199,182,63]),(littleEndian [129,60,189,141,215,199,182,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,176,47,35,234,63])],![(littleEndian [0,0,0,176,47,35,234,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,114,184,34,234,63]),(littleEndian [71,74,185,223,134,255,255,63])]⟩
theorem checked63 : valid q63=true := by decide
-- banded_certificates_v2: results/sparse_confirmation_v2/grid_n128_r8_s2_seed6400_sparse.npz (SHA-256 0404380aceb0304c6ad9bf9194a9f57140acc41ec21c4b5ee91db2f733518afc)
def q64 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [90,212,12,24,80,57,221,63]),(littleEndian [33,67,176,9,122,57,221,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,88,35,57,229,63])],![(littleEndian [0,0,0,88,35,57,229,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,222,96,25,57,229,63]),(littleEndian [133,238,167,124,192,255,255,63])]⟩
theorem checked64 : valid q64=true := by decide
-- banded_certificates_v2: results/sparse_confirmation_v2/grid_n128_r8_s2_seed6401_sparse.npz (SHA-256 422b8fbc6ec67bc158c99b38209c084e2b944e0d5e2c44ad8c583e51034c5398)
def q65 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [58,58,105,48,202,229,218,63]),(littleEndian [129,244,34,34,244,229,218,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,72,126,176,230,63])],![(littleEndian [0,0,0,72,126,176,230,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [23,244,94,170,110,176,230,63]),(littleEndian [143,19,127,166,202,255,255,63])]⟩
theorem checked65 : valid q65=true := by decide
-- banded_certificates_v2: results/sparse_confirmation_v2/grid_n256_r2_s2_seed6400_sparse.npz (SHA-256 5125fa306062f8b1a0fe103dff876705eccbe62add6d1b79a50133ba42a1fd6c)
def q66 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [166,148,12,71,15,126,178,63]),(littleEndian [129,14,10,13,183,126,178,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,64,104,227,212,63])],![(littleEndian [0,0,0,64,104,227,212,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [91,208,123,115,176,226,212,63]),(littleEndian [125,112,26,136,17,255,255,63])]⟩
theorem checked66 : valid q66=true := by decide
-- banded_certificates_v2: results/sparse_confirmation_v2/grid_n256_r2_s2_seed6401_sparse.npz (SHA-256 4089825183887a54d29f01146062a451cab32541b29fb2665214f92415b3164d)
def q67 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [179,236,31,142,13,102,194,63]),(littleEndian [97,169,20,113,97,102,194,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,152,69,248,231,63])],![(littleEndian [0,0,0,152,69,248,231,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,49,35,248,231,63]),(littleEndian [135,30,26,77,41,255,255,63])]⟩
theorem checked67 : valid q67=true := by decide
-- banded_certificates_v2: results/sparse_confirmation_v2/grid_n256_r8_s2_seed6400_sparse.npz (SHA-256 da5a7691cf19d97696eb7e23fedb92c8a741b2db4d065f08946e582cc18481a8)
def q68 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [58,33,136,254,150,205,212,63]),(littleEndian [65,104,54,240,192,205,212,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,176,39,102,227,63])],![(littleEndian [0,0,0,176,39,102,227,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,61,202,14,102,227,63]),(littleEndian [218,198,226,203,195,255,255,63])]⟩
theorem checked68 : valid q68=true := by decide
-- banded_certificates_v2: results/sparse_confirmation_v2/grid_n256_r8_s2_seed6401_sparse.npz (SHA-256 0df0ab76bc503f4bb4b4a2220ad2df2cbb31a5febf7171d771705f4cdfd26690)
def q69 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [122,112,30,67,216,20,222,63]),(littleEndian [193,74,222,52,2,21,222,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,128,189,42,226,63])],![(littleEndian [0,0,0,128,189,42,226,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,61,140,175,42,226,63]),(littleEndian [218,163,144,56,217,255,255,63])]⟩
theorem checked69 : valid q69=true := by decide
-- banded_certificates_v2: results/sparse_confirmation_v2/grid_n512_r2_s2_seed6400_sparse.npz (SHA-256 e737e5bc46b10b8fe8fc6bf21dfa7ba66fae0638f62da6189aa6a8ff5a0874af)
def q70 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [166,227,62,192,121,55,183,63]),(littleEndian [1,28,61,134,33,56,183,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,72,238,118,229,63])],![(littleEndian [0,0,0,72,238,118,229,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,61,39,159,118,229,63]),(littleEndian [89,236,225,71,110,255,255,63])]⟩
theorem checked70 : valid q70=true := by decide
-- banded_certificates_v2: results/sparse_confirmation_v2/grid_n512_r2_s2_seed6401_sparse.npz (SHA-256 aeefdbfab048267b5dc1d0ed3083fec7608c47d7b1afe7471d07fdacbcaff66e)
def q71 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [243,142,95,115,58,87,193,63]),(littleEndian [97,49,96,86,142,87,193,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,208,168,36,220,63])],![(littleEndian [0,0,0,208,168,36,220,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [91,208,123,181,87,36,220,63]),(littleEndian [13,173,26,125,121,255,255,63])]⟩
theorem checked71 : valid q71=true := by decide
-- banded_certificates_v2: results/sparse_confirmation_v2/grid_n512_r8_s2_seed6400_sparse.npz (SHA-256 bb5e22b8123ea902cbc0919a291052d35ea7632be00ef4432a2e6742171e0e03)
def q72 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [122,115,145,105,153,24,217,63]),(littleEndian [193,66,60,91,195,24,217,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,72,46,72,230,63])],![(littleEndian [0,0,0,72,46,72,230,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,61,36,27,72,230,63]),(littleEndian [53,69,42,169,180,255,255,63])]⟩
theorem checked72 : valid q72=true := by decide
-- banded_certificates_v2: results/sparse_confirmation_v2/grid_n512_r8_s2_seed6401_sparse.npz (SHA-256 813975c803a30657651ff79c1e02bea96da6b7ab1fbf5b36e85fa65382e67cf0)
def q73 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [62,153,81,111,9,145,224,63]),(littleEndian [193,185,49,104,30,145,224,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,16,173,8,225,63])],![(littleEndian [0,0,0,16,173,8,225,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,246,164,8,225,63]),(littleEndian [175,97,118,228,225,255,255,63])]⟩
theorem checked73 : valid q73=true := by decide
-- banded_certificates_v2: results/sparse_scaling_v1/grid_n1024_r2_s2_seed6500_sparse.npz (SHA-256 bad74521665b6cdb54ff30ce390aff424ce89b874a5cd19bb36e5dc862a99893)
def q74 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [166,11,177,23,252,76,189,63]),(littleEndian [129,166,176,221,163,77,189,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,152,131,226,226,63])],![(littleEndian [0,0,0,152,131,226,226,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,61,81,215,225,226,63]),(littleEndian [70,12,183,255,92,253,255,63])]⟩
theorem checked74 : valid q74=true := by decide
-- banded_certificates_v2: results/sparse_scaling_v1/grid_n4096_r2_s2_seed6500_sparse.npz (SHA-256 c95a2e11a6b2656556d6c5d8480a92246a93a524d695a8434fe5a08ac7a87557)
def q75 : Layout 2 := ⟨(littleEndian [0,0,0,0,0,0,0,64]),(littleEndian [166,84,201,231,108,212,188,63]),(littleEndian [65,87,201,173,20,213,188,63]),
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [0,0,0,80,146,99,226,63])],![(littleEndian [0,0,0,80,146,99,226,63]),(littleEndian [0,0,0,0,0,0,0,64])],
  ![(littleEndian [0,0,0,0,0,0,0,0]),(littleEndian [45,232,189,30,76,99,226,63]),(littleEndian [61,224,111,39,248,254,255,63])]⟩
theorem checked75 : valid q75=true := by decide

end SpectralMenus.WordLayouts
