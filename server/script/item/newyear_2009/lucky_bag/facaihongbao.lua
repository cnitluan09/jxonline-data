Include("\\script\\lib\\awardtemplet.lua");
Include("\\script\\item\\newyear_2009\\head.lua");

tb_facaihongbao_award	=
{
	{szName="1 danh vọng", 			nRepute = 1, 		nRate = 1},
	{szName="2 danh vọng", 			nRepute = 2, 		nRate = 2},
	{szName="3 danh vọng", 			nRepute = 3, 		nRate = 3},
	{szName="10 danh vọng",			nRepute = 10, 		nRate = 3.07},
	{szName="50 danh vọng",		 	nRepute = 50, 		nRate = 1},
	{szName="Định Quốc Ô Sa Phát Quán", 	tbProp={0, 160},	nQuality = 1,	nRate = 0.2},
	{szName="Định Quốc Thanh Sa Trường Sam", 	tbProp={0, 159},	nQuality = 1,	nRate = 0.5},
	{szName="Định Quốc Ngân Tàm Yêu đái", 	tbProp={0, 163}, 	nQuality = 1,	nRate = 1},
	{szName="Định Quốc Xích Quyên Nhuyễn Ngoa",	tbProp={0, 161}, 	nQuality = 1,	nRate = 0.8},
	{szName="Định Quốc Tử Đằng Hộ uyển", 	tbProp={0, 162}, 	nQuality = 1,	nRate = 1.5},
	{szName="An Bang Băng Tinh Thạch Hạng Liên",	tbProp={0, 164},	nQuality = 1,	nRate = 0.03},
	{szName="An Bang Kê Huyết Thạch Giới Chỉ ",	tbProp={0, 167},	nQuality = 1,	nRate = 0.08},
	{szName="An Bang Cúc Hoa Thạch Chỉ hoàn",	tbProp={0, 165},	nQuality = 1,	nRate = 0.08},
	{szName="An Bang Điền Hoàng Thạch Ngọc Bội",	tbProp={0, 166},	nQuality = 1,	nRate = 0.1},
	{szName="Động Sát Phỉ Thúy Ngọc Hạng Khuyên",	tbProp={0, 146},	nQuality = 1,	nRate = 0.05},
	{szName="Động sát bạch kim tú phụng giới",	tbProp={0, 145},	nQuality = 1,	nRate = 0.05},
	{szName="Động sát bạch kim điêu long giới",	tbProp={0, 143},	nQuality = 1,	nRate = 0.05},
	{szName="Động sát bạch ngọc càn long bội",	tbProp={0, 144},	nQuality = 1,	nRate = 0.05},
	{szName="Huyền Tinh Khoáng Thạch cấp 6",		tbProp={6, 1, 147, 6, 0, 0},		nRate = 8},
	{szName="Huyền Tinh Khoáng Thạch cấp 7",		tbProp={6, 1, 147, 7, 0, 0},		nRate = 2},
	{szName="Huyền Tinh Khoáng Thạch cấp 8",		tbProp={6, 1, 147, 8, 0, 0},		nRate = 0.5},
	{szName="Võ Lâm Mật Tịch", 		tbProp={6, 1, 26, 1, 0, 0},	 		nRate = 0.5},
	{szName="Tẩy Tủy Kinh", 			tbProp={6, 1, 22, 1, 0, 0}, 		nRate = 0.5},
	{szName="Thần bí khoáng thạch",			tbProp={6, 1, 398, 1, 0, 0},		nRate = 0.02},
	{szName="Nến Cát Tường",			tbProp={6, 1, 1915, 1, 0, 0},		nRate = 15,		nExpiredTime = newyear0901_lazhu_expiredtime},
	{szName="Nến Như ý",			tbProp={6, 1, 1916, 1, 0, 0},		nRate = 7,		nExpiredTime = newyear0901_lazhu_expiredtime},
	{szName="Mãng Cầu", 			tbProp={6, 1, 1886, 1, 0, 0},		nRate = 12, 	nExpiredTime = newyear0901_item_expiredtime},
	{szName="Dừa", 			tbProp={6, 1, 1887, 1, 0, 0},		nRate = 7, 		nExpiredTime = newyear0901_item_expiredtime},
	{szName="Đu Đủ", 			tbProp={6, 1, 1888, 1, 0, 0},		nRate = 7, 		nExpiredTime = newyear0901_item_expiredtime},
	{szName="Xoài", 			tbProp={6, 1, 1889, 1, 0, 0},		nRate = 7, 		nExpiredTime = newyear0901_item_expiredtime},
	{szName="Sung", 			tbProp={6, 1, 1890, 1, 0, 0},		nRate = 17,		nExpiredTime = newyear0901_item_expiredtime},
	{szName="Bánh chưng thượng hạng", 		tbProp={6, 1, 1894, 1, 0, 0},		nRate = 0.3,	nExpiredTime = newyear0901_item_expiredtime},
	{szName="Mảnh Đại Nhãn Thần Chùy (1/9) /9)",	tbProp={4, 594, 1, 1, 0, 0},	nRate = 0.01},
	{szName="Mảnh Đại Nhãn Thần Chùy (2/9) /9)",	tbProp={4, 595, 1, 1, 0, 0},	nRate = 0.01},
	{szName="Mảnh Đại Nhãn Thần Chùy (4/9) /9)",	tbProp={4, 597, 1, 1, 0, 0},	nRate = 0.01},
	{szName="Mảnh Đại Nhãn Thần Chùy (6/9) /9)",	tbProp={4, 599, 1, 1, 0, 0},	nRate = 0.01},
	{szName="Mảnh Đại Nhãn Thần Chùy (8/9) /9)",	tbProp={4, 601, 1, 1, 0, 0},	nRate = 0.01},
	{szName="Mảnh Băng hàn đàn chỉ phi đao (1/9)",		tbProp={4, 980, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh Băng hàn đàn chỉ phi đao (3/9)",		tbProp={4, 982, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh Băng hàn đàn chỉ phi đao (4/9)",		tbProp={4, 983, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh Băng hàn đàn chỉ phi đao (7/9)",		tbProp={4, 986, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh Băng hàn đàn chỉ phi đao (8/9)",		tbProp={4, 987, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh Tứ Không Giáng Ma Giới đao (1/9) /9)",		tbProp={4, 585, 1, 1, 0, 0},	nRate = 0.03},
	{szName="Mảnh Tứ Không Giáng Ma Giới đao (4/9) /9)",		tbProp={4, 588, 1, 1, 0, 0},	nRate = 0.03},
	{szName="Mảnh Tứ Không Giáng Ma Giới đao (5/9) /9)",		tbProp={4, 589, 1, 1, 0, 0},	nRate = 0.03},
	{szName="Mảnh Tứ Không Giáng Ma Giới đao (7/9) /9)",		tbProp={4, 591, 1, 1, 0, 0},	nRate = 0.03},
	{szName="Mảnh Tứ Không Giáng Ma Giới đao (9/9) /9)",		tbProp={4, 593, 1, 1, 0, 0},	nRate = 0.03},
	{szName="Mảnh U Minh Thương (1/9) /9)",	tbProp={4, 684, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh U Minh Thương (3/9) /9)",	tbProp={4, 686, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh U Minh Thương (5/9) /9)",	tbProp={4, 688, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh U Minh Thương (6/9) /9)",	tbProp={4, 689, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh U Minh Thương (8/9) /9)",	tbProp={4, 691, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh Thiên Niên Hàn Thiết (1/9) /9)",		tbProp={4, 702, 1, 1, 0, 0},	nRate = 0.03},
	{szName="Mảnh Thiên Niên Hàn Thiết (4/9) /9)",		tbProp={4, 705, 1, 1, 0, 0},	nRate = 0.03},
	{szName="Mảnh Thiên Niên Hàn Thiết (5/9) /9)",		tbProp={4, 706, 1, 1, 0, 0},	nRate = 0.03},
	{szName="Mảnh Thiên Niên Hàn Thiết (7/9) /9)",		tbProp={4, 708, 1, 1, 0, 0},	nRate = 0.03},
	{szName="Mảnh Thiên Niên Hàn Thiết (8/9) /9)",		tbProp={4, 709, 1, 1, 0, 0},	nRate = 0.03},
	{szName="Mảnh Tẩy Tượng Ngọc Khấu (2/6) /6)",		tbProp={4, 802, 1, 1, 0, 0},	nRate = 0.04},
	{szName="Mảnh Tẩy Tượng Ngọc Khấu (3/6) /6)",		tbProp={4, 803, 1, 1, 0, 0},	nRate = 0.04},
	{szName="Mảnh Tẩy Tượng Ngọc Khấu (4/6) /6)",		tbProp={4, 804, 1, 1, 0, 0},	nRate = 0.04},
	{szName="Mảnh Tẩy Tượng Ngọc Khấu (5/6) /6)",		tbProp={4, 805, 1, 1, 0, 0},	nRate = 0.04},
	{szName="Mảnh Tê Hoàng Phụng Nghĩa Đao (2/9) /9)",		tbProp={4, 631, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh Tê Hoàng Phụng Nghĩa Đao (5/9) /9)",		tbProp={4, 634, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh Tê Hoàng Phụng Nghĩa Đao (7/9) /9)",		tbProp={4, 636, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh Tê Hoàng Phụng Nghĩa Đao (8/9) /9)",		tbProp={4, 637, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh Tê Hoàng Phụng Nghĩa Đao (9/9) /9)",		tbProp={4, 638, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh U Lung Kim Xà Phát Đái (1/6) /6)",		tbProp={4, 825, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh U Lung Kim Xà Phát Đái (2/6) /6)",		tbProp={4, 826, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh U Lung Kim Xà Phát Đái (4/6) /6)",		tbProp={4, 828, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh U Lung Kim Xà Phát Đái (6/6) /6)",		tbProp={4, 830, 1, 1, 0, 0},	nRate = 0.05},
	{szName="Mảnh Đồng Cừu Kháng Long Hộ Uyển (2/6) /6)",		tbProp={4, 856, 1, 1, 0, 0},	nRate = 0.02},
	{szName="Mảnh Đồng Cừu Kháng Long Hộ Uyển (3/6) /6)",		tbProp={4, 857, 1, 1, 0, 0},	nRate = 0.02},
	{szName="Mảnh Đồng Cừu Kháng Long Hộ Uyển (4/6) /6)",		tbProp={4, 858, 1, 1, 0, 0},	nRate = 0.02},
	{szName="Mảnh Đồng Cừu Kháng Long Hộ Uyển (5/6) /6)",		tbProp={4, 859, 1, 1, 0, 0},	nRate = 0.02},
	{szName="Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (1/6) /6)",	tbProp={4, 879, 1, 1, 0, 0},	nRate = 0.02},
	{szName="Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (2/6) /6)",	tbProp={4, 880, 1, 1, 0, 0},	nRate = 0.02},
	{szName="Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (4/6) /6)",	tbProp={4, 882, 1, 1, 0, 0},	nRate = 0.02},
	{szName="Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (6/6) /6)",	tbProp={4, 884, 1, 1, 0, 0},	nRate = 0.02},
};


tb_tree_itemid	=
{
	[1]	= 1917,
	[2]	= 1918,
};

tb_openhongbao_mapid	=
{
	[11]	= 1,
	[1] 	= 1,
	[37] 	= 1,
	[176] 	= 1,
	[162] 	= 1,
	[78] 	= 1,
	[80] 	= 1,
	[174] 	= 1,
	[121] 	= 1,
	[153] 	= 1,
	[101] 	= 1,
	[99] 	= 1,
	[100] 	= 1,
	[20]	= 1,
	[53] 	= 1,
	[54] 	= 1,
	[175] 	= 1,
	[55] 	= 1,
};

function main()
	newyear0901_resettask();
	
	local ndate = tonumber(GetLocalDate("%Y%m%d"));
	if (ndate >= newyear0901_lazhu_expiredtime) then
		Msg2Player("Vật phẩm này đã quá hạn.");
		return 0;
	end
	
	if (GetLevel() < 50 or GetExtPoint(0) < 1) then
		Say("Đại hiệp vẫn chưa đủ cấp 50 hoặc vẫn chưa nạp thẻ, vì vậy không thể sử dụng Phát Tài Hồng Bao.", 0);
		return 1;
	end
	
	local subworld, x, y	= GetWorldPos();
	if (tb_openhongbao_mapid[subworld] == nil) then
		Say("Phát tài hồng bao chỉ sử dụng được ở thành thị và thôn trấn.", 0);
		return 1;
	end
	
	if (CalcFreeItemCellCount() < 20) then
		Say("Hành trang của đại hiệp không đủ, xin hãy để trống 20 ô nhé!", 0);
		return 1;
	end
	
	if (300 + GetTask(newyear0901_TSK_GetExp_Hongbao) <= GetTask(newyear0901_TSK_GetExpUpLimit))	then
		SetTask(newyear0901_TSK_GetExp_Hongbao, 300 + GetTask(newyear0901_TSK_GetExp_Hongbao));
		AddOwnExp(3000000);
		tbAwardTemplet:GiveAwardByList(tb_facaihongbao_award, "Phát Tài Hồng Bao");
		
		
    	subworld = SubWorldID2Idx(subworld);
    	local n_tree_idx		= random(1, 2);
    	local n_itemid 			= tb_tree_itemid[n_tree_idx];
    	local nItemIdx 			= DropItem(subworld, x * 32, y * 32, -1, 6, 1, n_itemid, 1, 0, 0, 0);
	else
		Say("Đại hiệp đã đạt đến giới hạn kinh nghiệm cao nhất, vì vậy không thể sử dụng Phát Tài Hồng Bao.", 0);
		return 1;
	end
end
