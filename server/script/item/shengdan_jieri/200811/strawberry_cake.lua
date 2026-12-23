Include("\\script\\lib\\awardtemplet.lua");
Include("\\script\\item\\shengdan_jieri\\200811\\head.lua");

tb_strawberry_award	=
{
	{szName="Huyền tinh khoáng thạch cấp 3", 		tbProp={6, 1, 147, 3, 0, 0}, 	nRate = 3},
	{szName="Huyền Tinh Khoáng Thạch cấp 4", 		tbProp={6, 1, 147, 4, 0, 0},	nRate = 2},
	{szName="Huyền Tinh Khoáng Thạch cấp 5", 		tbProp={6, 1, 147, 5, 0, 0},	nRate = 0.8},
	{szName="Lệnh bài vinh dự Hàn thiết", 	tbProp={6, 1, 1257, 1, 0, 0},	nRate = 5},
	{szName="Lệnh bài vinh dự Thanh đồng",	tbProp={6, 1, 1256, 1, 0, 0}, 	nRate = 2},
	{szName="Lệnh bài vinh dự Bạch Ngân",	tbProp={6, 1, 1255, 1, 0, 0}, 	nRate = 0.8},
	{szName="Lệnh bài vinh dự Hoàng Kim", 	tbProp={6, 1, 1254, 1, 0, 0}, 	nRate = 0.05},
	{szName="Võ Lâm Mật Tịch", 		tbProp={6, 1, 26, 1, 0, 0},	 	nRate = 0.05},
	{szName="Tẩy Tủy Kinh", 			tbProp={6, 1, 22, 1, 0, 0}, 	nRate = 0.05},
	{szName="Bàn Nhược Tâm Kinh", 		tbProp={6, 1, 12, 1, 0, 0}, 	nRate = 1},
	{szName="Thiết La Hán", 			tbProp={6, 1, 23, 1, 0, 0}, 	nRate = 2},
	{szName="Thần bí Đại Hồng Bao", 		tbProp={6, 1, 402,1, 0, 0}, 	nRate = 6},
	{szName="Định Quốc Ô Sa Phát Quán", 	tbProp={0, 160},	nQuality = 1,	nRate = 0.006},
	{szName="Định Quốc Thanh Sa Trường Sam", 	tbProp={0, 159},	nQuality = 1,	nRate = 0.01},
	{szName="Định Quốc Ngân Tàm Yêu đái", 	tbProp={0, 163}, 	nQuality = 1,	nRate = 0.1},
	{szName="Định Quốc Xích Quyên Nhuyễn Ngoa",	tbProp={0, 161}, 	nQuality = 1,	nRate = 0.04},
	{szName="Định Quốc Tử Đằng Hộ uyển", 	tbProp={0, 162}, 	nQuality = 1,	nRate = 0.1},
	{szName="1 danh vọng", 			nRepute = 1, 		nRate = 30},
	{szName="2 danh vọng", 			nRepute = 2, 		nRate = 25},
	{szName="3 danh vọng", 			nRepute = 3, 		nRate = 19},
	{szName="10 danh vọng",			nRepute = 10, 		nRate = 2.494},
	{szName="50 danh vọng",		 	nRepute = 50, 		nRate = 0.5},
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
	
	if (50 + GetTask(christmas_getexp_taskid) <= GetTask(christmas_bingjing_taskid))	then
		SetTask(christmas_getexp_taskid, 50 + GetTask(christmas_getexp_taskid));
		AddOwnExp(500000);
		tbAwardTemplet:GiveAwardByList(tb_strawberry_award, "Hoạt động giáng sinh 2008_Bánh Kem Dâu");	
	else
		Say("Đại hiệp đã thu được kinh nghiệm cao nhất vì vậy không thể sử dụng thêm kem dâu nữa.", 0);
		return 1;
	end
end