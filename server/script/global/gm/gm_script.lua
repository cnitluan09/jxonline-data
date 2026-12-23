IL("TITLE");
IncludeLib("ITEM");
IncludeLib("TIMER");
IncludeLib("FILESYS");
IncludeLib("SETTING");
Include("\\script\\lib\\common.lua");
Include("\\script\\dailogsys\\dailogsay.lua");
Include("\\script\\gm_tool\\dispose_item.lua");

Include("\\script\\global\\gm\\gm_lib.lua");
Include("\\script\\global\\gm\\gm_help.lua");

--Include("\\script\\global\\general\\thunghiem\\main.lua")

tbAloneScript = {};
function main()
	dofile("script/global/gm/gm_script.lua")
	tbAloneScript:DialogMain()
	return 1;
end
function tbAloneScript:main()
	dofile("script/global/gm/gm_script.lua")
	tbAloneScript:DialogMain()
	return 1;
end
 --Trước khi sử dụng được chức năng GM, người chơi phải nhập mật khẩu
function tbAloneScript:GMPassword()
	local nResult, nIdx = self:CheckGameMaster()
	if (nResult == 0) then
		Talk(1, "", "Bạn không phải là <color=red>GM<color>, không thể sử dụng vật phẩm này");
	return 0 end
	if (GetLevel() < 0) then
		Talk(1, "", "Để sử dụng được toàn bộ chức năng bên trong, vui lòng nâng lên <color=red>cấp 200<color> rồi hãy sử dụng đến nó");
	return 0 end

	local szName = GetName();
	local szAccount = GetAccount();
	local nIsLogin = GetTaskTemp(TASKTEMP_LOGIN_LBGM);
	if (nIsLogin == 1) then
		self:DialogMain();
	return 1 end
	
	g_AskClientStringEx("", 1, 50, "Nhập mật khẩu:", {self.EnterGMPassword, {self, nIdx, szAccount, szName}})
end

function tbAloneScript:EnterGMPassword(nIdx, szAccount, szName, szPassword)
	if (TAB_LIST_GAMEMASTER[nIdx]["Password"] ~= szPassword) then
		Talk(1, "", "Mật khẩu không đúng, vui lòng kiểm tra lại!");
	return 0 end
	self:DialogMain();
	SetTaskTemp(TASKTEMP_LOGIN_LBGM, 1)
	Msg2Player("Bạn đã nhập mật khẩu đúng, đăng nhập thành công! Bây giờ có thể sử dụng được chức năng dành cho GM.")
end

function tbAloneScript:DialogMain()
	dofile("\\script\\global\\gm\\gm_script.lua")
	local szTitle = format("Chào mừng <color=red>GM<color> tham gia máy chủ <color=green>PYTA Gaming<color>! Đây là lệnh bài hỗ trợ dành cho GM để quản lý, điều hành máy chủ của mình.");
	local tbOption = {};
		tinsert(tbOption, {"Quản lý toàn bộ Máy Chủ", self.ManagePlayerSystem, {self}})
	if (GetSkillState(733) == -1) then
		tinsert(tbOption, {"Bật tính năng Tàng Hình", self.GMHide, {self}})
	else
		tinsert(tbOption, {"Tắt tính năng Tàng Hình", self.GMShow, {self}})
	end
	if (IsOwnFeatureChanged() == 0) then
		tinsert(tbOption, {"Biến thành hình dáng GM", self.ChangeMask, {self}})
	else
		tinsert(tbOption, {"Trở lại hình dáng ban đầu", self.RestoreMask, {self}})
	end
	if (Title_GetActiveTitle() ~= 5000) then
		tinsert(tbOption, {"Bật huy hiệu GM", self.HaloGM, {self}})
	else
		tinsert(tbOption, {"Tắt huy hiệu GM", self.HaloGM, {self}})
	end
                tinsert(tbOption, {"Dịch Chuyển Tức Thời", self.MoveToPosition, {self}})
		--tinsert(tbOption, {"Lấy Vật Phẩm", self.TakeSpecifiedItem, {self}})
		--tinsert(tbOption, {"Thêm - Xóa Skill", self.SkillsSystem, {self}})
		--tinsert(tbOption, {"Tính năng hỗ trợ khác", self.SupportFeatureOther, {self}})
		tinsert(tbOption, {"Tìm hiểu về tính năng quản trị", self.GMHelp, {self}})
		-- tinsert(tbOption, {"Logs", self.Write, {self}})
		-- tinsert(tbOption, {"Load", self.Loadds, {self}})
		tinsert(tbOption, {"Đóng."})
	CreateNewSayEx(szTitle, tbOption)	
	--CreateNewSayEx(szTitle..INFORMATION_DEVELOPER, tbOption)
end

-- function tbAloneScript:Loadds()
	-- LoadScript("\\script\\global\\gm\\gm_script.lua")
-- end

function tbAloneScript:ManagePlayerSystem()
	local szTitle = format("Mời GM <color=red>%s<color> lựa chọn chức năng hỗ trợ quản trị:", GetName());
	local tbOption = {}
		tinsert(tbOption, {"Chức năng Thông Báo", self.NotificationManage, {self}})
		tinsert(tbOption, {"Quản lý Nhân Vật", self.ManageSystemGlobal, {self}})
		tinsert(tbOption, {"Thao tác Người Chơi", self.ManipulationOnPlayer, {self}})
		--tinsert(tbOption, {"Dịch Chuyển Tức Thời", self.MoveToPosition, {self}})
		--tinsert(tbOption, {"Lấy Vật Phẩm", self.TakeSpecifiedItem, {self}})
		--tinsert(tbOption, {"Thêm - Xóa Skill", self.SkillsSystem, {self}})
		tinsert(tbOption, {"Đóng."})
	CreateNewSayEx(szTitle..INFORMATION_DEVELOPER, tbOption)
end
-----------------------------------------------------------------------------------------------------------------------------------------------------
--																						Dịch chuyển đến vị trí																				--
-----------------------------------------------------------------------------------------------------------------------------------------------------

function tbAloneScript:MoveToPosition()
	g_AskClientStringEx(GetStringTask(TASK_S_POSITION), 0, 256, "Map,PosX,PosY:", {self.EnterPosition, {self}})
end

function tbAloneScript:EnterPosition(szPos)
	local tbPos = split(szPos, ",")
	local nMap = tonumber(tbPos[1])
	local nPosX = tonumber(tbPos[2])
	local nPosY = tonumber(tbPos[3])
	local nMove;
	if nPosX < 1000 and nPosY < 1000 then
		nPosX = nPosX*8
		nPosY = nPosY*16
	end
	
	nMove = NewWorld(nMap,nPosX, nPosY)
	AddSkillState(963, 1, 0, 18*3)
	
	if nMove ~= 1 then
		GMMsg2Player("Dịch chuyển đến vị trí","Thất bại! Vị trí không hợp lệ, vui lòng kiểm tra lại.")
		return
	end
	
	SetStringTask(TASK_S_POSITION, szPos)
	GMMsg2Player("Dịch chuyển đến vị trí","<color=yellow>Thành công!")
