Include("\\script\\lib\\alonelib.lua");
Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\activitysys\\npcfunlib.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\lib\\composelistclass.lua")
Include("\\script\\event\\jiefang_jieri\\201004\\triumph_drum\\npc.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua")
Include("\\script\\lib\\composeex.lua")
-- [stripped post-SHXT] Include("\\script\\vng_event\\doi_hanh_hiep_lenh\\exchangeitem.lua")
Include("\\script\\missions\\dragonboat\\npc\\dragonboat_main.lua")

function OnExit()
end;

function main()
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex);
	if NpcName2Replace then szNpcName = NpcName2Replace(szNpcName) end
	local tbDailog = DailogClass:new(szNpcName);
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex);
	
	EventSys:GetType("AddNpcOption"):OnEvent(szNpcName, tbDailog, nNpcIndex)
	
	
	tbDailog.szTitleMsg = "<npc>Nơi này tất cả đều là kỳ trân dị bảo, ngài mặc dù tùy ý lựa chọn!"..Note("hangrong_thanhthi")
	
	--Change request 04/06/2011, 制造白金装备- Modified by DinhHQ - 20110605
--	local w,x,y = GetWorldPos()
--	if w == 176 then
		tbDailog:AddOptEntry("Mua Mảnh Thiên Thạch Toái Phiến.", Sale, {171}); 
--	end
	--换取行侠令出错- modified by DinhHQ - 20110921
	--tbVng_Exchange_HHL:AddDialog(tbDailog)
	--tbDailog:AddOptEntry("Tham gia đua thuyền rồng", WantBuyBaoshi)
	--tbDailog:AddOptEntry("Liên quan đến thuyền rồng", dragonboat_main)
	--tbDailog:AddOptEntry("Mua hồi thiên tái tạo cẩm nang", WantBuyHuiTian)
	--tbDailog:AddOptEntry("Mua Tử Mãng Kim Bài", WantBuyJinpai)
	--tbDailog:AddOptEntry("Mua Kim Ô Kim Bài", WantBuyJinWuJinpai)
	--tbDailog:AddOptEntry("Đổi lấy Bảo Thạch", WantBuyBaoshi)
	
	--Change request 04/06/2011 - Modified by DinhHQ - 20110605
	--tbDailog:AddOptEntry("Để ta xem nào (cửa tiệm đồ cũ)", OpenSecondStore); 
	if tbTriumphDrum:CheckCondition_BuyDrum() == 1 then
		--tbDailog:AddOptEntry("Mua Trống Khải Hoàn",  tbTriumphDrum.NpcTalk,{tbTriumphDrum});  	
	end

	--Change request 04/06/2011 - Modified by DinhHQ - 20110605
	--tbDailog:AddOptEntry("Thoát ra", OnExit, {}); 	
	tbDailog:Show()
end;

function OpenSecondStore()
	--do return end	
	CreateStores();
	AddShop2Stores(178, "Cửa tiệm đồ cũ", 1, 100, "", 1);
	OpenStores();

end

function WantBuyHuiTian()
	--Change request 04/06/2011 - Modified by DinhHQ - 20110605
	local nPrice = 1
	local szTitle = format("Mua về ngày tái tạo cẩm nang cần phải có %s Hành Hiệp Lệnh",tostring(nPrice))
	local tbOpt = {}
	tinsert(tbOpt, {"Xác nhận", BuyHuiTian}) 
	tinsert(tbOpt, {"Thuận tiện đi ngang qua mà thôi"}) 
	CreateNewSayEx(szTitle, tbOpt);
end

function WantBuyJinpai()
	--Change request 04/06/2011 - Modified by DinhHQ - 20110605
	local nPrice = 100
	local szTitle = format("Mua tử mãng làm cần phải có %s Hành Hiệp Lệnh",tostring(nPrice))
	local tbOpt = {}
	tinsert(tbOpt, {"Xác nhận", BuyJinpai}) 
	tinsert(tbOpt, {"Thuận tiện đi ngang qua mà thôi"}) 
	CreateNewSayEx(szTitle, tbOpt);
end

function WantBuyJinWuJinpai()
	local nPrice = 400
	local szTitle = format("Mua kim ô làm cần phải có %s Hành Hiệp Lệnh , ngươi muốn xác định mua sao",tostring(nPrice))
	local tbOpt = {}
	tinsert(tbOpt, {"Xác nhận", BuyJinWuJinpai}) 
	tinsert(tbOpt, {"Thuận tiện đi ngang qua mà thôi"}) 
	CreateNewSayEx(szTitle, tbOpt);
end


function BuyHuiTian()
	local tbFormula = 
	{
		szName = "Hồi thiên tái tạo cẩm nang",
		--Change request 04/06/2011 - Modified by DinhHQ - 20110605
		tbMaterial = {{szName="Hành hiệp lệnh",tbProp={6,1,2566,1,0,0},nCount = 1,},},
		tbProduct = {szName="Hồi thiên tái tạo cẩm nang",tbProp={6,1,1781,1,0,0}, tbParam={60},},
		
		nWidth = 1,
		nHeight = 1,
		nFreeItemCellLimit = 1,
	}
	
	local p = tbActivityCompose:new(tbFormula, "xingxialin1huitian", INVENTORY_ROOM.room_giveitem)
	p:ComposeDailog()
