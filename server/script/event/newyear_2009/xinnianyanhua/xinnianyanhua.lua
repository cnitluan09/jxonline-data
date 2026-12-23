Include("\\script\\lib\\string.lua");
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\event\\newyear_2009\\taskctrl.lua");
Include("\\script\\lib\\gb_taskfuncs.lua")

yanhua_gbtask	= "newyear0901";

tb_yanhua_specialreward	=
{
	{szName	= "Thần bí khoáng thạch", 		tbProp = {6, 1, 398, 1, 0, 0}},
	{szName = "Thần bí khoáng thạch", 		tbProp = {6, 1, 398, 1, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 6", 	tbProp = {6, 1, 147, 6, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 6", 	tbProp = {6, 1, 147, 6, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 6", 	tbProp = {6, 1, 147, 6, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 6", 	tbProp = {6, 1, 147, 6, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 6", 	tbProp = {6, 1, 147, 6, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 6", 	tbProp = {6, 1, 147, 6, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 6", 	tbProp = {6, 1, 147, 6, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 6",	tbProp = {6, 1, 147, 6, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 6", 	tbProp = {6, 1, 147, 6, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 6", 	tbProp = {6, 1, 147, 6, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 7", 	tbProp = {6, 1, 147, 7, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 7", 	tbProp = {6, 1, 147, 7, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 7", 	tbProp = {6, 1, 147, 7, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 7", 	tbProp = {6, 1, 147, 7, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 7", 	tbProp = {6, 1, 147, 7, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 8", 	tbProp = {6, 1, 147, 8, 0, 0}},
	{szName = "Huyền Tinh Khoáng Thạch cấp 8", 	tbProp = {6, 1, 147, 8, 0, 0}},
	{szName = "Võ Lâm Mật Tịch", 		tbProp = {6, 1, 26, 1, 0, 0}},
	{szName = "Võ Lâm Mật Tịch", 		tbProp = {6, 1, 26, 1, 0, 0}},
	{szName = "Tẩy Tủy Kinh", 		tbProp = {6, 1, 22, 1, 0, 0}},
	{szName = "Tẩy Tủy Kinh", 		tbProp = {6, 1, 22, 1, 0, 0}},
	{szName="An Bang Băng Tinh Thạch Hạng Liên",	nQuality=1,	tbProp={0, 164}},
	{szName="An Bang Kê Huyết Thạch Giới Chỉ ", nQuality=1, tbProp={0, 167}},
	{szName="An Bang Cúc Hoa Thạch Chỉ hoàn", nQuality=1, tbProp={0, 165}},
	{szName="An Bang Cúc Hoa Thạch Chỉ hoàn", nQuality=1, tbProp={0, 165}},
	{szName="Nhu Tình Cân Quốc Nghê Thường", 	nQuality=1, tbProp={0, 190}},
	{szName="Tử Thủy Tinh", 			tbProp={4, 239, 1, 1, 0, 0}},
	{szName="Tử Thủy Tinh", 			tbProp={4, 239, 1, 1, 0, 0}},
	{szName="Tử Thủy Tinh", 			tbProp={4, 239, 1, 1, 0, 0}},
	{szName="Tử Thủy Tinh", 			tbProp={4, 239, 1, 1, 0, 0}},
	{szName="Tử Thủy Tinh", 			tbProp={4, 239, 1, 1, 0, 0}},
	{szName="Lam Thủy Tinh", 			tbProp={4, 238, 1, 1, 0, 0}},
	{szName="Lam Thủy Tinh", 			tbProp={4, 238, 1, 1, 0, 0}},
	{szName="Lam Thủy Tinh", 			tbProp={4, 238, 1, 1, 0, 0}},
	{szName="Lam Thủy Tinh", 			tbProp={4, 238, 1, 1, 0, 0}},
	{szName="Lam Thủy Tinh", 			tbProp={4, 238, 1, 1, 0, 0}},
	{szName="Lục Thủy Tinh", 			tbProp={4, 240, 1, 1, 0, 0}},
	{szName="Lục Thủy Tinh", 			tbProp={4, 240, 1, 1, 0, 0}},
	{szName="Lục Thủy Tinh", 			tbProp={4, 240, 1, 1, 0, 0}},
	{szName="Lục Thủy Tinh", 			tbProp={4, 240, 1, 1, 0, 0}},
	{szName="Lục Thủy Tinh", 			tbProp={4, 240, 1, 1, 0, 0}},
	{nExp = 20000000},
	{nExp = 20000000},
	{nExp = 10000000},
	{nExp = 10000000},
	{nExp = 10000000},
	{nExp = 10000000},
	{nExp = 10000000},
	{nExp = 5000000},
	{nExp = 5000000},
	{nExp = 5000000},
	{nExp = 5000000},
	{nExp = 5000000},
	{nExp = 5000000},
	{nExp = 5000000},
	{nExp = 5000000},
	{nExp = 5000000},
	{nExp = 5000000},
};

tb_yanhua_randomaward	= tb_yanhua_specialreward;

function newyear0901_yanhua_dialogmain(nItemIndex, szDescLink)
	local n_dateD	= tonumber(GetLocalDate("%Y%m%d"));
	if (gb_GetTask(yanhua_gbtask, 1) ~= n_dateD) then
		gb_SetTask(yanhua_gbtask, 1, n_dateD);
		gb_SetTask(yanhua_gbtask, 2, 0);
		gb_SetTask(yanhua_gbtask, 3, 0);
		newyear0901_random_spaward();
	end
	
	nItemIndex = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	local tbTalk = {"<dec>"..szDescLink.."Trong thời gian hoạt động người chơi tặng ta 1 Phát Tài Hồng Bao thì sẽ có thể nhận được 1 Pháo Hoa đồng thời có cơ hội nhận được phần quà đặc biệt. Chú ý: mỗi ngày chỉ có thể sử dụng 1 Phát Tài Hồng Bao, những phần thưởng đặc biệt chỉ  nhận được sau 21:00.",
		"Tặng Phát Tài Hồng Bao/newyear0901_give_facaihongbao",
		"Nhận phần thưởng đặc biệt/newyear0901_get_specialaward",
		"Ta chỉ tiện đường đến chơi./OnCancel"};
	CreateTaskSay(tbTalk);
end

function newyear0901_give_facaihongbao()
	if (GetLevel() < 50 or GetExtPoint(0) < 1) then
		Say("Đại hiệp vẫn chưa đủ cấp 50 hoặc vẫn chưa nộp thẻ, vì vậy không thể tham gia hoạt động", 0);
		return
	end
	
	local n_dateD = tonumber(GetLocalDate("%Y%m%d"));
	if (GetTask(newyear0901_TSK_GetYanhuaDate) == n_dateD) then
		Say("Đại hiệp hôm nay đã nộp Phát Tài Hồng Bao và đã nhận qua Pháo Hoa Mừng Xuân rồi.", 0);
		return
	end
	
	local n_dateH	= tonumber(GetLocalDate("%H"));
	if (n_dateH >= 21) then
		Say("Thời gian nhận Pháo Hoa Mừng Xuân của hôm nay đã qua rồi, xin mời đợi ngày mai.", 0);
		return
	end
	
	if (CalcFreeItemCellCount() < 1) then
		Say("Hành trang của đại hiệp không đủ chỗ trống!",0);
		return
	end
	
	local nCount = CalcItemCount(3, 6, 1, 1893, -1); -- 返回 gdp道具的个数
	if (nCount <= 0) then
		Say("Trên hành trang đại hiệp vẫn chưa có Phát Tài Hồng Bao!", 0);
		return 
	end
	
	local bP = ConsumeItem(3, 1, 6, 1, 1893, -1); --  返回1扣除成功，返回0失败，nCount为指定扣除的数量 
	if (bP <= 0) then
		print("Trừ Phát Tài Hồng Bao thất bại!");
		return
	end
	
	local n_itemid = AddItem(6, 1, 1929, 1, 0, 0);
	ITEM_SetExpiredTime(n_itemid, 20090216);
	SyncItem(n_itemid);
	Say("Chúc mừng đại hiệp nhận được 1 Pháo Hoa Mừng Xuân.", 0);
	
	AddOwnExp(1000000);
	n_dateD	= tonumber(GetLocalDate("%Y%m%d"));
	SetTask(newyear0901_TSK_GetYanhuaDate, n_dateD);
	gb_SetTask(yanhua_gbtask, 2, gb_GetTask(yanhua_gbtask, 2) + 1);
end

function newyear0901_get_specialaward()
	local n_dateD	= tonumber(GetLocalDate("%Y%m%d"));
	local n_dateH	= tonumber(GetLocalDate("%H"));
	if (n_dateH < 21) then
		Say("Bây giờ không phải là thời gian nhận thưởng, xin mời hãy quay lại sau.", 0);
		return
	end
	
	if (GetTask(newyear0901_TSK_GetYanhuaDate) ~= n_dateD) then
		Say("Hôm nay đại hiệp vẫn chưa nộp Phát Tài Hồng Bao cho ta, nên sẽ không có cơ hội nhận thưởng.", 0);
		return
	end
	
	if (GetTask(newyear0901_TSK_GetSpAwardDate)	== n_dateD)	then
		Say("Đại hiệp đã tham dự lĩnh phần thưởng đặc biệt của hôm nay rồi.", 0);
		return
	end
	
	if (gb_GetTask(yanhua_gbtask, 3) >= 60) then
		Say("Phần quà đặc biệt hôm nay đã phát hết rồi, xin mời hãy chờ ngày mai.", 0);
		return
	end
	
	SetTask(newyear0901_TSK_GetSpAwardDate, n_dateD);
	local n_rd_value = random(gb_GetTask(yanhua_gbtask, 2));
	local tb_award = tb_yanhua_randomaward[gb_GetTask(yanhua_gbtask, 3) + 1];
	if (n_rd_value <= 60) then
		tbAwardTemplet:GiveAwardByList(tb_award, "newyear0901_yanhua_specialaward");
		gb_SetTask(yanhua_gbtask, 3, gb_GetTask(yanhua_gbtask, 3) + 1);
		if (tb_award.nExp) then
			Say(format("Đại hiệp thu được %d kinh nghiệm.", tb_award.nExp));
		else
			Say(format("Chúc mừng đại hiệp nhận được %s", tb_award.szName));
		end
	else
		Say("Thật đáng tiếc, đại hiệp đã không nhận được phần thưởng đặc biệt của ngày hôm nay, hãy cố gắng thêm nữa nhé!", 0);
	end
end

function newyear0901_random_spaward()
	local tb_award	= tb_yanhua_specialreward;
	local n_id1		= 0;
	local n_id2		= 0;
	local tb_tmp	= {};
	
	for i = 1, 100 do
		n_id1	= random(getn(tb_award));
		n_id2	= random(getn(tb_award));
		tb_tmp	= tb_award[n_id1];
		tb_award[n_id1] = tb_award[n_id2];
		tb_award[n_id2]	= tb_tmp;
	end
	
	tb_yanhua_randomaward	= tb_award;
end

function newyear0901_yanhua_IsActDate()
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	if (nDate < 20090116 or nDate > 20090215) then
		return 0;
	else
		return 1;
	end
end