end
-----------------------------------------------------------------------------------------------------------------------------------------------------
--																	Hệ thống lấy kỹ năng																			--
-----------------------------------------------------------------------------------------------------------------------------------------------------
function tbAloneScript:SkillsSystem()
	local szTitle = "Hệ thống kỹ năng bao gồm Thêm kỹ năng và Xóa kỹ năng, bạn muốn sử dụng hệ thống kỹ năng nào?"
	local tbOpt = {}
		tinsert(tbOpt, {"Thêm Kỹ năng", g_AskClientStringEx, {"", 0,256,"Nội dung thông báo:", {self.AddSkills, {self}}}})
		tinsert(tbOpt, {"Xóa Kỹ năng", g_AskClientStringEx, {"", 0,256,"Nội dung thông báo:", {self.DeleteSkills, {self}}}})
		tinsert(tbOpt, {"Đóng."})
	CreateNewSayEx(szTitle, tbOpt)
end

function tbAloneScript:AddSkills(szSkills)
	local _,_, nStart, nEnd, _, nPoint = self:GetSplitSkills(szSkills)
	for i = nStart, nEnd do
		AddMagic(i, nPoint)
		GMMsg2Player("Thêm Kỹ năng", "Kỹ năng “"..GetSkillName(i).."” đẳng cấp "..nPoint.."!")
	end
end

function tbAloneScript:DeleteSkills(szSkills)
	local tbSkills, nCount, nStart, _, nEnd, _ = self:GetSplitSkills(szSkills)
	if nCount > 2 then
		GMMsg2Player("Xóa Kỹ năng", "Nhập thông số bị lỗi, chỉ có thể nhập tối đa 2 thông số trở xuống.")
		return 0
	end
	for i = nStart, nEnd do
		DelMagic(i)
		GMMsg2Player("Xóa Kỹ năng", "Kỹ năng “"..GetSkillName(i).."” đã được xóa bỏ!")
	end
end

function tbAloneScript:GetSplitSkills(szString)
	local nStartSkill, nEndSkill, nEndSkill2, nPointSkill;
	local tbString = split(szString, ",")
	local nType = self:IsParamNumber(tbString)
	if nType ~= 1 then
		GMMsg2Player("Thêm Kỹ năng", "Nhập thông số bị lỗi, chỉ sử dụng các ký tự số từ 0-9 và dấu phẩy “,”.")
		return 0
	end
	
	if (getn(tbString) == 1) then
		nStartSkill = tbString[1];
		nEndSkill = tbString[1];
		nEndSkill2 = tbString[1];
		nPointSkill = 0;
	elseif (getn(tbString) == 2) then
		nStartSkill = tbString[1];
		nEndSkill = tbString[1];
		nEndSkill2 = tbString[2];
		nPointSkill = tbString[2];
	elseif (getn(tbString) == 3) then
		nStartSkill = tbString[1];
		nEndSkill = tbString[2];
		nPointSkill = tbString[3];
	end

	return tbString, getn(tbString), nStartSkill, nEndSkill, nEndSkill2, nPointSkill;
end

-----------------------------------------------------------------------------------------------------------------------------------------------------
--																	Lấy vật phẩm chỉ định																			--
-----------------------------------------------------------------------------------------------------------------------------------------------------
function tbAloneScript:TakeSpecifiedItem()
	g_AskClientStringEx(GetStringTask(TASKS_GETITEM), 0, 256, "Thông số item:", {self.TakeSpecifiedItemParam, {self}})
end

function tbAloneScript:TakeSpecifiedItemParam(szParam)
	if not szParam then
		Talk(1, "", "GM chưa nhập thông số của một item bất kỳ, vui lòng thử lại.")
		return 0
	end
	
	local nType, tbParam = self:GetTypeParam(szParam)
	if (nType == 0) then
		GMMsg2Player("Lấy vật phẩm chỉ định", "Thất bại! Tối đa cho phép là 16 thông số.")
		return 0
	end
	local nIsParam = self:IsParamNumber(tbParam[2])
	if nIsParam ~= 1 then
		GMMsg2Player("Lấy vật phẩm chỉ định", "Thất bại! Chỉ sử dụng các ký tự số từ 0-9 và dấu phẩy “,”.")
		return 0
	end
	
	self:SetCountSpecifiedItem(nType, tbParam)
end

function tbAloneScript:SetCountSpecifiedItem(nType, tbParam)
	local tbOptionSelected = {}
	g_AskClientNumberEx(1, 500, "Nhập số lượng:", {self.CountSpecifiedItem, {self, {nType, tbParam, tbOptionSelected}}})
end

function tbAloneScript:CountSpecifiedItem(tbSpecifiedItem, nCount, nOptionSelected)
	local szTitle = "Hãy thiết lập thêm option nếu muốn.\n\n* Option GM đã chọn:"
	local nIsTable = self:IsOption(tbSpecifiedItem[3], "table")
	if nIsTable then
		for x, y in tbSpecifiedItem[3] do
			szTitle = szTitle..format("\n"..strfill_right("+", 5, " ").." <color=green>%s<color>",y[1])
		end
	end
	
	local tbOpt = {}
		local nBind = self:GetTypeOption(tbSpecifiedItem[3], 1)
		if nBind ~= 1 then
			tinsert(tbOpt, {"+ Thêm option khóa bảo hiểm vĩnh viễn", self.AddOptionInItem, {self, tbSpecifiedItem, nCount, 1}})
			tinsert(tbOpt, {"+ Thêm option khóa bảo hiểm", self.AddOptionInItem, {self, tbSpecifiedItem, nCount, 2}})
		end
		
		local nExpired = self:GetTypeOption(tbSpecifiedItem[3], 2)
		if nExpired ~= 2 then
			tinsert(tbOpt, {"+ Thêm option thời hạn sử dụng", self.AddOptionInItem, {self, tbSpecifiedItem, nCount, 3}})
		end
		
		tinsert(tbOpt, {"Đã xong, ta muốn lấy ngay bây giờ", self.CreateItemSpecified, {self, tbSpecifiedItem, nCount}})
		tinsert(tbOpt, {"Chọn lại option", self.ReselectOption, {self, tbSpecifiedItem, nCount}})

		tinsert(tbOpt, {"Đóng."})
	CreateNewSayEx(szTitle, tbOpt)
end

function tbAloneScript:CreateItemSpecified(tbSpecifiedItem, nCount)
	local GMPlayer = PlayerIndex;
	local szPlayerName = "";
	local szGMName = "";
	if nPlayerIndex then
		PlayerIndex = nPlayerIndex;
		szPlayerName = GetName();
	end
	
	local nItemIndex = 0;
	local szItemName = "";
	local tbItem = self:GetParamItem(tbSpecifiedItem)
		for i = 1, nCount do
			nItemIndex = self:NewItemEx(tbItem)
			
			if (nItemIndex <= 0) then
				break
			end
				
			szItemName = GetItemName(nItemIndex)
			
			if (IsItemStackable(nItemIndex) == 1) then
				SetItemStackCount(nItemIndex, 1)
			end
			
			for x, y in tbSpecifiedItem[3] do
				if y[3] == 1 then
					SetItemBindState(nItemIndex, y[2])
				end
				if y[3] == 2 then
					ITEM_SetExpiredTime(nItemIndex,y[2]*24*60)
				end
			end
			
			AddItemByIndex(nItemIndex)
		end
	
	SetStringTask(TASKS_GETITEM, tbSpecifiedItem[2][1])

	if nPlayerIndex then
		PlayerIndex = GMPlayer;
			szGMName = GetName()
			Msg2Player(format("Bạn đã tặng cho người chơi <color=yellow>%s<color> này %d %s", szPlayerName, nCount, szItemName))
		PlayerIndex = nPlayerIndex;
			Msg2Player(format("Bạn đã được GM <color=yellow>%s<color> tặng %d %s", szGMName, nCount, szItemName))
		nPlayerIndex = nil;
	else
		Msg2Player(format("Bạn nhận được %d %s", nCount, szItemName))
	end