end

function BuyJinpai()
	local tbFormula = 
	{
		szName = "Tử mãng kim bài",
		--Change request 04/06/2011 - Modified by DinhHQ - 20110605
		tbMaterial = {{szName="Hành hiệp lệnh",tbProp={6,1,2566,1,0,0},nCount = 100,},},
		tbProduct = {szName="Tữ Mãng Lệnh",tbProp={6,1,2350,1,0,0},},
		
		nWidth = 1,
		nHeight = 1,
		nFreeItemCellLimit = 0.02,
	}
	
	local p = tbActivityCompose:new(tbFormula, "xingxialin2zimangjinpai", INVENTORY_ROOM.room_giveitem)
	p:ComposeDailog()
end

function BuyJinWuJinpai()
	local tbFormula = 
	{
		szName = "Kim ô kim bài",
		tbMaterial = {{szName="Hành hiệp lệnh",tbProp={6,1,2566,1,0,0},nCount = 400,},},
		tbProduct = {szName="Kim ô kim bài",tbProp={6,1,2349,1,0,0},},
		
		nWidth = 1,
		nHeight = 1,
		nFreeItemCellLimit = 1,
	}
	
	local p = tbActivityCompose:new(tbFormula, "xingxialin3jinwujinpai", INVENTORY_ROOM.room_giveitem)
	p:ComposeDailog()
end


tbEquip2Item = tbActivityCompose:new()

function tbEquip2Item:CheckItem(tbItem ,nItemIndex)
	if IsMyItem(nItemIndex) ~= 1 then
		return
	end
	
	local tbRecItem = self:MakeItem(nItemIndex)
	local nExpiredTime = ITEM_GetExpiredTime(nItemIndex)
	local nLeftUsageTime = ITEM_GetLeftUsageTime(nItemIndex)
	if nExpiredTime ~= 0 or nLeftUsageTime ~= 4294967295 then
		return 
	end
	
	for k,v in tbItem do
		if k ~= "szName" and type(v) ~= "table" and v ~= -1 and tbRecItem[k] and v~= tbRecItem[k] then
			return
		elseif  k == "tbProp" and type(v) == "table" then
			local tbProp = tbRecItem[k]
			for k1,v1 in v do
				if type(v1) ~= "table" then
					if  k1 ~= "n" and v1 ~= -1 and tbProp[k1] and v1~= tbProp[k1] then
						return 
					end
				else
					if  k1 ~= "n" and v1 ~= -1 and tbProp[k1] and ( v1[1] > tbProp[k1] or tbProp[k1] > v1[2] )  then
						return 
					end
				end
			end
		end
	end		
	for key, value in tbItem do 
		if strfind(key, "Limit") and  type(value) == "function" then
			if value(tbItem, nItemIndex) ~= 1 then
				return
			end
		end
	end			
	return 1
end

function WantBuyBaoshi()
	local nPrice = 400
	local szTitle = format("Ngươi nghĩ đổi loại bảo thạch nào đây",tostring(nPrice))
	local tbOpt = {}
	local tbFormulaList = 
	{
		[1] = 
		{
			tbMaterial = 
			{
				{szName = "Trang bị Thanh Câu", tbProp = {0, {905,1134}}, nQuality = 1 },
			},
			tbProduct = {szName="Thanh câu thạch", tbProp={6, 1, 2710, 1, 0, 0}},
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02
		},
		[2] = 
		{
			tbMaterial = 
			{
				{szName = "Trang bị Vân Lộc", tbProp = {0, {1135,1364}}, nQuality = 1 },
			},
			tbProduct = {szName="Vân Lộc Thạch", tbProp={6, 1, 2711, 1, 0, 0}},
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02
		},
		[3] = 
		{
			tbMaterial = 
			{
				{szName = "Trang bị Thương Lang", tbProp = {0, {1365,1594}}, nQuality = 1 },
			},
			tbProduct = {szName="Thương Lang Thạch", tbProp={6, 1, 2712, 1, 0, 0}},
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02
		},
		[4] = 
		{
			tbMaterial = 
			{
				{szName = "Trang bị Huyền viên", tbProp = {0, {1595,1824}}, nQuality = 1 },
			},
			tbProduct = {szName="Huyền Viên Thạch", tbProp={6, 1, 2713, 1, 0, 0}},
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02
		},		
		[5] = 
		{
			tbMaterial = 
			{
				{szName = "Trang bị Từ Mãng", tbProp = {0, {1825,2054}}, nQuality = 1 },
			},
			tbProduct = {szName="Tử Mãng thạch", tbProp={6, 1, 3000, 1, 0, 0}},
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02
		},	
	}
		
	local tbOpt = {}
	local pEventType = EventSys:GetType("AddNpcOption")
	for i=1, getn(tbFormulaList) do
		local p = tbEquip2Item:new(tbFormulaList[i], "Equip2Stone", INVENTORY_ROOM.room_giveitem)
		local szOpt = format("Đạt được %s", tbFormulaList[i].tbProduct.szName)
		tinsert(tbOpt, {szOpt, p.ComposeGiveUI, {p}})
	end
	tinsert(tbOpt, {"Hủy bỏ"})
	CreateNewSayEx(szTitle, tbOpt);
end
