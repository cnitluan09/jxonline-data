-- 文件名　：xmas2007_itemsnowman.lua
-- 创建者　：zhongchaolong
-- 创建时间：2007-12-01 16:05:50

IncludeLib("NPCINFO")
IncludeLib("TASKSYS")
Include("\\script\\global\\forbidmap.lua");
Include("\\script\\event\\xmas07_makesnowman\\head.lua")
Include("\\script\\lib\\pay.lua")

xmas2007_SnowManItem_forbitmap = {44, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 326, 327, 328, 329, 330, 331, 334, 335, 337, 338, 339, 344, 345, 346, 347, 348, 349, 350, 351, 352, 353, 354, 355, 356, 357, 358, 359, 360, 361, 362, 363, 364, 365, 366, 367, 368, 369, 370, 371, 372, 373, 374}

xmas2007_tbSnowManBoss = 
{
	--[物品PID] = {名称,bossID}
	[1634] = {szName = "Hoàng Tuyết Nhân", nBossId = 1329},
	[1635] = {szName = "Tử Tuyết Nhân", nBossId = 1330},
	[1636] = {szName = "Lục Tuyết Nhân", nBossId = 1331},
}
xmas2007_SnowManItem_tbItemList = 
{
	--[物品PID] = {名称,物品prop，概率%}
	[1634] = {
		{"Tử Thủy Tinh",{4,238,1,1,0,0},6.00},
		{"Lục Thủy Tinh",{4,239,1,1,0,0},5.00},
		{"Lam Thủy Tinh",{4,240,1,1,0,0},5.00},
		{"Tiên Thảo Lộ đặc biệt",{6,1,1181,1,0,0},5.00},
		{"Tiên Thảo Lộ ",{6,1,71,1,0,0},10.00},
		{"Phúc Duyên Lộ (Đại) ",{6,1,124,1,0,0},30.00},
		{"Tinh Hồng Bảo Thạch",{4,353,1,1,0,0},5.60},
		{"An bang băng tinh thạch hạng liên",{0,164},0.01},
		{"An bang kê huyết thạch giới chỉ",{0,167},0.02},
		{"An bang cúc hoa thạch chỉ hoàn",{0,165},0.02},
		{"An bang điền hoàng thạch ngọc bội",{0,166},0.05},
		{"Định quốc ô sa phát quán",{0,160},0.06},
		{"Định quốc thanh sa trường sam",{0,159},0.06},
		{"Định quốc ngân tàm yêu đái",{0,163},0.06},
		{"Định quốc xích quyên nhuyễn ngoa",{0,161},0.06},
		{"Định quốc tử đằng hộ uyển",{0,162},0.06},
		{"Hoa Tuyết ",{6,0,1013,1,0,0},8.25},
		{"Quà màu Xanh",{6,0,1012,1,0,0},8.25},
		{"Hoa hồng",{6,0,20,1,0,0},8.25},
		{"Mặt nạ - Tuần Lộc",{0,11,405,1,0,0},0.60},
		{"Mặt nạ - Ông Già Nôel (Hồng phấn) ",{0,11,398,1,0,0},0.45},
		{"Mặt nạ - Ông Già Nôel (xanh) ",{0,11,397,1,0,0},0.45},
		{"Mặt nạ - Ông Già Nôel (trắng) ",{0,11,399,1,0,0},0.45},
		{"Mặt nạ - Ông Già Nôel (vàng) ",{0,11,400,1,0,0},0.45},
		{"Mặt nạ - Ông Già Nôel (đỏ) ",{0,11,394,1,0,0},0.45},
		{"Mặt nạ - Thiên Sứ Giáng Sinh (đỏ) ",{0,11,395,1,0,0},0.45},
		{"Mặt nạ - Thiên Sứ Giáng Sinh (xanh) ",{0,11,401,1,0,0},0.45},
		{"Mặt nạ - Thiên Sứ Giáng Sinh (trắng) ",{0,11,403,1,0,0},0.45},
		{"Mặt nạ - Thiên Sứ Giáng Sinh (vàng) ",{0,11,404,1,0,0},0.45},
		{"Mặt nạ - Thiên Sứ Giáng Sinh (Hồng phấn) ",{0,11,402,1,0,0},0.45},
		{"Mặt nạ - Tinh Linh (đỏ) ",{0,11,423,1,0,0},0.45},
		{"Mặt nạ - Tinh Linh (Lục) ",{0,11,396,1,0,0},0.45},
		{"Mặt nạ - Tinh Linh (vàng) ",{0,11,424,1,0,0},0.45},
		{"Mặt nạ - Tinh Linh (tím) ",{0,11,422,1,0,0},0.45},
		{"Mặt nạ Hoàng Tuyết Nhân",{0,11,425,1,0,0},0.45},
		{"Mặt nạ Tử Tuyết Nhân",{0,11,426,1,0,0},0.45},
		{"Mặt nạ Lục Tuyết Nhân",{0,11,427,1,0,0},0.45},
	},
	[1636] =
	{
		{"Tiên Thảo Lộ đặc biệt",{6,1,1181,1,0,0},0.50},
		{"Tiên Thảo Lộ ",{6,1,71,1,0,0},9.50},
		{"Bách Quả Lộ ",{6,1,73,1,0,0},10.00},
		{"Thiên sơn  Bảo Lộ ",{6,1,72,1,0,0},10.00},
		{"Phúc Duyên Lộ (Đại) ",{6,1,124,1,0,0},5.00},
		{"Phúc Duyên Lộ (Trung) ",{6,1,123,1,0,0},10.00},
		{"Quế Hoa Tửu",{6,1,125,1,0,0},5.00},
		{"Mặt nạ - Tuần Lộc",{0,11,405,1,0,0},12.50},
		{"Hoa Tuyết ",{6,0,1013,1,0,0},12.50},
		{"Quà màu Xanh",{6,0,1012,1,0,0},8.25},
		{"Hoa hồng",{6,0,20,1,0,0},12.50},
	}
}
function main(nItemIndex)
	local _, _, PID			= GetItemProp(nItemIndex);
	local szItemName		= GetItemName(nItemIndex);
	local tbSnowManBossInfo	= xmas2007_tbSnowManBoss[PID];
	local nCurExp			= GetTask(xmas2007_SnowManItem_TSK_ExpLimit);
	local nExp				= 1000000
	local nTotalRate		= 100000;
	local nRate				= floor(nTotalRate*5/100)
	if xmas07_makeSnowMan_isUsePeriod() == 0 then
		Msg2Player("Vật phẩm đã quá hạn sử dụng, sẽ bị mất đi.")
		return 0
	end
	if xmas2007_SnowManItem_CheckForbitMap() == 1 then
		return 1
	end
	if IsCharged() == 0 or GetLevel() < 50 then
		Msg2Player("Người chơi cấp 50 trở lên đã nạp thể mới có thể sử dụng vật phẩm này.")
		return 1;
	end
	if nCurExp >= xmas2007_SnowManItem_ExpMax then
		Msg2Player("Sử dụng người Tuyết đã vượt giới hạn điểm kinh nghiệm, không thể sử dụng nữa.")
		return 1;
	else
		AddOwnExp(nExp);
		SetTask(xmas2007_SnowManItem_TSK_ExpLimit,nCurExp+nExp);
	end
	
	
	WriteLog(format("[%s]\t%s\tName:%s\tAccount:%s\tUse a %s.",xmas07_makeSnowMan_ActName,
            GetLocalDate("%Y-%m-%d %H:%M"),GetName(), GetAccount(),szItemName ))
	if random(1,nTotalRate) <= nRate then
		local W,X,Y=GetWorldPos()
		local nSeries = random(0,4)
		AddNpcEx(tbSnowManBossInfo.nBossId, 90, nSeries, SubWorld, X*32, Y*32,1, tbSnowManBossInfo.szName, 2)
		
		WriteLog(format("[%s]\t%s\tName:%s\tAccount:%s\tcall a boss %s.",xmas07_makeSnowMan_ActName,
            GetLocalDate("%Y-%m-%d %H:%M"),GetName(), GetAccount(),szItemName ))
	end
	xmas2007_SnowManItem_GiveRandomItem(xmas2007_SnowManItem_tbItemList[PID])
	return 0;
end



function xmas2007_SnowManItem_CheckForbitMap()
	local W,X,Y=GetWorldPos()
	local nMapId = W;
	local i;
	if ( GetFightState() == 0 ) then	--非战斗区禁用
		Msg2Player("Không ở trong trạng thái chiến đấu thì không thể sử dụng");
		return 1
	end
	for i = 249, 318 do	--洗髓岛山洞
		if ( i == nMapId ) then
			Msg2Player("Nơi đây không thể sử dụng vật phẩm này ");
			return 1
		end
	end	
	for i = 375, 415 do	--新增宋金战场地图 送信任务地图 比武大会地图
		if ( i == nMapId ) then
			Msg2Player("Nơi đây không thể sử dụng vật phẩm này ");
			return 1
		end
	end	

	for i = 1, getn( xmas2007_SnowManItem_forbitmap ) do		--特殊地图禁用
		if( xmas2007_SnowManItem_forbitmap[i] == nMapId ) then
			Msg2Player("Nơi đây không thể sử dụng vật phẩm này ");
			return 1
		end
	end
	
	if (CheckAllMaps(nMapId) == 1) then
		Msg2Player("Triệu hồi lệnh bài không thể sử dụng tại khu vực đặc thù này.");
		return 1
	end
	return 0		
end