end

function tbAloneScript:GetParamItem(tbSpecifiedItem)
	local nType = tbSpecifiedItem[1]
	local tbParam = tbSpecifiedItem[2][2]
	local nVersion, nQuality;
	local nGenre, nDetailType, nParcular, nLevel, nSeries, nMagic;
	local MagicIndex1, MagicIndex2, MagicIndex3, MagicIndex4, MagicIndex5, MagicIndex6;
	
	if (nType == 1) then
		if (getn(tbParam) == 1) then
			nQuality, nDetailType = 1, (tbParam[1] -1)
		elseif (getn(tbParam) == 2) then
			nQuality, nDetailType = tbParam[1], (tbParam[2] -1);
		end
	elseif (nType == 2) then
		nGenre, nDetailType, nParcular, nLevel, nSeries, nMagic = tbParam[1],tbParam[2],tbParam[3],tbParam[4],tbParam[5],tbParam[6];
	elseif (nType == 3) then
		nGenre, nDetailType, nParcular, nLevel, nSeries, nMagic = tbParam[1],tbParam[2],tbParam[3],tbParam[4],tbParam[5],tbParam[6];
		MagicIndex1, MagicIndex2, MagicIndex3, MagicIndex4, MagicIndex5, MagicIndex6 = tbParam[7],tbParam[8],tbParam[9],tbParam[10],tbParam[11],tbParam[12];
	end
	
	return {
		nVersion or 4,
		nQuality or 2,
		nGenre or 0,
		nDetailType or 0,
		nParcular or 0,
		nLevel or 0,
		nSeries or 0,
		nMagic or 0,
		MagicIndex1 or 0,
		MagicIndex2 or 0,
		MagicIndex3 or 0,
		MagicIndex4 or 0,
		MagicIndex5 or 0,
		MagicIndex6 or 0
	}
end

function tbAloneScript:NewItemEx(tbItem)
	return NewItemEx(
		tbItem[1],
		0,
		tbItem[2],
		tbItem[3],
		tbItem[4],
		tbItem[5],
		tbItem[6],
		tbItem[7],
		tbItem[8],
		tbItem[9],
		tbItem[10],
		tbItem[11],
		tbItem[12],
		tbItem[13],
		tbItem[14],
		0)
end

function tbAloneScript:ReselectOption(tbSpecifiedItem, nCount)
	tbSpecifiedItem[3] = {}
	self:CountSpecifiedItem(tbSpecifiedItem, nCount)
end

function tbAloneScript:GetTypeOption(tbOption, nType)
	for x, y in tbOption do
		if tbOption[x][3] == nType then
			return nType
		end
	end
	return 0
end

function tbAloneScript:AddOptionInItem(tbSpecifiedItem, nCount, nOptionSelected)
	local tbListOption =
	{
		[1] = {"Khóa bảo hiểm vĩnh viễn", 1},
		[2] = {"Khóa bảo hiểm", 1},
		[3] = {"Thời hạn sử dụng", 2},
	};
	
	if (nOptionSelected == 1) then
		tbSpecifiedItem[3][nOptionSelected] = {tbListOption[nOptionSelected][1], -2, tbListOption[nOptionSelected][2]};
		self:CountSpecifiedItem(tbSpecifiedItem, nCount)
	elseif (nOptionSelected == 2) then
		tbSpecifiedItem[3][nOptionSelected] = {tbListOption[nOptionSelected][1], -1, tbListOption[nOptionSelected][2]};
		self:CountSpecifiedItem(tbSpecifiedItem, nCount)
	elseif (nOptionSelected == 3) then
		self:SetTimeInItem(tbSpecifiedItem, nCount, nOptionSelected, tbListOption[nOptionSelected]);
	end
end

function tbAloneScript:SetTimeInItem(tbSpecifiedItem, nCount, nOptionSelected, tbListOption)
	g_AskClientNumberEx(1,999999, "Thời hạn sử dụng:", {self.SetTimeOptionInItem, {self, tbSpecifiedItem, nCount, nOptionSelected, tbListOption}})
end

function tbAloneScript:SetTimeOptionInItem(tbSpecifiedItem, nCount, nOptionSelected, tbListOption, nTimer)
	tbSpecifiedItem[3][nOptionSelected] = {tbListOption[1], nTimer, tbListOption[2]};
	self:CountSpecifiedItem(tbSpecifiedItem, nCount)
end

function tbAloneScript:IsOption(tbOpt, nType)
	if (type(tbOpt) == nType) then
		return 1
	else
		return
	end
end

function tbAloneScript:GetTypeParam(szParam)
	local nTypeParam = 0;
	local nMaxParam = 16;
	local tbParam = split(szParam)
	if (getn(tbParam) < 3) then
		nTypeParam = 1;
	elseif (getn(tbParam) == 6) then
		nTypeParam = 2;
	elseif (getn(tbParam) > 6) and (getn(tbParam) < 13) then
		nTypeParam = 3;
	-- elseif (getn(tbParam) >= 13) and (getn(tbParam) =< nMaxParam) then
		-- nTypeParam = 4;
	end
	return nTypeParam, {szParam, tbParam};
end

function tbAloneScript:IsParamNumber(tbParam)
	for i = 1, getn(tbParam) do
		local IsNumber = tonumber(tbParam[i])
		if not IsNumber then
			return 0;
		end
	end
	return 1;
end
-----------------------------------------------------------------------------------------------------------------------------------------------------
--																Tính năng giành cho GM																									--
-----------------------------------------------------------------------------------------------------------------------------------------------------
function tbAloneScript:GMHide()
	AddSkillState(733,1,0,777600);
	Msg2Player("Bật chức năng Tàng Hình cho GM");
end

function tbAloneScript:GMShow()
	AddSkillState(733,1,0,18*1);
	Msg2Player("Tắt chức năng Tàng Hình cho GM");
end

function tbAloneScript:ChangeMask()
	ChangeOwnFeature(0,0,567);
	Msg2Player("Biến thành hình dáng GM");
end

function tbAloneScript:RestoreMask()
	RestoreOwnFeature();
	Msg2Player("Trở lại hình dáng ban đầu");
end

function tbAloneScript:HaloGM()
		if (Title_GetActiveTitle() ~= 5000) then
			SetTask(1122, 5000)
			Title_AddTitle(5000, 1, 30*24*60*60*18);
			Title_ActiveTitle(5000);
		else
			Title_RemoveTitle(5000)
		end
