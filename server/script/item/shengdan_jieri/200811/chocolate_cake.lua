Include("\\script\\lib\\awardtemplet.lua");
Include("\\script\\item\\shengdan_jieri\\200811\\head.lua");

tb_chocolate_award	=
{
	{szName="1 danh vọng", 			nRepute = 1, 		nRate = 9.8545},
	{szName="2 danh vọng", 			nRepute = 2, 		nRate = 23},
	{szName="3 danh vọng", 			nRepute = 3, 		nRate = 25},
	{szName="10 danh vọng",			nRepute = 10, 		nRate = 8},
	{szName="50 danh vọng",		 	nRepute = 50, 		nRate = 1},
	{szName="Định Quốc Ô Sa Phát Quán", 	tbProp={0, 160},	nQuality = 1,	nRate = 0.006},
	{szName="Định Quốc Thanh Sa Trường Sam", 	tbProp={0, 159},	nQuality = 1,	nRate = 0.02},
	{szName="Định Quốc Ngân Tàm Yêu đái", 	tbProp={0, 163}, 	nQuality = 1,	nRate = 0.1},
	{szName="Định Quốc Xích Quyên Nhuyễn Ngoa",	tbProp={0, 161}, 	nQuality = 1,	nRate = 0.04},
	{szName="Định Quốc Tử Đằng Hộ uyển", 	tbProp={0, 162}, 	nQuality = 1,	nRate = 0.1},
	{szName="An Bang Băng Tinh Thạch Hạng Liên",	tbProp={0, 164},	nQuality = 1,	nRate = 0.005},
	{szName="An Bang Kê Huyết Thạch Giới Chỉ ",	tbProp={0, 167},	nQuality = 1,	nRate = 0.015},
	{szName="An Bang Cúc Hoa Thạch Chỉ hoàn",	tbProp={0, 165},	nQuality = 1,	nRate = 0.015},
	{szName="An Bang Điền Hoàng Thạch Ngọc Bội",	tbProp={0, 166},	nQuality = 1,	nRate = 0.02},
	{szName="Động Sát Phỉ Thúy Ngọc Hạng Khuyên",	tbProp={0, 146},	nQuality = 1,	nRate = 0.007},
	{szName="Động sát bạch kim tú phụng giới",	tbProp={0, 145},	nQuality = 1,	nRate = 0.007},
	{szName="Động sát bạch kim điêu long giới",	tbProp={0, 143},	nQuality = 1,	nRate = 0.007},
	{szName="Động sát bạch ngọc càn long bội",	tbProp={0, 144},	nQuality = 1,	nRate = 0.007},
	{szName="Huyền Tinh Khoáng Thạch cấp 6",					tbProp={6, 1, 147, 6, 0, 0},	nRate = 1},
	{szName="Huyền Tinh Khoáng Thạch cấp 7",					tbProp={6, 1, 147, 7, 0, 0},	nRate = 0.2},
	{szName="Huyền Tinh Khoáng Thạch cấp 8",					tbProp={6, 1, 147, 8, 0, 0},	nRate = 0.05},
	{szName="Tiểu Băng Tinh",						tbProp={6, 1, 1850, 1, 0, 0},	nRate = 0.07,	nExpiredTime = 20090111},
	{szName="Thần bí khoáng thạch",						tbProp={6, 1, 398, 1, 0, 0},	nRate = 0.002},
	{szName="Nến Trắng",						tbProp={6, 1, 1851, 1, 0, 0},	nRate = 6,	nExpiredTime = 20090111},
	{szName="Nến Xanh",						tbProp={6, 1, 1852, 1, 0, 0},	nRate = 3,	nExpiredTime = 20090111},
	{szName="Mảnh Đại Nhãn Thần Chùy (1/9) /9)",	tbProp={4, 594, 1, 1, 0, 0},	nRate = 0.0015},
	{szName="Mảnh Đại Nhãn Thần Chùy (3/9) /9)",	tbProp={4, 596, 1, 1, 0, 0},	nRate = 0.0015},
	{szName="Mảnh Đại Nhãn Thần Chùy (5/9) /9)",	tbProp={4, 598, 1, 1, 0, 0},	nRate = 0.0015},
	{szName="Mảnh Đại Nhãn Thần Chùy (6/9) /9)",	tbProp={4, 599, 1, 1, 0, 0},	nRate = 0.0015},
	{szName="Mảnh Đại Nhãn Thần Chùy (8/9) /9)",	tbProp={4, 601, 1, 1, 0, 0},	nRate = 0.0015},
	{szName="Mảnh Băng hàn đàn chỉ phi đao (2/9)",		tbProp={4, 981, 1, 1, 0, 0},	nRate = 0.005},
	{szName="Mảnh Băng hàn đàn chỉ phi đao (3/9)",		tbProp={4, 982, 1, 1, 0, 0},	nRate = 0.005},
	{szName="Mảnh Băng hàn đàn chỉ phi đao (4/9)",		tbProp={4, 983, 1, 1, 0, 0},	nRate = 0.005},
	{szName="Mảnh Băng hàn đàn chỉ phi đao (7/9)",		tbProp={4, 986, 1, 1, 0, 0},	nRate = 0.005},
	{szName="Mảnh Băng hàn đàn chỉ phi đao (9/9)",		tbProp={4, 988, 1, 1, 0, 0},	nRate = 0.005},
	{szName="Mảnh Tứ Không Giáng Ma Giới đao (1/9) /9)",		tbProp={4, 585, 1, 1, 0, 0},	nRate = 0.005},
	{szName="Mảnh Tứ Không Giáng Ma Giới đao (4/9) /9)",		tbProp={4, 588, 1, 1, 0, 0},	nRate = 0.005},
	{szName="Mảnh Tứ Không Giáng Ma Giới đao (6/9) /9)",		tbProp={4, 590, 1, 1, 0, 0},	nRate = 0.005},
	{szName="Mảnh Tứ Không Giáng Ma Giới đao (8/9) /9)",		tbProp={4, 592, 1, 1, 0, 0},	nRate = 0.005},
	{szName="Mảnh Tứ Không Giáng Ma Giới đao (9/9) /9)",		tbProp={4, 593, 1, 1, 0, 0},	nRate = 0.005},
	{szName="Mảnh U Minh Thương (2/9) /9)",	tbProp={4, 685, 1, 1, 0, 0},	nRate = 0.008},
	{szName="Mảnh U Minh Thương (3/9) /9)",	tbProp={4, 686, 1, 1, 0, 0},	nRate = 0.008},
	{szName="Mảnh U Minh Thương (5/9) /9)",	tbProp={4, 688, 1, 1, 0, 0},	nRate = 0.008},
	{szName="Mảnh U Minh Thương (6/9) /9)",	tbProp={4, 689, 1, 1, 0, 0},	nRate = 0.008},
	{szName="Mảnh U Minh Thương (9/9) /9)",	tbProp={4, 692, 1, 1, 0, 0},	nRate = 0.008},
	{szName="Mảnh Thiên Niên Hàn Thiết (3/9) /9)",		tbProp={4, 704, 1, 1, 0, 0},	nRate = 0.004},
	{szName="Mảnh Thiên Niên Hàn Thiết (4/9) /9)",		tbProp={4, 705, 1, 1, 0, 0},	nRate = 0.004},
	{szName="Mảnh Thiên Niên Hàn Thiết (5/9) /9)",		tbProp={4, 706, 1, 1, 0, 0},	nRate = 0.004},
	{szName="Mảnh Thiên Niên Hàn Thiết (7/9) /9)",		tbProp={4, 708, 1, 1, 0, 0},	nRate = 0.004},
	{szName="Mảnh Thiên Niên Hàn Thiết (9/9) /9)",		tbProp={4, 710, 1, 1, 0, 0},	nRate = 0.004},
	{szName="Mảnh Tẩy Tượng Ngọc Khấu (2/6) /6)",		tbProp={4, 802, 1, 1, 0, 0},	nRate = 0.005},
	{szName="Mảnh Tẩy Tượng Ngọc Khấu (4/6) /6)",		tbProp={4, 804, 1, 1, 0, 0},	nRate = 0.005},
	{szName="Mảnh Tẩy Tượng Ngọc Khấu (5/6) /6)",		tbProp={4, 805, 1, 1, 0, 0},	nRate = 0.005},
	{szName="Mảnh Tẩy Tượng Ngọc Khấu (6/6) /6)",		tbProp={4, 806, 1, 1, 0, 0},	nRate = 0.005},
	{szName="Mảnh Tê Hoàng Phụng Nghĩa Đao (1/9) /9)",		tbProp={4, 630, 1, 1, 0, 0},	nRate = 0.01},
	{szName="Mảnh Tê Hoàng Phụng Nghĩa Đao (3/9) /9)",		tbProp={4, 632, 1, 1, 0, 0},	nRate = 0.01},
	{szName="Mảnh Tê Hoàng Phụng Nghĩa Đao (4/9) /9)",		tbProp={4, 633, 1, 1, 0, 0},	nRate = 0.01},
	{szName="Mảnh Tê Hoàng Phụng Nghĩa Đao (6/9) /9)",		tbProp={4, 635, 1, 1, 0, 0},	nRate = 0.01},
	{szName="Mảnh U Lung Kim Xà Phát Đái (2/6) /6)",		tbProp={4, 826, 1, 1, 0, 0},	nRate = 0.007},
	{szName="Mảnh U Lung Kim Xà Phát Đái (3/6) /6)",		tbProp={4, 827, 1, 1, 0, 0},	nRate = 0.007},
	{szName="Mảnh U Lung Kim Xà Phát Đái (4/6) /6)",		tbProp={4, 828, 1, 1, 0, 0},	nRate = 0.007},
	{szName="Mảnh U Lung Kim Xà Phát Đái (6/6) /6)",		tbProp={4, 830, 1, 1, 0, 0},	nRate = 0.007},
	{szName="Mảnh Đồng Cừu Kháng Long Hộ Uyển (1/6) /6)",		tbProp={4, 855, 1, 1, 0, 0},	nRate = 0.003},
	{szName="Mảnh Đồng Cừu Kháng Long Hộ Uyển (2/6) /6)",		tbProp={4, 856, 1, 1, 0, 0},	nRate = 0.003},
	{szName="Mảnh Đồng Cừu Kháng Long Hộ Uyển (3/6) /6)",		tbProp={4, 857, 1, 1, 0, 0},	nRate = 0.003},
	{szName="Mảnh Đồng Cừu Kháng Long Hộ Uyển (5/6) /6)",		tbProp={4, 859, 1, 1, 0, 0},	nRate = 0.003},
	{szName="Mảnh Ngự Long Thiên Môn Thúc Yêu Hoàn (1/6)",	tbProp={4, 1152, 1, 1, 0, 0},	nRate = 0.007},
	{szName="Mảnh Ngự long thiên môn thúc yêu hoàn (3/6)",	tbProp={4, 1154, 1, 1, 0, 0},	nRate = 0.007},
	{szName="Mảnh Ngự Long Thiên Môn Thúc Yêu Hoàn (5/6)",	tbProp={4, 1156, 1, 1, 0, 0},	nRate = 0.007},
	{szName="Mảnh Ngự Long Thiên Môn Thúc Yêu Hoàn (6/6)",	tbProp={4, 1157, 1, 1, 0, 0},	nRate = 0.007},
	{szName="Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (1/6) /6)",	tbProp={4, 879, 1, 1, 0, 0},	nRate = 0.003},
	{szName="Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (2/6) /6)",	tbProp={4, 880, 1, 1, 0, 0},	nRate = 0.003},
	{szName="Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (4/6) /6)",	tbProp={4, 882, 1, 1, 0, 0},	nRate = 0.003},
	{szName="Lệnh bài vinh dự Hàn thiết", 				tbProp={6, 1, 1257, 1, 0, 0},	nRate = 10},
	{szName="Lệnh bài vinh dự Thanh đồng",				tbProp={6, 1, 1256, 1, 0, 0}, 	nRate = 1},
	{szName="Lệnh bài vinh dự Bạch Ngân",				tbProp={6, 1, 1255, 1, 0, 0}, 	nRate = 1},
	{szName="Lệnh bài vinh dự Hoàng Kim", 				tbProp={6, 1, 1254, 1, 0, 0}, 	nRate = 0.02},
	{szName="Võ Lâm Mật Tịch", 					tbProp={6, 1, 26, 1, 0, 0},	 	nRate = 0.1},
	{szName="Tẩy Tủy Kinh", 						tbProp={6, 1, 22, 1, 0, 0}, 	nRate = 0.1},
	{szName="Bàn Nhược Tâm Kinh", 					tbProp={6, 1, 12, 1, 0, 0}, 	nRate = 2},
	{szName="Thiết La Hán", 						tbProp={6, 1, 23, 1, 0, 0}, 	nRate = 5},
	{szName="Thần bí Đại Hồng Bao", 					tbProp={6, 1, 402,1, 0, 0}, 	nRate = 3},

};

function main(nItemIndex)
	christmas_resettask();
	if GetItemParam(nItemIndex, 1) ~= 0 and GetItemParam(nItemIndex, 1) <= tonumber(GetLocalDate("%Y%m%d")) then
		Talk(1,"", "Vật phẩm này đã hết hạn")
		return 0
	end
	if (CalcFreeItemCellCount() < 20) then
		Say("Hành trang của đại hiệp đã đầy!", 0);
		return 1;
	end
	if (100 + GetTask(christmas_getexp_taskid) <= GetTask(christmas_bingjing_taskid))	then
		SetTask(christmas_getexp_taskid, 100 + GetTask(christmas_getexp_taskid));
		AddOwnExp(1000000);
		tbAwardTemplet:GiveAwardByList(tb_chocolate_award, "Hoạt động giáng sinh 2008_Bánh Kem Socola");
	else
		Say("Đại hiệp đã đến giới hạn kinh nghiệm cao nhất, không thể tiếp tục sử dụng bánh kem nữa.", 0);
		return 1;
	end
end