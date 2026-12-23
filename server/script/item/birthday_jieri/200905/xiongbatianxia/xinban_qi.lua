-- ====================== 文件信息 ======================

-- 剑侠情缘网络版越南版 - 新版旗
-- 文件名　：xinban_qi.lua
-- 创建者　：子非魚
-- 创建时间：2009-05-21 16:15:54

-- ======================================================

Include("\\script\\event\\birthday_jieri\\200905\\class.lua");
Include("\\script\\lib\\awardtemplet.lua")

local tbAward = 
{
	[1] = {szName = "Kế Nghiệp Kim Bài", tbProp = {6, 1, 2075, 1, 0, 0}, nRate = 1.000000},
	[2] = {szName = "Mộng Long Kim Bài", tbProp = {6, 1, 2076, 1, 0, 0}, nRate = 1.000000},
	[3] = {szName = "Minh ảo Kim Bài", tbProp = {6, 1, 2077, 1, 0, 0}, nRate = 1.000000},
	[4] = {szName = "Địa Phách Kim Bài", tbProp = {6, 1, 2078, 1, 0, 0}, nRate = 1.000000},
	[5] = {szName = "Vô Trần Kim Bài", tbProp = {6, 1, 2079, 1, 0, 0}, nRate = 1.000000},
	[6] = {szName = "Bích Hải Kim Bài", tbProp = {6, 1, 2080, 1, 0, 0}, nRate = 1.000000},
	[7] = {szName = "Vụ ảo Kim Bài", tbProp = {6, 1, 2081, 1, 0, 0}, nRate = 1.000000},
	[8] = {szName = "Ma Thị Kim Bài", tbProp = {6, 1, 2082, 1, 0, 0}, nRate = 1.000000},
	[9] = {szName = "Khiêu chiến Lễ bao", tbProp = {6, 1, 2006, 1, 0, 0}, nRate = 20.000000},
	[10] = {szName = "Tiên Thảo Lộ ", tbProp = {6, 1, 71, 1, 0, 0}, nRate = 11.966000},
	[11] = {szName = "Tiên Thảo Lộ đặc biệt", tbProp = {6, 1, 1181, 1, 0, 0}, nRate = 5.000000},
	[12] = {szName = "Kim Tê", tbProp = {4, 979, 1, 1, 0, 0}, nRate = 1.000000},
	[13] = {szName = "Thiên Niên Hà Thủ Ô", tbProp = {6, 1, 2074, 1, 0, 0}, nRate = 1.000000},
	[14] = {szName = "Kim Quang Bắc Kinh Chi Mộng", nQuality = 1, tbProp = {0, 197}, nRate = 0.001000},
	[15] = {szName = "Kim Quang Nhã Điển Chi Hồn", nQuality = 1, tbProp = {0, 202}, nRate = 0.001000},
	[16] = {szName = "Thiên Sơn Tuyết Liên", tbProp = {6, 1, 1431, 1, 0, 0}, nRate = 0.030000},
	[17] = {szName = "Huyền Chân Đơn", tbProp = {6, 1, 1678, 1, 0, 0}, nRate = 0.010000, tbParam = {1500000000}},
	[18] = {szName = "Huyết Chân Đơn", tbProp = {6, 1, 1677, 1, 0, 0}, nRate = 0.020000, tbParam = {1000000000}},
	[19] = {szName = "Bạch Chân Đơn", tbProp = {6, 1, 1676, 1, 0, 0}, nRate = 0.200000, tbParam = {500000000}},
	[20] = {szName = "Thần bí khoáng thạch", tbProp = {6, 1, 398, 1, 0, 0}, nRate = 1.000000},
	[21] = {szName = "Tử Thủy Tinh", tbProp = {4, 239, 1, 1, 0, 0}, nRate = 7.000000},
	[22] = {szName = "Lam Thủy Tinh", tbProp = {4, 238, 1, 1, 0, 0}, nRate = 7.000000},
	[23] = {szName = "Lục Thủy Tinh", tbProp = {4, 240, 1, 1, 0, 0}, nRate = 7.000000},
	[24] = {szName = "Tinh Hồng Bảo Thạch", tbProp = {4, 353, 1, 1, 0, 0}, nRate = 4.000000},
	[25] = {szName = "Thiết La Hán", tbProp = {6, 1, 23, 1, 0, 0}, nRate = 10.000000},
	[26] = {szName = "Bàn Nhược Tâm Kinh", tbProp = {6, 1, 12, 1, 0, 0}, nRate = 2.000000},
	[27] = {szName = "Huyền tinh khoáng thạch cấp 6", tbProp = {6, 1, 147, 6, 0, 0}, nRate = 5.000000},
	[28] = {szName = "Huyền tinh khoáng thạch cấp 7", tbProp = {6, 1, 147, 7, 0, 0}, nRate = 4.000000},
	[29] = {szName = "Huyền tinh khoáng thạch cấp 8", tbProp = {6, 1, 147, 8, 0, 0}, nRate = 1.000000},
	[30] = {szName = "Long Phụng Vĩ", 	tbProp = {6, 1, 2060, 8, 0, 0}, nRate = 0.5, nExpiredTime = tbBirthday0905.tbTask.item_expiredtime2},
	[31] = {szName = "Mảnh Tục nghiệp bạch hổ vô song khấu(1/6)", tbProp = {4, 1146, 1, 1, 0, 0}, nRate = 0.005000},
	[32] = {szName = "Mảnh Tục nghiệp bạch hổ vô song khấu(2/6)", tbProp = {4, 1147, 1, 1, 0, 0}, nRate = 0.005000},
	[33] = {szName = "Mảnh Tục nghiệp bạch hổ vô song khấu(3/6)", tbProp = {4, 1148, 1, 1, 0, 0}, nRate = 0.005000},
	[34] = {szName = "Mảnh Tục nghiệp bạch hổ vô song khấu(4/6)", tbProp = {4, 1149, 1, 1, 0, 0}, nRate = 0.005000},
	[35] = {szName = "Mảnh Tục nghiệp bạch hổ vô song khấu(5/6)", tbProp = {4, 1150, 1, 1, 0, 0}, nRate = 0.005000},
	[36] = {szName = "Mảnh Tục nghiệp bạch hổ vô song khấu(6/6)", tbProp = {4, 1151, 1, 1, 0, 0}, nRate = 0.005000},
	[37] = {szName = "Mảnh Minh ảo hủ cốt hộ uyển (1/6)", tbProp = {4, 1194, 1, 1, 0, 0}, nRate = 0.004000},
	[38] = {szName = "Mảnh Minh ảo hủ cốt hộ uyển (2/6)", tbProp = {4, 1195, 1, 1, 0, 0}, nRate = 0.004000},
	[39] = {szName = "Mảnh Minh ảo hủ cốt hộ uyển (3/6)", tbProp = {4, 1196, 1, 1, 0, 0}, nRate = 0.004000},
	[40] = {szName = "Mảnh Minh ảo hủ cốt hộ uyển (4/6)", tbProp = {4, 1197, 1, 1, 0, 0}, nRate = 0.004000},
	[41] = {szName = "Mảnh Minh ảo hủ cốt hộ uyển (5/6)", tbProp = {4, 1198, 1, 1, 0, 0}, nRate = 0.004000},
	[42] = {szName = "Mảnh Minh ảo hủ cốt hộ uyển (6/6)", tbProp = {4, 1199, 1, 1, 0, 0}, nRate = 0.004000},
	[43] = {szName = "Mảnh Địch khái cẩu tích bì hộ uyển (1/6)", tbProp = {4, 1091, 1, 1, 0, 0}, nRate = 0.010000},
	[44] = {szName = "Mảnh Địch khái cẩu tích bì hộ uyển (2/6)", tbProp = {4, 1092, 1, 1, 0, 0}, nRate = 0.010000},
	[45] = {szName = "Mảnh Địch khái cẩu tích bì hộ uyển (3/6)", tbProp = {4, 1093, 1, 1, 0, 0}, nRate = 0.010000},
	[46] = {szName = "Mảnh Địch khái cẩu tích bì hộ uyển (4/6)", tbProp = {4, 1094, 1, 1, 0, 0}, nRate = 0.010000},
	[47] = {szName = "Mảnh Địch khái cẩu tích bì hộ uyển (5/6)", tbProp = {4, 1095, 1, 1, 0, 0}, nRate = 0.010000},
	[48] = {szName = "Mảnh Địch khái cẩu tích bì hộ uyển (6/6)", tbProp = {4, 1096, 1, 1, 0, 0}, nRate = 0.010000},
	[49] = {szName = "Mảnh Tứ không hộ pháp yêu đái (1/6)", tbProp = {4, 1134, 1, 1, 0, 0}, nRate = 0.004000},
	[50] = {szName = "Mảnh Tứ không hộ pháp yêu đái (2/6)", tbProp = {4, 1135, 1, 1, 0, 0}, nRate = 0.004000},
	[51] = {szName = "Mảnh Tứ không hộ pháp yêu đái (3/6)", tbProp = {4, 1136, 1, 1, 0, 0}, nRate = 0.004000},
	[52] = {szName = "Mảnh Tứ không hộ pháp yêu đái (4/6)", tbProp = {4, 1137, 1, 1, 0, 0}, nRate = 0.004000},
	[53] = {szName = "Mảnh Tứ không hộ pháp yêu đái (5/6)", tbProp = {4, 1138, 1, 1, 0, 0}, nRate = 0.004000},
	[54] = {szName = "Mảnh Tứ không hộ pháp yêu đái (6/6)", tbProp = {4, 1139, 1, 1, 0, 0}, nRate = 0.004000},
	[55] = {szName = "Mảnh Vô gian phất vân ti đái (1/6)", tbProp = {4, 1158, 1, 1, 0, 0}, nRate = 0.008000},
	[56] = {szName = "Mảnh Vô gian phất vân ti đái (2/6)", tbProp = {4, 1159, 1, 1, 0, 0}, nRate = 0.008000},
	[57] = {szName = "Mảnh Vô gian phất vân ti đái (3/6)", tbProp = {4, 1160, 1, 1, 0, 0}, nRate = 0.008000},
	[58] = {szName = "Mảnh Vô gian phất vân ti đái (4/6)", tbProp = {4, 1161, 1, 1, 0, 0}, nRate = 0.008000},
	[59] = {szName = "Mảnh Vô gian phất vân ti đái (5/6)", tbProp = {4, 1162, 1, 1, 0, 0}, nRate = 0.008000},
	[60] = {szName = "Mảnh Vô gian phất vân ti đái (6/6)", tbProp = {4, 1163, 1, 1, 0, 0}, nRate = 0.008000},
	[61] = {szName = "Mảnh Băng hàn tâm tiễn yêu khấu (1/6)", tbProp = {4, 1206, 1, 1, 0, 0}, nRate = 0.004000},
	[62] = {szName = "Mảnh Băng hàn tâm tiễn yêu khấu (2/6)", tbProp = {4, 1207, 1, 1, 0, 0}, nRate = 0.004000},
	[63] = {szName = "Mảnh Băng hàn tâm tiễn yêu khấu (3/6)", tbProp = {4, 1208, 1, 1, 0, 0}, nRate = 0.004000},
	[64] = {szName = "Mảnh Băng hàn tâm tiễn yêu khấu (4/6)", tbProp = {4, 1209, 1, 1, 0, 0}, nRate = 0.004000},
	[65] = {szName = "Mảnh Băng hàn tâm tiễn yêu khấu (5/6)", tbProp = {4, 1210, 1, 1, 0, 0}, nRate = 0.004000},
	[66] = {szName = "Mảnh Băng hàn tâm tiễn yêu khấu (6/6)", tbProp = {4, 1211, 1, 1, 0, 0}, nRate = 0.004000},
	[67] = {szName = "Mảnh Lăng nhạc nộ lôi pháp giới (1/6)", tbProp = {4, 1260, 1, 1, 0, 0}, nRate = 0.030000},
	[68] = {szName = "Mảnh Lăng nhạc nộ lôi pháp giới (2/6)", tbProp = {4, 1261, 1, 1, 0, 0}, nRate = 0.030000},
	[69] = {szName = "Mảnh Lăng nhạc nộ lôi pháp giới (3/6)", tbProp = {4, 1262, 1, 1, 0, 0}, nRate = 0.030000},
	[70] = {szName = "Mảnh Lăng nhạc nộ lôi pháp giới (4/6)", tbProp = {4, 1263, 1, 1, 0, 0}, nRate = 0.030000},
	[71] = {szName = "Mảnh Lăng nhạc nộ lôi pháp giới (5/6)", tbProp = {4, 1264, 1, 1, 0, 0}, nRate = 0.030000},
	[72] = {szName = "Mảnh Lăng nhạc nộ lôi pháp giới (6/6)", tbProp = {4, 1265, 1, 1, 0, 0}, nRate = 0.030000},
	[73] = {szName = "Mảnh Tê hoàng phong tuyết bạch vân thúc yêu (1/6)", tbProp = {4, 1176, 1, 1, 0, 0}, nRate = 0.003000},
	[74] = {szName = "Mảnh Tê hoàng phong tuyết bạch vân thúc yêu (2/6)", tbProp = {4, 1177, 1, 1, 0, 0}, nRate = 0.003000},
	[75] = {szName = "Mảnh Tê hoàng phong tuyết bạch vân thúc yêu (3/6)", tbProp = {4, 1178, 1, 1, 0, 0}, nRate = 0.003000},
	[76] = {szName = "Mảnh Tê hoàng phong tuyết bạch vân thúc yêu (4/6)", tbProp = {4, 1179, 1, 1, 0, 0}, nRate = 0.003000},
	[77] = {szName = "Mảnh Tê hoàng phong tuyết bạch vân thúc yêu (5/6)", tbProp = {4, 1180, 1, 1, 0, 0}, nRate = 0.003000},
	[78] = {szName = "Mảnh Tê hoàng phong tuyết bạch vân thúc yêu (6/6)", tbProp = {4, 1181, 1, 1, 0, 0}, nRate = 0.003000},
	[79] = {szName = "Mảnh Sương tinh thanh phong lữ đái (1/6)", tbProp = {4, 1272, 1, 1, 0, 0}, nRate = 0.007000},
	[80] = {szName = "Mảnh Sương tinh thanh phong lữ đái (2/6)", tbProp = {4, 1273, 1, 1, 0, 0}, nRate = 0.007000},
	[81] = {szName = "Mảnh Sương tinh thanh phong lữ đái (3/6)", tbProp = {4, 1274, 1, 1, 0, 0}, nRate = 0.007000},
	[82] = {szName = "Mảnh Sương tinh thanh phong lữ đái (4/6)", tbProp = {4, 1275, 1, 1, 0, 0}, nRate = 0.007000},
	[83] = {szName = "Mảnh Sương tinh thanh phong lữ đái (5/6)", tbProp = {4, 1276, 1, 1, 0, 0}, nRate = 0.007000},
	[84] = {szName = "Mảnh Sương tinh thanh phong lữ đái (6/6)", tbProp = {4, 1277, 1, 1, 0, 0}, nRate = 0.007000},
	[85] = {szName = "Mảnh Ma sát tàn dương ánh hyết giáp (1/6)", tbProp = {4, 1097, 1, 1, 0, 0}, nRate = 0.004000},
	[86] = {szName = "Mảnh Ma sát tàn dương ánh hyết giáp (2/6)", tbProp = {4, 1098, 1, 1, 0, 0}, nRate = 0.004000},
	[87] = {szName = "Mảnh Ma sát tàn dương ánh hyết giáp (3/6)", tbProp = {4, 1099, 1, 1, 0, 0}, nRate = 0.004000},
	[88] = {szName = "Mảnh Ma sát tàn dương ánh hyết giáp (4/6)", tbProp = {4, 1100, 1, 1, 0, 0}, nRate = 0.004000},
	[89] = {szName = "Mảnh Ma sát tàn dương ánh hyết giáp (5/6)", tbProp = {4, 1101, 1, 1, 0, 0}, nRate = 0.004000},
	[90] = {szName = "Mảnh Ma sát tàn dương ánh hyết giáp (6/6)", tbProp = {4, 1102, 1, 1, 0, 0}, nRate = 0.004000},
	[91] = {szName = "Mảnh Tứ Không Giáng Ma Giới đao (1/9) /9)", tbProp = {4, 585, 1, 1, 0, 0}, nRate = 0.030000},
	[92] = {szName = "Mảnh Tứ Không Giáng Ma Giới đao (2/9) /9)", tbProp = {4, 586, 1, 1, 0, 0}, nRate = 0.030000},
	[93] = {szName = "Mảnh Tứ Không Giáng Ma Giới đao (3/9) /9)", tbProp = {4, 587, 1, 1, 0, 0}, nRate = 0.030000},
	[94] = {szName = "Mảnh Tứ Không Giáng Ma Giới đao (4/9) /9)", tbProp = {4, 588, 1, 1, 0, 0}, nRate = 0.030000},
	[95] = {szName = "Mảnh Tứ Không Giáng Ma Giới đao (5/9) /9)", tbProp = {4, 589, 1, 1, 0, 0}, nRate = 0.030000},
	[96] = {szName = "Mảnh Tứ Không Giáng Ma Giới đao (6/9) /9)", tbProp = {4, 590, 1, 1, 0, 0}, nRate = 0.030000},
	[97] = {szName = "Mảnh Tứ Không Giáng Ma Giới đao (7/9) /9)", tbProp = {4, 591, 1, 1, 0, 0}, nRate = 0.030000},
	[98] = {szName = "Mảnh Tứ Không Giáng Ma Giới đao (8/9) /9)", tbProp = {4, 592, 1, 1, 0, 0}, nRate = 0.030000},
	[99] = {szName = "Mảnh Tứ Không Giáng Ma Giới đao (9/9) /9)", tbProp = {4, 593, 1, 1, 0, 0}, nRate = 0.030000},
	[100] = {szName = "Mảnh Phục Ma Tử Kim Côn (1/9) /9)", tbProp = {4, 576, 1, 1, 0, 0}, nRate = 0.020000},
	[101] = {szName = "Mảnh Phục Ma Tử Kim Côn (2/9) /9)", tbProp = {4, 577, 1, 1, 0, 0}, nRate = 0.020000},
	[102] = {szName = "Mảnh Phục Ma Tử Kim Côn (3/9) /9)", tbProp = {4, 578, 1, 1, 0, 0}, nRate = 0.020000},
	[103] = {szName = "Mảnh Phục Ma Tử Kim Côn (4/9) /9)", tbProp = {4, 579, 1, 1, 0, 0}, nRate = 0.020000},
	[104] = {szName = "Mảnh Phục Ma Tử Kim Côn (5/9) /9)", tbProp = {4, 580, 1, 1, 0, 0}, nRate = 0.020000},
	[105] = {szName = "Mảnh Phục Ma Tử Kim Côn (6/9) /9)", tbProp = {4, 581, 1, 1, 0, 0}, nRate = 0.020000},
	[106] = {szName = "Mảnh Phục Ma Tử Kim Côn (7/9) /9)", tbProp = {4, 582, 1, 1, 0, 0}, nRate = 0.020000},
	[107] = {szName = "Mảnh Phục Ma Tử Kim Côn (8/9) /9)", tbProp = {4, 583, 1, 1, 0, 0}, nRate = 0.020000},
	[108] = {szName = "Mảnh Phục Ma Tử Kim Côn (9/9) /9)", tbProp = {4, 584, 1, 1, 0, 0}, nRate = 0.020000},
	[109] = {szName = "Mảnh Hám thiên thừa long chiến ngoa (1/6)", tbProp = {4, 1031, 1, 1, 0, 0}, nRate = 0.040000},
	[110] = {szName = "Mảnh Hám thiên thừa long chiến ngoa (2/6)", tbProp = {4, 1032, 1, 1, 0, 0}, nRate = 0.040000},
	[111] = {szName = "Mảnh Hám thiên thừa long chiến ngoa (3/6)", tbProp = {4, 1033, 1, 1, 0, 0}, nRate = 0.040000},
	[112] = {szName = "Mảnh Hám thiên thừa long chiến ngoa (4/6)", tbProp = {4, 1034, 1, 1, 0, 0}, nRate = 0.040000},
	[113] = {szName = "Mảnh Hám thiên thừa long chiến ngoa (5/6)", tbProp = {4, 1035, 1, 1, 0, 0}, nRate = 0.040000},
	[114] = {szName = "Mảnh Hám thiên thừa long chiến ngoa (6/6)", tbProp = {4, 1036, 1, 1, 0, 0}, nRate = 0.040000},
	[115] = {szName = "Mảnh Minh ảo Tà Sát Độc Nhận (1/9) /9)", tbProp = {4, 648, 1, 1, 0, 0}, nRate = 0.020000},
	[116] = {szName = "Mảnh Minh ảo Tà Sát Độc Nhận (2/9) /9)", tbProp = {4, 649, 1, 1, 0, 0}, nRate = 0.020000},
	[117] = {szName = "Mảnh Minh ảo Tà Sát Độc Nhận (3/9) /9)", tbProp = {4, 650, 1, 1, 0, 0}, nRate = 0.020000},
	[118] = {szName = "Mảnh Minh ảo Tà Sát Độc Nhận (4/9) /9)", tbProp = {4, 651, 1, 1, 0, 0}, nRate = 0.020000},
	[119] = {szName = "Mảnh Minh ảo Tà Sát Độc Nhận (5/9) /9)", tbProp = {4, 652, 1, 1, 0, 0}, nRate = 0.020000},
	[120] = {szName = "Mảnh Minh ảo Tà Sát Độc Nhận (6/9) /9)", tbProp = {4, 653, 1, 1, 0, 0}, nRate = 0.020000},
	[121] = {szName = "Mảnh Minh ảo Tà Sát Độc Nhận (7/9) /9)", tbProp = {4, 654, 1, 1, 0, 0}, nRate = 0.020000},
	[122] = {szName = "Mảnh Minh ảo Tà Sát Độc Nhận (8/9) /9)", tbProp = {4, 655, 1, 1, 0, 0}, nRate = 0.020000},
	[123] = {szName = "Mảnh Minh ảo Tà Sát Độc Nhận (9/9) /9)", tbProp = {4, 656, 1, 1, 0, 0}, nRate = 0.020000},
	[124] = {szName = "Mảnh Hoa Vũ Mạn Thiên (1/9) /9)", tbProp = {4, 657, 1, 1, 0, 0}, nRate = 0.004000},
	[125] = {szName = "Mảnh Hoa Vũ Mạn Thiên (2/9) /9)", tbProp = {4, 658, 1, 1, 0, 0}, nRate = 0.004000},
	[126] = {szName = "Mảnh Hoa Vũ Mạn Thiên (3/9) /9)", tbProp = {4, 659, 1, 1, 0, 0}, nRate = 0.004000},
	[127] = {szName = "Mảnh Hoa Vũ Mạn Thiên (4/9) /9)", tbProp = {4, 660, 1, 1, 0, 0}, nRate = 0.004000},
	[128] = {szName = "Mảnh Hoa Vũ Mạn Thiên (5/9) /9)", tbProp = {4, 661, 1, 1, 0, 0}, nRate = 0.004000},
	[129] = {szName = "Mảnh Hoa Vũ Mạn Thiên (6/9) /9)", tbProp = {4, 662, 1, 1, 0, 0}, nRate = 0.004000},
	[130] = {szName = "Mảnh Hoa Vũ Mạn Thiên (7/9) /9)", tbProp = {4, 663, 1, 1, 0, 0}, nRate = 0.004000},
	[131] = {szName = "Mảnh Hoa Vũ Mạn Thiên (8/9) /9)", tbProp = {4, 664, 1, 1, 0, 0}, nRate = 0.004000},
	[132] = {szName = "Mảnh Hoa Vũ Mạn Thiên (9/9) /9)", tbProp = {4, 665, 1, 1, 0, 0}, nRate = 0.004000},
	[133] = {szName = "Mảnh Băng hàn đàn chỉ phi đao (1/9)", tbProp = {4, 980, 1, 1, 0, 0}, nRate = 0.030000},
	[134] = {szName = "Mảnh Băng hàn đàn chỉ phi đao (2/9)", tbProp = {4, 981, 1, 1, 0, 0}, nRate = 0.030000},
	[135] = {szName = "Mảnh Băng hàn đàn chỉ phi đao (3/9)", tbProp = {4, 982, 1, 1, 0, 0}, nRate = 0.030000},
	[136] = {szName = "Mảnh Băng hàn đàn chỉ phi đao (4/9)", tbProp = {4, 983, 1, 1, 0, 0}, nRate = 0.030000},
	[137] = {szName = "Mảnh Băng hàn đàn chỉ phi đao (5/9)", tbProp = {4, 984, 1, 1, 0, 0}, nRate = 0.030000},
	[138] = {szName = "Mảnh Băng hàn đàn chỉ phi đao (6/9)", tbProp = {4, 985, 1, 1, 0, 0}, nRate = 0.030000},
	[139] = {szName = "Mảnh Băng hàn đàn chỉ phi đao (7/9)", tbProp = {4, 986, 1, 1, 0, 0}, nRate = 0.030000},
	[140] = {szName = "Mảnh Băng hàn đàn chỉ phi đao (8/9)", tbProp = {4, 987, 1, 1, 0, 0}, nRate = 0.030000},
	[141] = {szName = "Mảnh Băng hàn đàn chỉ phi đao (9/9)", tbProp = {4, 988, 1, 1, 0, 0}, nRate = 0.030000},
	[142] = {szName = "Mảnh Phi Tinh Đoạt Hồn (1/9) /9)", tbProp = {4, 666, 1, 1, 0, 0}, nRate = 0.020000},
	[143] = {szName = "Mảnh Phi Tinh Đoạt Hồn (2/9) /9)", tbProp = {4, 667, 1, 1, 0, 0}, nRate = 0.020000},
	[144] = {szName = "Mảnh Phi Tinh Đoạt Hồn (3/9) /9)", tbProp = {4, 668, 1, 1, 0, 0}, nRate = 0.020000},
	[145] = {szName = "Mảnh Phi Tinh Đoạt Hồn (4/9) /9)", tbProp = {4, 669, 1, 1, 0, 0}, nRate = 0.020000},
	[146] = {szName = "Mảnh Phi Tinh Đoạt Hồn (5/9) /9)", tbProp = {4, 670, 1, 1, 0, 0}, nRate = 0.020000},
	[147] = {szName = "Mảnh Phi Tinh Đoạt Hồn (6/9) /9)", tbProp = {4, 671, 1, 1, 0, 0}, nRate = 0.020000},
	[148] = {szName = "Mảnh Phi Tinh Đoạt Hồn (7/9) /9)", tbProp = {4, 672, 1, 1, 0, 0}, nRate = 0.020000},
	[149] = {szName = "Mảnh Phi Tinh Đoạt Hồn (8/9) /9)", tbProp = {4, 673, 1, 1, 0, 0}, nRate = 0.020000},
	[150] = {szName = "Mảnh Phi Tinh Đoạt Hồn (9/9) /9)", tbProp = {4, 674, 1, 1, 0, 0}, nRate = 0.020000},
	[151] = {szName = "Mảnh Tẩy Tượng Ngọc Khấu (1/6) /6)", tbProp = {4, 801, 1, 1, 0, 0}, nRate = 0.020000},
	[152] = {szName = "Mảnh Tẩy Tượng Ngọc Khấu (2/6) /6)", tbProp = {4, 802, 1, 1, 0, 0}, nRate = 0.020000},
	[153] = {szName = "Mảnh Tẩy Tượng Ngọc Khấu (3/6) /6)", tbProp = {4, 803, 1, 1, 0, 0}, nRate = 0.020000},
	[154] = {szName = "Mảnh Tẩy Tượng Ngọc Khấu (4/6) /6)", tbProp = {4, 804, 1, 1, 0, 0}, nRate = 0.020000},
	[155] = {szName = "Mảnh Tẩy Tượng Ngọc Khấu (5/6) /6)", tbProp = {4, 805, 1, 1, 0, 0}, nRate = 0.020000},
	[156] = {szName = "Mảnh Tẩy Tượng Ngọc Khấu (6/6) /6)", tbProp = {4, 806, 1, 1, 0, 0}, nRate = 0.020000},
	[157] = {szName = "Mảnh Hồng Truy Nhuyễn Tháp Hài (1/6) /6)", tbProp = {4, 807, 1, 1, 0, 0}, nRate = 0.030000},
	[158] = {szName = "Mảnh Hồng Truy Nhuyễn Tháp Hài (2/6) /6)", tbProp = {4, 808, 1, 1, 0, 0}, nRate = 0.030000},
	[159] = {szName = "Mảnh Hồng Truy Nhuyễn Tháp Hài (3/6) /6)", tbProp = {4, 809, 1, 1, 0, 0}, nRate = 0.030000},
	[160] = {szName = "Mảnh Hồng Truy Nhuyễn Tháp Hài (4/6) /6)", tbProp = {4, 810, 1, 1, 0, 0}, nRate = 0.030000},
	[161] = {szName = "Mảnh Hồng Truy Nhuyễn Tháp Hài (5/6) /6)", tbProp = {4, 811, 1, 1, 0, 0}, nRate = 0.030000},
	[162] = {szName = "Mảnh Hồng Truy Nhuyễn Tháp Hài (6/6) /6)", tbProp = {4, 812, 1, 1, 0, 0}, nRate = 0.030000},
	[163] = {szName = "Mảnh Vô Gian ỷ Thiên Kiếm (1/9) /9)", tbProp = {4, 621, 1, 1, 0, 0}, nRate = 0.020000},
	[164] = {szName = "Mảnh Vô Gian ỷ Thiên Kiếm (2/9) /9)", tbProp = {4, 622, 1, 1, 0, 0}, nRate = 0.020000},
	[165] = {szName = "Mảnh Vô Gian ỷ Thiên Kiếm (3/9) /9)", tbProp = {4, 623, 1, 1, 0, 0}, nRate = 0.020000},
	[166] = {szName = "Mảnh Vô Gian ỷ Thiên Kiếm (4/9) /9)", tbProp = {4, 624, 1, 1, 0, 0}, nRate = 0.020000},
	[167] = {szName = "Mảnh Vô Gian ỷ Thiên Kiếm (5/9) /9)", tbProp = {4, 625, 1, 1, 0, 0}, nRate = 0.020000},
	[168] = {szName = "Mảnh Vô Gian ỷ Thiên Kiếm (6/9) /9)", tbProp = {4, 626, 1, 1, 0, 0}, nRate = 0.020000},
	[169] = {szName = "Mảnh Vô Gian ỷ Thiên Kiếm (7/9) /9)", tbProp = {4, 627, 1, 1, 0, 0}, nRate = 0.020000},
	[170] = {szName = "Mảnh Vô Gian ỷ Thiên Kiếm (8/9) /9)", tbProp = {4, 628, 1, 1, 0, 0}, nRate = 0.020000},
	[171] = {szName = "Mảnh Vô Gian ỷ Thiên Kiếm (9/9) /9)", tbProp = {4, 629, 1, 1, 0, 0}, nRate = 0.020000},
	[172] = {szName = "Mảnh Tê Hoàng Phụng Nghĩa Đao (1/9) /9)", tbProp = {4, 630, 1, 1, 0, 0}, nRate = 0.020000},
	[173] = {szName = "Mảnh Tê Hoàng Phụng Nghĩa Đao (2/9) /9)", tbProp = {4, 631, 1, 1, 0, 0}, nRate = 0.020000},
	[174] = {szName = "Mảnh Tê Hoàng Phụng Nghĩa Đao (3/9) /9)", tbProp = {4, 632, 1, 1, 0, 0}, nRate = 0.020000},
	[175] = {szName = "Mảnh Tê Hoàng Phụng Nghĩa Đao (4/9) /9)", tbProp = {4, 633, 1, 1, 0, 0}, nRate = 0.020000},
	[176] = {szName = "Mảnh Tê Hoàng Phụng Nghĩa Đao (5/9) /9)", tbProp = {4, 634, 1, 1, 0, 0}, nRate = 0.020000},
	[177] = {szName = "Mảnh Tê Hoàng Phụng Nghĩa Đao (6/9) /9)", tbProp = {4, 635, 1, 1, 0, 0}, nRate = 0.020000},
	[178] = {szName = "Mảnh Tê Hoàng Phụng Nghĩa Đao (7/9) /9)", tbProp = {4, 636, 1, 1, 0, 0}, nRate = 0.020000},
	[179] = {szName = "Mảnh Tê Hoàng Phụng Nghĩa Đao (8/9) /9)", tbProp = {4, 637, 1, 1, 0, 0}, nRate = 0.020000},
	[180] = {szName = "Mảnh Tê Hoàng Phụng Nghĩa Đao (9/9) /9)", tbProp = {4, 638, 1, 1, 0, 0}, nRate = 0.020000},
	[181] = {szName = "Mảnh Tê hoàng băng tung cẩm uyển (1/6)", tbProp = {4, 1055, 1, 1, 0, 0}, nRate = 0.030000},
	[182] = {szName = "Mảnh Tê hoàng băng tung cẩm uyển (2/6)", tbProp = {4, 1056, 1, 1, 0, 0}, nRate = 0.030000},
	[183] = {szName = "Mảnh Tê hoàng băng tung cẩm uyển (3/6)", tbProp = {4, 1057, 1, 1, 0, 0}, nRate = 0.030000},
	[184] = {szName = "Mảnh Tê hoàng băng tung cẩm uyển (4/6)", tbProp = {4, 1058, 1, 1, 0, 0}, nRate = 0.030000},
	[185] = {szName = "Mảnh Tê hoàng băng tung cẩm uyển (5/6)", tbProp = {4, 1059, 1, 1, 0, 0}, nRate = 0.030000},
	[186] = {szName = "Mảnh Tê hoàng băng tung cẩm uyển (6/6)", tbProp = {4, 1060, 1, 1, 0, 0}, nRate = 0.030000},
	[187] = {szName = "Mảnh U Minh Thương (1/9) /9)", tbProp = {4, 684, 1, 1, 0, 0}, nRate = 0.020000},
	[188] = {szName = "Mảnh U Minh Thương (2/9) /9)", tbProp = {4, 685, 1, 1, 0, 0}, nRate = 0.020000},
	[189] = {szName = "Mảnh U Minh Thương (3/9) /9)", tbProp = {4, 686, 1, 1, 0, 0}, nRate = 0.020000},
	[190] = {szName = "Mảnh U Minh Thương (4/9) /9)", tbProp = {4, 687, 1, 1, 0, 0}, nRate = 0.020000},
	[191] = {szName = "Mảnh U Minh Thương (5/9) /9)", tbProp = {4, 688, 1, 1, 0, 0}, nRate = 0.020000},
	[192] = {szName = "Mảnh U Minh Thương (6/9) /9)", tbProp = {4, 689, 1, 1, 0, 0}, nRate = 0.020000},
	[193] = {szName = "Mảnh U Minh Thương (7/9) /9)", tbProp = {4, 690, 1, 1, 0, 0}, nRate = 0.020000},
	[194] = {szName = "Mảnh U Minh Thương (8/9) /9)", tbProp = {4, 691, 1, 1, 0, 0}, nRate = 0.020000},
	[195] = {szName = "Mảnh U Minh Thương (9/9) /9)", tbProp = {4, 692, 1, 1, 0, 0}, nRate = 0.020000},
	[196] = {szName = "Mảnh Ma Thị Sơn Hải Phi Hồng Lý (1/6) /6)", tbProp = {4, 873, 1, 1, 0, 0}, nRate = 0.040000},
	[197] = {szName = "Mảnh Ma Thị Sơn Hải Phi Hồng Lý (1/6) /6)", tbProp = {4, 874, 1, 1, 0, 0}, nRate = 0.040000},
	[198] = {szName = "Mảnh Ma Thị Sơn Hải Phi Hồng Lý (1/6) /6)", tbProp = {4, 875, 1, 1, 0, 0}, nRate = 0.040000},
	[199] = {szName = "Mảnh Ma Thị Sơn Hải Phi Hồng Lý (1/6) /6)", tbProp = {4, 876, 1, 1, 0, 0}, nRate = 0.040000},
	[200] = {szName = "Mảnh Ma Thị Sơn Hải Phi Hồng Lý (1/6) /6)", tbProp = {4, 877, 1, 1, 0, 0}, nRate = 0.040000},
	[201] = {szName = "Mảnh Ma Thị Sơn Hải Phi Hồng Lý (1/6) /6)", tbProp = {4, 878, 1, 1, 0, 0}, nRate = 0.040000},
	[202] = {szName = "Mảnh Đồng Cừu Giáng Long Cái Y (1/6) /6)", tbProp = {4, 849, 1, 1, 0, 0}, nRate = 0.080000},
	[203] = {szName = "Mảnh Đồng Cừu Giáng Long Cái Y (2/6) /6)", tbProp = {4, 850, 1, 1, 0, 0}, nRate = 0.080000},
	[204] = {szName = "Mảnh Đồng Cừu Giáng Long Cái Y (3/6) /6)", tbProp = {4, 851, 1, 1, 0, 0}, nRate = 0.080000},
	[205] = {szName = "Mảnh Đồng Cừu Giáng Long Cái Y (4/6) /6)", tbProp = {4, 852, 1, 1, 0, 0}, nRate = 0.080000},
	[206] = {szName = "Mảnh Đồng Cừu Giáng Long Cái Y (5/6) /6)", tbProp = {4, 853, 1, 1, 0, 0}, nRate = 0.080000},
	[207] = {szName = "Mảnh Đồng Cừu Giáng Long Cái Y (6/6) /6)", tbProp = {4, 854, 1, 1, 0, 0}, nRate = 0.080000},
	[208] = {szName = "Mảnh Đồng Cừu Kháng Long Hộ Uyển (1/6) /6)", tbProp = {4, 855, 1, 1, 0, 0}, nRate = 0.020000},
	[209] = {szName = "Mảnh Đồng Cừu Kháng Long Hộ Uyển (2/6) /6)", tbProp = {4, 856, 1, 1, 0, 0}, nRate = 0.020000},
	[210] = {szName = "Mảnh Đồng Cừu Kháng Long Hộ Uyển (3/6) /6)", tbProp = {4, 857, 1, 1, 0, 0}, nRate = 0.020000},
	[211] = {szName = "Mảnh Đồng Cừu Kháng Long Hộ Uyển (4/6) /6)", tbProp = {4, 858, 1, 1, 0, 0}, nRate = 0.020000},
	[212] = {szName = "Mảnh Đồng Cừu Kháng Long Hộ Uyển (5/6) /6)", tbProp = {4, 859, 1, 1, 0, 0}, nRate = 0.020000},
	[213] = {szName = "Mảnh Đồng Cừu Kháng Long Hộ Uyển (6/6) /6)", tbProp = {4, 860, 1, 1, 0, 0}, nRate = 0.020000},
	[214] = {szName = "Mảnh Lục Ngọc Trượng (1/9) /9)", tbProp = {4, 675, 1, 1, 0, 0}, nRate = 0.020000},
	[215] = {szName = "Mảnh Lục Ngọc Trượng (2/9) /9)", tbProp = {4, 676, 1, 1, 0, 0}, nRate = 0.020000},
	[216] = {szName = "Mảnh Lục Ngọc Trượng (3/9) /9)", tbProp = {4, 677, 1, 1, 0, 0}, nRate = 0.020000},
	[217] = {szName = "Mảnh Lục Ngọc Trượng (4/9) /9)", tbProp = {4, 678, 1, 1, 0, 0}, nRate = 0.020000},
	[218] = {szName = "Mảnh Lục Ngọc Trượng (5/9) /9)", tbProp = {4, 679, 1, 1, 0, 0}, nRate = 0.020000},
	[219] = {szName = "Mảnh Lục Ngọc Trượng (6/9) /9)", tbProp = {4, 680, 1, 1, 0, 0}, nRate = 0.020000},
	[220] = {szName = "Mảnh Lục Ngọc Trượng (7/9) /9)", tbProp = {4, 681, 1, 1, 0, 0}, nRate = 0.020000},
	[221] = {szName = "Mảnh Lục Ngọc Trượng (8/9) /9)", tbProp = {4, 682, 1, 1, 0, 0}, nRate = 0.020000},
	[222] = {szName = "Mảnh Lục Ngọc Trượng (9/9) /9)", tbProp = {4, 683, 1, 1, 0, 0}, nRate = 0.020000},
	[223] = {szName = "Mảnh Hoàng Kim - Lôi Khung Hàn Tung Băng Bạch Quan(1/6)", tbProp = {4, 1004, 1, 1, 0, 0}, nRate = 0.005000},
	[224] = {szName = "Mảnh Hoàng Kim - Lôi Khung Hàn Tung Băng Bạch Quan(2/6)", tbProp = {4, 1005, 1, 1, 0, 0}, nRate = 0.005000},
	[225] = {szName = "Mảnh Hoàng Kim - Lôi Khung Hàn Tung Băng Bạch Quan(3/6)", tbProp = {4, 1006, 1, 1, 0, 0}, nRate = 0.005000},
	[226] = {szName = "Mảnh Hoàng Kim - Lôi Khung Hàn Tung Băng Bạch Quan(4/6)", tbProp = {4, 1007, 1, 1, 0, 0}, nRate = 0.005000},
	[227] = {szName = "Mảnh Hoàng Kim - Lôi Khung Hàn Tung Băng Bạch Quan(5/6)", tbProp = {4, 1008, 1, 1, 0, 0}, nRate = 0.005000},
	[228] = {szName = "Mảnh Hoàng Kim - Lôi Khung Hàn Tung Băng Bạch Quan(6/6)", tbProp = {4, 1009, 1, 1, 0, 0}, nRate = 0.005000},
	[229] = {szName = "Mảnh Thiên Niên Hàn Thiết (1/9) /9)", tbProp = {4, 702, 1, 1, 0, 0}, nRate = 0.020000},
	[230] = {szName = "Mảnh Thiên Niên Hàn Thiết (2/9) /9)", tbProp = {4, 703, 1, 1, 0, 0}, nRate = 0.020000},
	[231] = {szName = "Mảnh Thiên Niên Hàn Thiết (3/9) /9)", tbProp = {4, 704, 1, 1, 0, 0}, nRate = 0.020000},
	[232] = {szName = "Mảnh Thiên Niên Hàn Thiết (4/9) /9)", tbProp = {4, 705, 1, 1, 0, 0}, nRate = 0.020000},
	[233] = {szName = "Mảnh Thiên Niên Hàn Thiết (5/9) /9)", tbProp = {4, 706, 1, 1, 0, 0}, nRate = 0.020000},
	[234] = {szName = "Mảnh Thiên Niên Hàn Thiết (6/9) /9)", tbProp = {4, 707, 1, 1, 0, 0}, nRate = 0.020000},
	[235] = {szName = "Mảnh Thiên Niên Hàn Thiết (7/9) /9)", tbProp = {4, 708, 1, 1, 0, 0}, nRate = 0.020000},
	[236] = {szName = "Mảnh Thiên Niên Hàn Thiết (8/9) /9)", tbProp = {4, 709, 1, 1, 0, 0}, nRate = 0.020000},
	[237] = {szName = "Mảnh Thiên Niên Hàn Thiết (9/9) /9)", tbProp = {4, 710, 1, 1, 0, 0}, nRate = 0.020000},
	[238] = {szName = "Mảnh Chân Vũ Kiếm (1/9) /9)", tbProp = {4, 693, 1, 1, 0, 0}, nRate = 0.008000},
	[239] = {szName = "Mảnh Chân Vũ Kiếm (2/9) /9)", tbProp = {4, 694, 1, 1, 0, 0}, nRate = 0.008000},
	[240] = {szName = "Mảnh Chân Vũ Kiếm (3/9) /9)", tbProp = {4, 695, 1, 1, 0, 0}, nRate = 0.008000},
	[241] = {szName = "Mảnh Chân Vũ Kiếm (4/9) /9)", tbProp = {4, 696, 1, 1, 0, 0}, nRate = 0.008000},
	[242] = {szName = "Mảnh Chân Vũ Kiếm (5/9) /9)", tbProp = {4, 697, 1, 1, 0, 0}, nRate = 0.008000},
	[243] = {szName = "Mảnh Chân Vũ Kiếm (6/9) /9)", tbProp = {4, 698, 1, 1, 0, 0}, nRate = 0.008000},
	[244] = {szName = "Mảnh Chân Vũ Kiếm (7/9) /9)", tbProp = {4, 699, 1, 1, 0, 0}, nRate = 0.008000},
	[245] = {szName = "Mảnh Chân Vũ Kiếm (8/9) /9)", tbProp = {4, 700, 1, 1, 0, 0}, nRate = 0.008000},
	[246] = {szName = "Mảnh Chân Vũ Kiếm (9/9) /9)", tbProp = {4, 701, 1, 1, 0, 0}, nRate = 0.008000},
	[247] = {szName = "Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (1/6) /6)", tbProp = {4, 879, 1, 1, 0, 0}, nRate = 0.020000},
	[248] = {szName = "Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (2/6) /6)", tbProp = {4, 880, 1, 1, 0, 0}, nRate = 0.020000},
	[249] = {szName = "Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (3/6) /6)", tbProp = {4, 881, 1, 1, 0, 0}, nRate = 0.020000},
	[250] = {szName = "Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (4/6) /6)", tbProp = {4, 882, 1, 1, 0, 0}, nRate = 0.020000},
	[251] = {szName = "Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (5/6) /6)", tbProp = {4, 883, 1, 1, 0, 0}, nRate = 0.020000},
	[252] = {szName = "Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (6/6) /6)", tbProp = {4, 884, 1, 1, 0, 0}, nRate = 0.020000},

};