end

-----------------------------------------------------------------------------------------------------------------------------------------------------
--																				Vật phẩm hỗ trợ																		--
-----------------------------------------------------------------------------------------------------------------------------------------------------
function tbAloneScript:SupportFeatureOther()
	local szTitle = format("Chào mừng <color=red>GM<color> tham gia máy chủ <color=green>PYTA Gaming<color>! Đây là lệnh bài hỗ trợ dành cho GM để quản lý, điều hành máy chủ của mình.");
	local tbOption = {};
		tinsert(tbOption, {"Thay đổi trạng thái (Màu PK)", self.GMChangeCamp, {self}})
		tinsert(tbOption, {"Hủy bỏ vật phẩm", DisposeItem})
		tinsert(tbOption, {"Đóng."})
	CreateNewSayEx(szTitle..INFORMATION_DEVELOPER, tbOption)
end

function tbAloneScript:GMChangeCamp()
	local szTitle = "GM muốn đổi sang màu trạng thái nào dưới đây?";
	local tbOption = {};
		tinsert(tbOption, {"Luyện công (Trắng)", self.GMChangeCampOK, {self, 0}})
		tinsert(tbOption, {"Chính phái (Vàng)", self.GMChangeCampOK, {self, 1}})
		tinsert(tbOption, {"Tà phái (Tím)", self.GMChangeCampOK, {self, 2}})
		tinsert(tbOption, {"Trung lập (Xanh)", self.GMChangeCampOK, {self, 3}})
		tinsert(tbOption, {"Sát thủ (Đỏ)", self.GMChangeCampOK, {self, 4}})
		tinsert(tbOption, {"GM (Hồng)", self.GMChangeCampOK, {self, 5}})
		tinsert(tbOption, {"Đóng."})
	CreateNewSayEx(szTitle, tbOption)
end

function tbAloneScript:GMChangeCampOK(nCamp)
	if not (TAB_LISTCAMP[nCamp]) then
		print("Thieu du lieu nCamp trong table TAB_LISTCAMP!")
	return 0 end
	SetCamp(nCamp)
	SetCurCamp(nCamp)
	Msg2Player(TAB_LISTCAMP[nCamp])
end

-----------------------------------------------------------------------------------------------------------------------------------------------------
--																Ta muốn thông báo đến người chơi															--
-----------------------------------------------------------------------------------------------------------------------------------------------------

function tbAloneScript:NotificationManage()
	local szTitle = "Hiện tại có 2 chức năng thông báo chính, đó là:\n+ <color=red>Tần số thế giới<color>: Kênh này thông báo trên khung chát tán gẫu trong giao diện người chơi.\n+ <color=red>Tần số máy chủ<color>: Kênh này thông báo đến người chơi trong toàn máy chủ, nội dụng chạy chữ ở phía trên đầu nhân vật."
	local tbOption = {}
		tinsert(tbOption, {"Thông báo trên Tần số Thế Giới", g_AskClientStringEx, {"", 0,256,"Nội dung thông báo:", {self.EnterNotification, {self, 1}}}})
		tinsert(tbOption, {"Thông báo trên Tần số Máy Chủ", g_AskClientStringEx, {"", 0,256,"Nội dung thông báo:", {self.EnterNotification, {self, 2}}}})
		tinsert(tbOption, {"Đóng."})
	CreateNewSayEx(szTitle..INFORMATION_DEVELOPER, tbOption)
end

function tbAloneScript:EnterNotification(nType, szNotices)
	if szNotices == nil or szNotices == "" then
	return 0 end

	if (nType == 1) then
		Msg2SubWorld("<color=yellow><bclr=red>GM "..GetName().."<bclr> nói:<color> <color=cyan>"..szNotices)
	elseif (nType == 2) then
		AddGlobalCountNews("<color=yellow><bclr=red>GM "..GetName().."<bclr> thông báo: <color>"..szNotices, 3)
	end
end

-----------------------------------------------------------------------------------------------------------------------------------------------------
--															Hệ thống quản lý toàn máy chủ																	--
-----------------------------------------------------------------------------------------------------------------------------------------------------

function tbAloneScript:ManageSystemGlobal()
	local szTitle = "Hệ thống quản lý toàn máy chủ được sử dụng để khóa, cấm chát, kick out, người chơi trong máy chủ."
	local tbOption = {}
		tinsert(tbOption, {"Khóa nhân vật đang trực tuyến", self.LockPlayerOnline, {self, 1}})
		tinsert(tbOption, {"Mở khóa nhân vật", self.UnlockPlayer, {self, 1}})
		tinsert(tbOption, {"Khóa tài khoản đang trực tuyến", self. LockPlayerOnline, {self, 2}})
		tinsert(tbOption, {"Mở khóa tài khoản", self. UnlockPlayer, {self, 2}})
		tinsert(tbOption, {"Đóng."})
	CreateNewSayEx(szTitle..INFORMATION_DEVELOPER, tbOption)
end

function tbAloneScript:UnlockPlayer(nType)
	g_AskClientStringEx("", 1, 50, "Tên mở khóa:", {self.EnterUnlockPlayer, {self, nType}})
end

function tbAloneScript:EnterUnlockPlayer(nType, szPlayer)
	self:FileSystem_LoadFile(TAB_LINKFILEDATA[nType][1])
	local nCount = self:FileSystem_GetData(TAB_LINKFILEDATA[nType][1], TAB_LINKFILEDATA[nType][2], szPlayer)
	if (tonumber(nCount) ~= 1) then
		Msg2Player(szPlayer.." không bị khóa")
	return end
	self:FileSystem_SetData(TAB_LINKFILEDATA[nType][1], TAB_LINKFILEDATA[nType][2], szPlayer, "");
	self:FileSystem_SaveData(TAB_LINKFILEDATA[nType][1])
	Msg2Player(format("Bạn đã mở khóa cho <color=yellow>%s<color> này thành công!", szPlayer));
end

function tbAloneScript:LockPlayerOnline(nType)
	g_AskClientStringEx("", 1, 50, "Tên muốn khóa:", {self.EnterLockPlayerOnline, {self, nType}})
end

function tbAloneScript:EnterLockPlayerOnline(nType, szPlayer)
	local nGMPlayer = PlayerIndex
	local nPlayerIndex = 0;
	local szAccount = "";
	if (nType == 1) then
		nPlayerIndex = SearchPlayer(szPlayer)
	elseif (nType == 2) then
		nPlayerIndex= self:SearchAccount(szPlayer)
	end
	
	if (nPlayerIndex <= 0) then
		Msg2Player("Người này hiện không online hoặc không tồn tại");
	return 0 end
	
	PlayerIndex = nGMPlayer;
	if (nType == 1) then
		self:LockSystemByNamePlayer(nPlayerIndex);
	elseif (nType == 2) then
		self:LockSystemByAccountPlayer(nPlayerIndex);
	end
end

function tbAloneScript:LockSystemByNamePlayer(nPlayerIndex)
	g_AskClientStringEx("", 1, 500, "Lý do bị khóa:", {self.EnterLockSystemByNamePlayer, {self, nPlayerIndex}})
end

function tbAloneScript:EnterLockSystemByNamePlayer(nPlayerIndex, szMsg)
	local nType = 1;
	self:FileSystem_LoadFile(TAB_LINKFILEDATA[nType][1])
	local szPlayerName = "";
	local szMsg = szMsg or "";
	local nGMPlayer = PlayerIndex;
		PlayerIndex = nPlayerIndex;
			szPlayerName = GetName();
			Msg2Player(format("<color=yellow>Nhân vật này đã bị khóa, vì lí do: %s", szMsg));
			self:FileSystem_SetData(TAB_LINKFILEDATA[nType][1], TAB_LINKFILEDATA[nType][2], szPlayerName, 1)
			self:FileSystem_SaveData(TAB_LINKFILEDATA[nType][1])
			SetTaskTemp(TASKTEMP_KICKOUT, GetCurServerTime());
			SetTimer(1*FRAME2TIME, TIMETASK_ID);
		PlayerIndex = nGMPlayer;
			Msg2Player("Bạn đã khóa người chơi này thành công!")
			SetStringTask(TASKS_LOCKSYSTEM, szPlayerName);
end

function tbAloneScript:LockSystemByAccountPlayer(nPlayerIndex)
	g_AskClientStringEx("", 1, 500, "Lý do bị khóa:", {self.EnterLockSystemByAccountPlayer, {self, nPlayerIndex}})
end

function tbAloneScript:EnterLockSystemByAccountPlayer(nPlayerIndex, szMsg)
	local nType = 2;
	self:FileSystem_LoadFile(TAB_LINKFILEDATA[nType][1])
	local szPlayerName = "";
	local szMsg = szMsg or "";
	local nGMPlayer = PlayerIndex;
		PlayerIndex = nPlayerIndex;
			szPlayerName = GetAccount();
			Msg2Player(format("<color=yellow>Nhân vật này đã bị khóa, vì lí do: %s", szMsg));
			self:FileSystem_SetData(TAB_LINKFILEDATA[nType][1], TAB_LINKFILEDATA[nType][2], szPlayerName, 1)
			self:FileSystem_SaveData(TAB_LINKFILEDATA[nType][1])
			SetTaskTemp(TASKTEMP_KICKOUT, GetCurServerTime());
			SetTimer(1*FRAME2TIME, TIMETASK_ID);
		PlayerIndex = nGMPlayer;
			Msg2Player("Bạn đã khóa người chơi này thành công!")
			SetStringTask(TASKS_LOCKSYSTEM, szPlayerName);
end

function tbAloneScript:SearchAccount(szAccount)
	for i = 1, GetPlayerCount() do
		PlayerIndex = i;
			if (GetAccount() == szAccount) then
			return i end;
	end
return 0 end

function tbAloneScript:GameServerKickOut(nPlayerIndex)
	self:FileSystem_LoadFile(TAB_LINKFILEDATA[1][1])
	self:FileSystem_LoadFile(TAB_LINKFILEDATA[2][1])
	local GMPlayer = PlayerIndex;
		PlayerIndex = nPlayerIndex;
	
	local nIsPlayer = tonumber(self:FileSystem_GetData(TAB_LINKFILEDATA[1][1], TAB_LINKFILEDATA[1][2], GetName())) or 0;
		
		if (nIsPlayer == 1) then
			Msg2Player("Nhân vật này của bạn hiện đang bị khóa, không thể tham gia vào game.")
			SetTaskTemp(TASKTEMP_KICKOUT, GetCurServerTime());
			SetTimer(1*FRAME2TIME, TIMETASK_ID);
		end
		
		local nIsAccount = tonumber(self:FileSystem_GetData(TAB_LINKFILEDATA[2][1], TAB_LINKFILEDATA[2][2], GetAccount())) or 0;
		
		if (nIsAccount == 1) then
			Msg2Player("Tài khoản này của bạn hiện đang bị khóa, không thể tham gia vào game.")
			SetTaskTemp(TASKTEMP_KICKOUT, GetCurServerTime());
			SetTimer(1*FRAME2TIME, TIMETASK_ID);
		end
end

-----------------------------------------------------------------------------------------------------------------------------------------------------
--															Tìm hiểu về tính năng LBGM																		--
-----------------------------------------------------------------------------------------------------------------------------------------------------
function tbAloneScript:GMHelp()
	Describe("GM muốn tìm hiểu về tính năng quản trị nào dưới đây?", 8,
	"Tìm hiểu về tính năng “Lấy vật phẩm bất kỳ”/TakeSpecifiedItem",
	"Tìm hiểu về tính năng “Dịch chuyển đến vị trí”/MoveToPosition",
	"Đóng./OnCancel")
end

-----------------------------------------------------------------------------------------------------------------------------------------------------
--														Thao tác với người chơi đang online																	--
-----------------------------------------------------------------------------------------------------------------------------------------------------
function tbAloneScript:ManipulationOnPlayer()
	if (GetLevel() < 10) then
		Talk(1, "", "Nhân vật đạt cấp 10 trở lên mới có thể sử dụng tính năng này")
	return end
	
	g_AskClientStringEx("", 0, 200, "Tên nhân vật:", {self.SearchPlayerOnline, {self}})
end