function main(nItemIdx)
	local n_item_date = tonumber(FormatTime2String("%Y%m%d%H%M",ITEM_GetExpiredTime(nItemIdx)));
	local n_cur_date = tonumber(GetLocalDate("%Y%m%d%H%M"));
	if n_cur_date > n_item_date then
		Msg2Player("Vật phẩm quá hạn sử dụng, tự động mất đi.")
		return 0;
	end
	
	local bRet, szFailMsg = tbBirthday0905:IsPlayerEligible();
	
	if bRet ~= 1 then
		Talk(2, "", szFailMsg, "Ngươi chưa đủ điều kiện để nhận vật phẩm này");
		return 1;
	end
	
	if CalcFreeItemCellCount() < 10 then
		Talk(1,"", format("Chỗ trống hành trang không đủ %d chỗ, hãy sắp xếp lại.", 10));
		return 1
	end
	
	if tbBirthday0905.tbTask:get_task(tbBirthday0905.tbTask.tsk_zhuhe_maxexp) == 0 or tbBirthday0905.tbTask:get_task(tbBirthday0905.tbTask.tsk_zhuhe_maxexp) == nil then
		tbBirthday0905.tbTask:add_zhuhe_maxexp();
	end	
	
	if (tbBirthday0905.tbTask:get_task(tbBirthday0905.tbTask.tsk_zhuhe_curexp) >= tbBirthday0905.tbTask:get_task(tbBirthday0905.tbTask.tsk_zhuhe_maxexp)) then
		Msg2Player("Đã nhận kinh nghiệm giới hạn cao nhất.");
		return 1;
	end
	
	local n_rand = random(1, 100);
	local n_sum = 0;
	local n_exp = 0;
	for i = 1, getn(tbBirthday0905.tbxinbanqi_addexp) do
		n_sum = n_sum + tbBirthday0905.tbxinbanqi_addexp[i][2];
		if (n_sum >= n_rand) then
			n_exp = tbBirthday0905.tbxinbanqi_addexp[i][1];
			break
		end
	end
	
	AddOwnExp(n_exp);
	tbBirthday0905.tbTask:add_task(tbBirthday0905.tbTask.tsk_zhuhe_curexp, floor(n_exp / tbBirthday0905.expbase));
	Msg2Player(format("Nhận được kinh nghiệm không cộng dồn %d.", n_exp ));
	
	 tbAwardTemplet:GiveAwardByList(%tbAward, "birthday_jieri zhuhe");
end