function tbAloneScript:SearchPlayerOnline(szPlayer)
	local GMPlayer = PlayerIndex;
	local szName, szAccount, szIP;
	local nLevel, nCash;
	nPlayerIndex = SearchPlayer(szPlayer)
	if nPlayerIndex <= 0 then
		Talk(1, "", "Nhân vật này đã rời mạng hoặc không tồn tại!")
		return
	end
	
	local szFactionName = {
		["shaolin"] 		= "Thiếu Lâm",
		["tianwang"] 	= "Thiên Vương bang",
		["tangmen"] 	= "Đường Môn",
		["wudu"] 			= "Ngũ Độc giáo",
		["emei"] 			= "Nga My",
		["cuiyan"] 		= "Thúy Yên môn",
		["gaibang"] 		= "Cái Bang",
		["tianren"] 		= "Thiên Nhẫn giáo",
		["wudang"] 		= "Võ Đang",
		["kunlun"] 		= "Côn Lôn",
		["huashan"] 	= "Hoa Sơn",
	}
	
	PlayerIndex = nPlayerIndex;
		szName = GetName();
		szAccount = GetAccount();
		szFaction = GetFaction();
		nLevel = GetLevel();
		nCash = GetCash();
		szIP = self:GetIP();
		nRepute = GetRepute();
		nWorld, nPosX, nPosY = GetWorldPos();
		nLead = GetLeadLevel();
		nFight = GetFightState();
		nCamp = GetCamp();
		nFaction = GetLastFactionNumber();
		nPK = GetPK();
		nSex = GetSex();
		nFuYuan = GetTask(151);
		nBattle = GetTask(747);
		nLeague = GetTask(2501);
		nRespect = GetRespect();
		nCoin = GetExtPoint(1);
		
		nLife = GetLife(0);
		nMana = GetMana(0);
		nStamina = GetStamina(0);
		nDefend = GetDefend(0);
		nColdR = GetColdR(0);
		nLightR = GetLightR(0);
		nFireR = GetFireR(0);
		nPoisonR = GetPoisonR(0);
		nPhyR = GetPhyR(0);
		nLucky = GetLucky();
		
		nEng =  GetEng(0);
		nDex = GetDex(0);
		nStr = GetStrg(0);
		nVit = GetVit(0);
		nAP = GetRestAP();
		nSP = GetRestSP();
	PlayerIndex = GMPlayer;
		Describe(format(strfill_center(" Thông tin người chơi ", 50, "-").."\n"
		.."\n+ Tên người chơi: %s"
		.."\n+ Tên tài khoản: %s"
		.."\n+ Địa chỉ IP: %s"
		.."\n+ Vị trí hiện tại: Bản đồ: %d - Tọa độ: %d,%d"
		.."\n+ Môn phái: %s"
		.."\n+ Đẳng cấp: %d"
		.."\n+ Tiền vạn: %d"
		.."\n+ Tiền đồng: %d"

		.."\n+ Điểm danh vọng: %d"
		.."\n+ Điểm phúc duyên: %d"
		.."\n+ Điểm uy danh: %d"
		.."\n+ Điểm tích lũy Tống Kim: %d"
		.."\n+ Điểm tích lũy Liên Đấu: %d"
		
		.."\n------------------------------------------------"		
		.."\n+ Sinh lực: %d"
		.."\n+ Nội lực: %d"
		.."\n+ Thể lực: %d"
		.."\n+ Né tránh: %d"
		
		.."\n+ Kháng băng: %d"
		.."\n+ Kháng lôi: %d"
		.."\n+ Kháng hỏa: %d"
		.."\n+ Kháng độc: %d"
		.."\n+ Phòng thủ vật lý: %d"
		
		.."\n+ Sức mạnh: %d"
		.."\n+ Sinh khí: %d"
		.."\n+ Thân pháp: %d"
		.."\n+ Nội công: %d"
		.."\n+ Tiềm năng còn lại: %d"
		.."\n+ Kỹ năng còn lại: %d"
		.."\n------------------------------------------------"
		
		, szName or ""
		, szAccount or ""
		, szIP or ""
		, nWorld or 0, nPosX or 0, nPosY or 0
		, szFactionName[szFaction] or "Chưa gia nhập"
		, nLevel or 0
		, nCash or 0
		, nCoin or 0
		
		, nRepute or 0
		, nFuYuan or 0
		, nRespect or 0
		, nBattle or 0
		, nLeague or 0
		-------------------------------------------------
		, nLife or 0
		, nMana or 0
		, nStamina or 0
		, nDefend or 0
		
		, nColdR or 0
		, nLightR or 0
		, nFireR or 0
		, nPoisonR or 0
		, nPhyR or 0
		, nStr or 0
		, nVit or 0
		, nDex or 0
		, nEng or 0
		, nAP or 0
		, nSP or 0
		-------------------------------------------------
		)
		,8,
		"GM di chuyển đến người chơi này/#tbAloneScript:GMMoveToPlayer("..nPlayerIndex..")",
		"Người chơi này di chuyển đến GM/#tbAloneScript:PlayerMoveToGM("..nPlayerIndex..")",
		"Tặng điểm cho người chơi này/#tbAloneScript:GivePoints("..nPlayerIndex..")",
		"Tặng vật phẩm, đạo cụ, trang bị cho người chơi này/#tbAloneScript:GiveItemForPlayer("..nPlayerIndex..")",
		"Tặng tiền vạn (vạn lượng) cho người chơi ngày/#tbAloneScript:GiveCash("..nPlayerIndex..")",
		"Tặng tiền đồng cho người chơi ngày/#tbAloneScript:GiveCoin("..nPlayerIndex..")",
		"Tặng KNB cho người chơi ngày/#tbAloneScript:GiveKNB("..nPlayerIndex..")",
		"Đóng./OnCancel")
end


function tbAloneScript:GivePoints(nPlayerIndex)
	local szTitle = "GM muốn tặng điểm gì cho người chơi này?";
	local tbOpt = {}
		tinsert(tbOpt, {"Cấp độ", g_AskClientNumberEx, {0,200, "Nhập cấp độ:", {self.SetLevelPlayer, {self, nPlayerIndex}}}})
		tinsert(tbOpt, {"Kinh nghiệm", g_AskClientNumberEx, {0,9999999999, "Nhập số điểm:", {self.SetExpPlayer, {self, nPlayerIndex}}}})
		tinsert(tbOpt, {"Danh vọng", g_AskClientNumberEx, {0,9999999999, "Nhập số điểm:", {self.SetReputePlayer, {self, nPlayerIndex}}}})
		tinsert(tbOpt, {"Phúc duyên", g_AskClientNumberEx, {0,9999999999, "Nhập số điểm:", {self.SetFuYuanPlayer, {self, nPlayerIndex}}}})
		tinsert(tbOpt, {"Tống Kim", g_AskClientNumberEx, {0,9999999999, "Nhập số điểm:", {self.SetBattlePointPlayer, {self, nPlayerIndex}}}})
		tinsert(tbOpt, {"Liên đấu", g_AskClientNumberEx, {0,9999999999, "Nhập số điểm:", {self.SetLeaguePointPlayer, {self, nPlayerIndex}}}})
		tinsert(tbOpt, {"Đóng."})
	CreateNewSayEx(szTitle, tbOpt)
end

function tbAloneScript:SetLevelPlayer(nPlayerIndex, nLevel)
	local szPlayerName, szGMName = "", "";
	local nGMPlayer = PlayerIndex;
		szGMName = GetName();
	PlayerIndex = nPlayerIndex;
		szPlayerName = GetName();
		ST_LevelUp(nLevel-GetLevel());
		Msg2Player(format("Bạn đã nhận được <color=yellow>%d<color> cấp độ bởi GM %s", nLevel, szGMName))
	PlayerIndex = nGMPlayer;
		Msg2Player(format("Bạn đã tặng cho người chơi %s <color=yellow>%d<color> cấp độ", szPlayerName, nLevel))
end

function tbAloneScript:SetExpPlayer(nPlayerIndex, nExp)
	local szPlayerName, szGMName = "", "";
	local nGMPlayer = PlayerIndex;
		szGMName = GetName();
	PlayerIndex = nPlayerIndex;
		szPlayerName = GetName();
		tl_addPlayerExp(nExp);
		Msg2Player(format("Bạn đã nhận được <color=yellow>%d<color> điểm kinh nghiệm bởi GM %s", nExp, szGMName))
	PlayerIndex = nGMPlayer;
		Msg2Player(format("Bạn đã tặng cho người chơi %s <color=yellow>%d<color> điểm kinh nghiệm", szPlayerName, nExp))
end

function tbAloneScript:SetReputePlayer(nPlayerIndex, nPoint)
	local szPlayerName, szGMName = "", "";
	local nGMPlayer = PlayerIndex;
		szGMName = GetName();
	PlayerIndex = nPlayerIndex;
		szPlayerName = GetName();
		AddRepute(nPoint);
		Msg2Player(format("Bạn đã nhận được <color=yellow>%d<color> danh vọng bởi GM %s", nPoint, szGMName))
	PlayerIndex = nGMPlayer;
		Msg2Player(format("Bạn đã tặng cho người chơi %s <color=yellow>%d<color> danh vọng", szPlayerName, nPoint))
end

function tbAloneScript:SetFuYuanPlayer(nPlayerIndex, nPoint)
	local szPlayerName, szGMName = "", "";
	local nGMPlayer = PlayerIndex;
		szGMName = GetName();
	PlayerIndex = nPlayerIndex;
		szPlayerName = GetName();
		SetTask(151, GetTask(151)+nPoint)
		Msg2Player(format("Bạn đã nhận được <color=yellow>%d<color> phúc duyên bởi GM %s", nPoint, szGMName))
	PlayerIndex = nGMPlayer;
		Msg2Player(format("Bạn đã tặng cho người chơi %s <color=yellow>%d<color> phúc duyên", szPlayerName, nPoint))
end

function tbAloneScript:SetBattlePointPlayer(nPlayerIndex, nPoint)
	local szPlayerName, szGMName = "", "";
	local nGMPlayer = PlayerIndex;
		szGMName = GetName();
	PlayerIndex = nPlayerIndex;
		szPlayerName = GetName();
		SetTask(747, GetTask(747)+nPoint);
		Msg2Player(format("Bạn đã nhận được <color=yellow>%d<color> điểm Tống Kim bởi GM %s", nPoint, szGMName))
	PlayerIndex = nGMPlayer;
		Msg2Player(format("Bạn đã tặng cho người chơi %s <color=yellow>%d<color> điểm Tống Kim", szPlayerName, nPoint))
end

function tbAloneScript:SetLeaguePointPlayer(nPlayerIndex, nPoint)
	local szPlayerName, szGMName = "", "";
	local nGMPlayer = PlayerIndex;
		szGMName = GetName();
	PlayerIndex = nPlayerIndex;
		szPlayerName = GetName();
		SetTask(2501, GetTask(2501)+nPoint);
		Msg2Player(format("Bạn đã nhận được <color=yellow>%d<color> điểm Liên Đấu bởi GM %s", nPoint, szGMName))
	PlayerIndex = nGMPlayer;
		Msg2Player(format("Bạn đã tặng cho người chơi %s <color=yellow>%d<color> điểm Liên Đấu", szPlayerName, nPoint))
end

function tbAloneScript:GiveCash(nPlayerIndex)
	g_AskClientNumberEx(1, 20000, "Nhập số lượng:", {self.GiveCashNow, {self, nPlayerIndex}})
end

function tbAloneScript:GiveCashNow(nPlayerIndex, nCount)
	local szPlayer, szGMName = "", "";
	local szGMName = GetName();
	local nGMPlayer = PlayerIndex;
	PlayerIndex = nPlayerIndex;
		szPlayer = GetName();
		Earn(nCount*10000)
		Msg2Player(format("<color=green>Bạn nhận được <color=yellow>%d<color> vạn lượng từ GM %s<color>", nCount, szGMName))
	PlayerIndex = nGMPlayer;
		Msg2Player(format("<color=green>Bạn đã tặng người chơi %s <color=yellow>%d<color> vạn lượng<color>", szPlayer, nCount))
end

function tbAloneScript:GiveCoin(nPlayerIndex)
	g_AskClientNumberEx(1, 1000000, "Nhập số lượng:", {self.GiveCoinNow, {self, nPlayerIndex}})
end

function tbAloneScript:GiveCoinNow(nPlayerIndex, nCount)
	local szPlayer, szGMName = "", "";
	local szGMName = GetName();
	local nGMPlayer = PlayerIndex;
	PlayerIndex = nPlayerIndex;
		for i = 1, nCount do
			AddItem(4,417,1,0,0,0)
		end
		Msg2Player(format("<color=green>Bạn nhận được <color=yellow>%d<color> Tiền Đồng từ GM %s", nCount, szGMName))
	PlayerIndex = nGMPlayer;
		Msg2Player(format("<color=green>Bạn đã tặng người chơi %s <color=yellow>%d<color> Tiền Đồng.", szPlayer, nCount))
end

function tbAloneScript:GiveKNB(nPlayerIndex)
	g_AskClientNumberEx(1, 1000000, "Nhập số lượng:", {self.GiveKNBNow, {self, nPlayerIndex}})
end

function tbAloneScript:GiveKNBNow(nPlayerIndex, nCount)
	local szPlayer, szGMName = "", "";
	local szGMName = GetName();
	local nGMPlayer = PlayerIndex;
	PlayerIndex = nPlayerIndex;
		for i = 1, nCount do
			AddItem(4,343,1,0,0,0)
		end
		Msg2Player(format("<color=green>Bạn nhận được <color=yellow>%d<color> KNB từ GM %s", nCount, szGMName))
	PlayerIndex = nGMPlayer;
		Msg2Player(format("<color=green>Bạn đã tặng người chơi %s <color=yellow>%d<color> KNB.", szPlayer, nCount))
end

function tbAloneScript:GiveItemForPlayer(nPlayerIndex)
	local GMPlayer = PlayerIndex;
		PlayerIndex = GMPlayer;
			self:TakeSpecifiedItem()
		PlayerIndex = nPlayerIndex;
end

function tbAloneScript:GMMoveToPlayer(nPlayerIndex)
	local nWorld, nX, nY;
	local szName = "";
	local GMPlayer = PlayerIndex;
		PlayerIndex = nPlayerIndex;
			nWorld, nX, nY = GetWorldPos();
			szName = GetName();
		PlayerIndex = GMPlayer;
			local nWorldIdx = NewWorld(nWorld, nX, nY);
			if nWorldIdx ~= 1 then
				GMMsg2Player(szName, "Dịch chuyển đến người chơi này thất bại!")
				return 0
			end
			GMMsg2Player(szName, "<color=yellow>Dịch chuyển đến người chơi này thành công!")
end

function tbAloneScript:PlayerMoveToGM(nPlayerIndex)
	local nWorld, nX, nY;
	local szPlayerName = "";
	local szGMName = "";
	local GMPlayer = PlayerIndex;
		PlayerIndex = GMPlayer;
			szGMName = GetName();
			nWorld, nX, nY = GetWorldPos();
		PlayerIndex = nPlayerIndex;
			szPlayerName = GetName();
			local nWorldIdx = NewWorld(nWorld, nX, nY)
			if nWorldIdx ~= 1 then
				PlayerIndex = GMPlayer;
					GMMsg2Player(szPlayerName, "Dịch chuyển đến người chơi này thất bại!")
				return 0
			end
			GMMsg2Player("Thông báo triệu tập", "Bạn được GM ra lệnh triệu tập!")
		PlayerIndex = GMPlayer;
			GMMsg2Player(szPlayerName, "<color=yellow>Bạn đã triệu tập người chơi này thành công!")
end

-----------------------------------------------------------------------------------------------------------------------------------------------------
--																	Lấy vật phẩm chỉ định																			--
-----------------------------------------------------------------------------------------------------------------------------------------------------
function tbAloneScript:GMLoginInGame()
	if (self:CheckGameMaster() == 2) then
		if (CalcEquiproomItemCount(6,1,4850,-1) == 0) then
			local nItemIndex = AddItem(6,1,4850,1,0,0);
			SetItemBindState(nItemIndex, -1);
		end
		if (CalcEquiproomItemCount(6,1,1266,-1) == 0) then
			local nItemIndex = AddItem(6,1,1266,1,0,0);
			SetItemBindState(nItemIndex, -1);
		end
		if (GetLevel() < 200) then
			ST_LevelUp(200-GetLevel())
		end
		
		if (Title_GetActiveTitle() ~= 5000) then
			SetTask(1122, 5000)
			Title_AddTitle(5000, 1, 30*24*60*60*18);
			Title_ActiveTitle(5000);
		end
	end
end

function tbAloneScript:Write()
	local data = "goldequip.txt";
	local str = "";
	for i = 5670, 5919 do
		local nItemIndex = NewItemEx(4,0,1,0,i-1,0,0,0,0,0,0,0,0,0,0,0)
		str = str..format("\t\t{\"%s\",%d},\n",GetItemName(nItemIndex),i)
	end
	-- for i = 4813, 4832 do
		-- local nItemIndex = NewItemEx(4,0,1,0,i-1,0,0,0,0,0,0,0,0,0,0,0)
		-- str = str..format("\t\t{\"%s\",%d},\n",GetItemName(nItemIndex),i)
	-- end
	local Data2 = openfile(""..data.."", "a+");
	write(Data2,tostring(str));
	closefile(Data2);
end

-- Kiểm tra GM (kiểm tra xem tài khoản, nhân vật này có phải là GM hay không?)
-- Giá trị trả về: [-2]: Lỗi table - [0]: không phải GM - [1]: tài khoản là GM - [2]: tên tài khoản và nhân vật là GM
--	Giá trị thứ 2: số thứ tự của TK
function tbAloneScript:CheckGameMaster()
	if not (TAB_LIST_GAMEMASTER) then
		print("Khong tim thay table!")
	return -2 end
	
	for i = 1, getn(TAB_LIST_GAMEMASTER) do
		if not (TAB_LIST_GAMEMASTER[i]["Account"]) then
			print("Khong tim thay string [Account] trong danh sach table!!!")
		return -2 end
		
		if not (TAB_LIST_GAMEMASTER[i]["Player"]) then
			print("Khong tim thay table [Player] trong danh sach table!!!")
		return -2 end
		
		if not (TAB_LIST_GAMEMASTER[i]["Password"]) then
			print("Khong tim thay string [Password] trong danh sach table!!!")
		return -2 end
		
		if not (TAB_LIST_GAMEMASTER[i]["Rank"]) then
			print("Khong tim thay string [Rank] trong danh sach table!!!")
		return -2 end
		
		if (TAB_LIST_GAMEMASTER[i]["Account"] == GetAccount()) then
			for k = 1, getn(TAB_LIST_GAMEMASTER[i]["Player"]) do
				if (TAB_LIST_GAMEMASTER[i]["Player"][k] == GetName()) then
				return 2, i end
			end
		return 1, i end
	end
return 0 end

function tbAloneScript:StartGameServer()
	for i = 1, getn(TAB_LINKFILEDATA) do
		self:FileSystem_LoadFile(TAB_LINKFILEDATA[i][1])
	end
end

-- Thiết lập dữ liệu
--		+ szLinkFile: đường dẫn file dạng "\\data\\log.txt"
--		+ szSection: "SECTION"
--		+ szKey: Từ khóa cần load
--		+ szValue: Giá trị của từ khóa đó
function tbAloneScript:FileSystem_SetData(szLinkFile, szSection, szKey, szValue)
	IniFile_SetData(szLinkFile, szSection, szKey, szValue)
end

function tbAloneScript:FileSystem_SaveData(szLinkFile)
	IniFile_Save(szLinkFile, szLinkFile)
end

-- Lấy dữ liệu
--		+ szLinkFile: đường dẫn file dạng "\\data\\log.txt"
--		+ szSection: "SECTION"
--		+ szKey: Từ khóa cần load
function tbAloneScript:FileSystem_GetData(szLinkFile, szSection, szKey)
	return IniFile_GetData(szLinkFile, szSection, szKey)
end

-- Load dữ liệu
--		+ szLinkFile: đường dẫn file dạng "\\data\\log.txt"
function tbAloneScript:FileSystem_LoadFile(szLinkFile)
	File_Create(szLinkFile)
	return IniFile_Load(szLinkFile, szLinkFile)
end

-- Lấy danh sách trong file:
--		+ szLinkFile: đường dẫn file dạng "\\data\\log.txt"
--		+ szSection = "TABLE"
--> Giá trị trả về: Số lượng dòng, danh sách table
function tbAloneScript:FileSystem_GetCount(szLinkFile, szSection)
	local tbKey = {}
	local nFile = TabFile_Load(szLinkFile, szSection)
	if nFile ~= 1 then
		print("Tệp tin không tồn tại hoặc chưa có dữ liệu!")
		return 0
	end
	
	for i = 2, TabFile_GetRowCount(szSection) do
		local szKey = TabFile_GetCell(szSection, i, "["..szSection.."]")
		local strKey = split(szKey, "=")
		if strKey[2] then
			tbKey[getn(tbKey)+1] = strKey;
		end
	end
	
	return getn(tbKey), tbKey
end

function tbAloneScript:GetIP()
	local tbIP = split(GetIP(), " : ")
	return tbIP[1], tbIP[2]
end

function OnTimer()
	-- SetFightState(0); --Thiết lập trạng thái chiến đấu
	-- ForbidChangePK(1); --Cấm chuyển PK
	-- SetPKFlag(2); --Thiết lập PK
	-- SetChatFlag(1); --Cấm chát
	-- DisabledStall(1); --Cấm bày bán
	-- ForbitTrade(1); --Cấm giao dịch
	-- DisabledUseTownP(1); --Cấm sử dụng THP
	-- ForbidEnmity(1); --Cấm cừu sát
	-- SetCreateTeam(0); --Thiết lập tạo tổ đội
	local nPlayerIndex = PlayerIndex or 0;
	local szName = GetName() or "";
	local szAccount = GetAccount() or "";
	local nTimerOut = GetTaskTemp(TASKTEMP_KICKOUT);
	local nTime = GetCurServerTime();
	local nTimeNow = (nTimerOut - nTime) + TIMER_KICKOUT ;
	Msg2Player("<color=cyan>Bạn còn "..nTimeNow.." giây nửa sẽ bị hệ thống kick ra khỏi game.")
	if (nTimeNow == 0) then
		SetTaskTemp(TASKTEMP_KICKOUT, 0)
		OfflineLive(nPlayerIndex);
		KickOutSelf(nPlayerIndex);
		print(format("[LOCKED] - Nguoi choi %s(%s) da bi kick ra khoi server!", szName, szAccount));
		StopTimer(TIMETASK_ID);
	end
end

tbAloneScript:StartGameServer();