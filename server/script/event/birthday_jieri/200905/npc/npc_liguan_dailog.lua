-- ====================== 文件信息 ======================

-- 剑侠情缘网络版越南版 - 雄霸天下礼官NPC对话
-- 文件名　：npc_dailog.lua
-- 创建者　：子非魚
-- 创建时间：2009-05-20 18:30:39

-- ======================================================

Include("\\script\\event\\birthday_jieri\\200905\\class.lua");
Include("\\script\\lib\\compose_jinnang.lua");
Include("\\script\\task\\system\\task_string.lua");

tbZhuHe = 
{
	[1] = 
	{
		szComposeTitle =  "Đổi",
		nFreeItemCellLimit = 1,
		tbMaterial = 
		{
			{szName = "Hùng", tbProp = {6,1,2062,1}},
			{szName = "Bá", tbProp = {6,1,2063,1}},
			{szName = "Thiên", tbProp = {6,1,2064,1}},
			{szName = "Hạ", tbProp = {6,1,2065,1}},
			{szName = "Đồng Cổ", tbProp = {6,1,2067,1}},
		},
		tbProduct = 
		{szName = "Tân Bản Cổ", tbProp = {6,1,2068,1,0,0}, nExpiredTime = tbBirthday0905.tbTask.item_expiredtime2},
	},
	
	[2] = 
	{
		szComposeTitle =  "Đổi",
		nFreeItemCellLimit = 1,
		tbMaterial = 
		{
			{szName = "Hùng", tbProp = {6,1,2062,1}},
			{szName = "Bá", tbProp = {6,1,2063,1}},
			{szName = "Thiên", tbProp = {6,1,2064,1}},
			{szName = "Hạ", tbProp = {6,1,2065,1}},
			{szName = "Hoàng Kỳ", tbProp = {6,1,2066,1}},
		},
		tbProduct = 
		{szName = "Tân Bản Kỳ", tbProp = {6,1,2069,1,0,0}, nExpiredTime = tbBirthday0905.tbTask.item_expiredtime2},
	},
}


tbBirthday0905.tbZhuHe = tbComposeListForJinNang:new("tbBirthday0905_Compose", tbZhuHe)
tbXinwu =
{
	[1] =
	{
		szFailMsg = "Số lượng không đủ, tập hợp cho đủ rồi quay lại nhé!",
		tbMaterial = 
		{
			[1]	= {szName = "Hùng Tâm Kiếm", tbProp = {6, 1, 2070, 1, 0, 0},	nCount = 1},
		},
		tbProduct = 
		{
			szName="50 vạn EXP (1 Hùng Tâm Kiếm)",
			[1]	= {nExp = 500000},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					SetTask(tbBirthday0905.tbTask.tsk_toll_explmt, 500000 + GetTask(tbBirthday0905.tbTask.tsk_toll_explmt));
				end
			}
		},
		pLimitFun = function (self, nCount)
			if (GetTask(tbBirthday0905.tbTask.tsk_toll_explmt) + 500000 > 1000000000) then
				Msg2Player("Đại hiệp đã nhận được kinh nghiệm giới hạn cao nhất rồi, không thể tiếp tục nhận thêm nữa!");
				return 0;
			else
				return 1;
			end
			
		end
	},
	[2] =
	{
		szFailMsg = "Số lượng không đủ, tập hợp cho đủ rồi quay lại nhé!",
		tbMaterial = 
		{
			[1]	= {szName = "Bá Vương Thương", tbProp = {6, 1, 2071, 1, 0, 0},	nCount = 1},
		},
		tbProduct = 
		{
			szName="200 vạn EXP (1 Bá Vương Thương)",
			[1]	= {nExp = 2000000},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					SetTask(tbBirthday0905.tbTask.tsk_toll_explmt, 2000000 + GetTask(tbBirthday0905.tbTask.tsk_toll_explmt));
				end
			}
		},
		pLimitFun = function (self, nCount)
			if (GetTask(tbBirthday0905.tbTask.tsk_toll_explmt) + 2000000 > 1000000000) then
				Msg2Player("Đại hiệp đã nhận được kinh nghiệm giới hạn cao nhất rồi, không thể tiếp tục nhận thêm nữa!");
				return 0;
			else
				return 1;
			end
			
		end
	},
	[3] =
	{
		szFailMsg = "Số lượng không đủ, tập hợp cho đủ rồi quay lại nhé!",
		tbMaterial = 
		{
			[1]	= {szName = "Thiên Tàn Đao", tbProp = {6, 1, 2072, 1, 0, 0},	nCount = 1},
			
		},
		tbProduct = 
		{
			szName="200 vạn EXP (1 Thiên Tàn Đao)",
			[1]	= {nExp = 2000000},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					SetTask(tbBirthday0905.tbTask.tsk_toll_explmt, 2000000 + GetTask(tbBirthday0905.tbTask.tsk_toll_explmt));
				end
			}
		},
		pLimitFun = function (self, nCount)
			if (GetTask(tbBirthday0905.tbTask.tsk_toll_explmt) + 2000000 > 1000000000) then
				Msg2Player("Đại hiệp đã nhận được kinh nghiệm giới hạn cao nhất rồi, không thể tiếp tục nhận thêm nữa!");
				return 0;
			else
				return 1;
			end
			
		end
	},
	[4] =
	{
		szFailMsg = "Số lượng không đủ, tập hợp cho đủ rồi quay lại nhé!",
		tbMaterial = 
		{
			[1]	= {szName = "Hạ Nhật Cung", tbProp = {6, 1, 2073, 1, 0, 0},	nCount = 1},
			
		},
		tbProduct = 
		{
			szName="300 vạn EXP (1 Hạ Nhật Cung)",
			[1]	= {nExp = 3000000},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					SetTask(tbBirthday0905.tbTask.tsk_toll_explmt, 3000000 + GetTask(tbBirthday0905.tbTask.tsk_toll_explmt));
				end
			}
		},
		pLimitFun = function (self, nCount)
			if (GetTask(tbBirthday0905.tbTask.tsk_toll_explmt) + 3000000 > 1000000000) then
				Msg2Player("Đại hiệp đã nhận được kinh nghiệm giới hạn cao nhất rồi, không thể tiếp tục nhận thêm nữa!");
				return 0
			else
				return 1
			end
			
		end
	},
	[5] =
	{
		szFailMsg = "Số lượng không đủ, tập hợp cho đủ rồi quay lại nhé!",
		tbMaterial = 
		{
			[1]	= {szName = "Hùng Tâm Kiếm", tbProp = {6, 1, 2070, 1, 0, 0}, nCount = 5},
			[2]	= {szName = "Bá Vương Thương", tbProp = {6, 1, 2071, 1, 0, 0}, nCount = 2},
			
		},
		tbProduct = 
		{
			szName="800 vạn EXP (5 Hùng Tâm Kiếm + 2 Bá Vương Thương)",
			[1]	= {nExp = 8000000},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					SetTask(tbBirthday0905.tbTask.tsk_toll_explmt, 8000000 + GetTask(tbBirthday0905.tbTask.tsk_toll_explmt));
				end
			}
		},
		pLimitFun = function (self, nCount)
			if (GetTask(tbBirthday0905.tbTask.tsk_toll_explmt) + 8000000 > 1000000000) then
				Msg2Player("Đại hiệp đã nhận được kinh nghiệm giới hạn cao nhất rồi, không thể tiếp tục nhận thêm nữa!");
				return 0;
			else
				return 1;
			end
			
		end
	},
	[6] =
	{
		szFailMsg = "Số lượng không đủ, tập hợp cho đủ rồi quay lại nhé!",
		tbMaterial = 
		{
			[1]	= {szName = "Hùng Tâm Kiếm", tbProp = {6, 1, 2070, 1, 0, 0}, nCount = 5},
			[2]	= {szName = "Bá Vương Thương", tbProp = {6, 1, 2071, 1, 0, 0}, nCount = 2},
			[3]	= {szName = "Thiên Tàn Đao", tbProp = {6, 1, 2072, 1, 0, 0}, nCount = 1},
		},
		tbProduct = 
		{
			szName="1200 vạn EXP (5 Hùng Tâm Kiếm + 2 Bá Vương Thương + 1 Thiên Tàn Đao)",
			[1]	= {nExp = 12000000},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					SetTask(tbBirthday0905.tbTask.tsk_toll_explmt, 12000000 + GetTask(tbBirthday0905.tbTask.tsk_toll_explmt));
				end
			}
		},
		pLimitFun = function (self, nCount)
			if (GetTask(tbBirthday0905.tbTask.tsk_toll_explmt) + 12000000 > 1000000000) then
				Msg2Player("Đại hiệp đã nhận được kinh nghiệm giới hạn cao nhất rồi, không thể tiếp tục nhận thêm nữa!");
				return 0;
			else
				return 1;
			end
			
		end
	},
	[7] =
	{
		szFailMsg = "Số lượng không đủ, tập hợp cho đủ rồi quay lại nhé!",
		tbMaterial = 
		{
			[1]	= {szName = "Hùng Tâm Kiếm", tbProp = {6, 1, 2070, 1, 0, 0}, nCount = 5},
			[2]	= {szName = "Bá Vương Thương", tbProp = {6, 1, 2071, 1, 0, 0}, nCount = 2},
			[3]	= {szName = "Thiên Tàn Đao", tbProp = {6, 1, 2072, 1, 0, 0}, nCount = 1},
			[4]	= {szName = "Hạ Nhật Cung", tbProp = {6, 1, 2073, 1, 0, 0}, nCount = 1},
			
		},
		tbProduct = 
		{
			szName="2000 vạn EXP (5 Hùng Tâm Kiếm+2 Bá Vương Thương+1 Thiên Tàn Đao+1 Hạ Nhật Cung)",
			[1]	= {nExp = 20000000},
			[2] = 
			{
				pFun = function (self, nCount, szLogTilte)
					SetTask(tbBirthday0905.tbTask.tsk_toll_explmt, 20000000 + GetTask(tbBirthday0905.tbTask.tsk_toll_explmt));
				end
			}
		},
		pLimitFun = function (self, nCount)
			if (GetTask(tbBirthday0905.tbTask.tsk_toll_explmt) + 20000000 > 1000000000) then
				Msg2Player("Đại hiệp đã nhận được kinh nghiệm giới hạn cao nhất rồi, không thể tiếp tục nhận thêm nữa!");
				return 0;
			else
				return 1;
			end
			
		end
	},	
}

function tbBirthday0905:OnDailogMain2(nItemIndex, szDescLink)
	if (self:IsActDate() ~= 1) then
		return Talk(1, "", "Hoạt động đã kết thúc.");
	end
	
	self.tbTask:reset_task();
	
	local nItemIndex  = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	
--	if not self.tbZhuHe then
--		
--	end

	local szTitle = format("Hoạt động “Chào mừng phiên bản mới” diễn ra từ %s đến %s. Ngươi muốn tìm hiểu hoạt động nào?", "19/06/2009", "19/07/2009");
	
	local tbSay = self.tbZhuHe:MakeOptByProductName("Tại hạ muốn đổi", nItemIndex, szDescLink)
	tinsert(tbSay, 1, "<dec>"..szDescLink..szTitle)
	tinsert(tbSay, "Kết thúc đối thoại/OnCancel")
	CreateTaskSay(tbSay)
end

tbBirthday0905.tbXinwu = tbComposeListForJinNang:new("tbBirthday0905_Compose_chuangguan", tbXinwu)
function tbBirthday0905:OnDailogMain3(nItemIndex, szDescLink)
	if (self:IsActDate() ~= 1) then
		return Talk(1, "", "Hoạt động đã kết thúc.");
	end
	
	self.tbTask:reset_task();
	
	local nItemIndex  = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	
--	if not self.tbXinwu then
--		
--	end

	local szTitle = "Hoạt động “Tín vật khai môn” diễn ra từ ngày 19/06/2009 đến 24:00 19/07/2009.Trong thời gian này các vị đại hiệp có thể thu thập các tín vật “Hùng Tâm Kiếm”, “Bá Vương Thương”, “Thiên Tàn Đao”, “Hạ Nhật Cung” từ các hoạt động vượt ải, tín sứ.Dùng các tín vật này để đổi lấy nhiều phần thưởng hấp dẫn.";
	
	local tbSay = self.tbXinwu:MakeOptByProductName("", nItemIndex, szDescLink)
	tinsert(tbSay, 1, "<dec>"..szDescLink..szTitle)
	tinsert(tbSay, "Kết thúc đối thoại/OnCancel")
	CreateTaskSay(tbSay)
end

function tbBirthday0905:GetJinnang()
	if (self:IsActDate() ~= 1) then
		return Talk(1, "", "Hoạt động đã kết thúc.");
	end
	
	local bRet, szFailMsg = self:IsPlayerEligible() 
	
	if bRet ~= 1 then
		Talk(2, "", szFailMsg, "Ngươi chưa đủ điều kiện để nhận vật phẩm này")
		return
	end
	
	if self.tbTask:if_taked_jinnang() ~= 0 then
		Say("Lễ Quan"..":".."Ta nhớ không nhầm thì ngươi đã nhận rồi?",1, "Thật ngại quá! Tại hạ quên mất./OnCancel")
		return 
	end
	local tbItem = {szName="Cẩm nang sự kiện", tbProp={6, 1, 1833, 1, 0, 0}, nExpiredTime = self.tbTask.item_expiredtime1, tbParam = {self.tbTask.item_expiredtime1, 1000}}
	
	tbAwardTemplet:GiveAwardByList(tbItem, "get by Birthday0905")
	self.tbTask:set_task(self.tbTask.tsk_jinnangsj,1);
end


function tbBirthday0905:OnDailogMain4()
	if (self:IsActDate() ~= 1) then
		return Talk(1, "", "Hoạt động đã kết thúc.");
	end
	local tbSay = {};
	local szTitle = format("Hoạt động {{săn bắt nhím béo phì}} diễn ra từ %s  đến %s. Trong thời gian này đại hiệp đánh {{Nhím béo phì}} sẽ có thể nhận được nhiều phần thưởng hấp dẫn. {{Nhím béo phì}} xuất hiện ở 7 Đại thành thị và 8 Tân thủ thôn. Mỗi ngày đại hiệp chỉ có thể săn tối đa 20 {{Nhím béo phì}}.", "19/06/2009", "19/07/2009");
	tinsert(tbSay, 1, "<dec><npc>"..szTitle)
	tinsert(tbSay, "Kết thúc đối thoại/OnCancel")
	CreateTaskSay(tbSay);
end


function tbBirthday0905:OnDailogMain5()
	if (self:IsActDate() ~= 1) then
		return Talk(1, "", "Hoạt động đã kết thúc.");
	end
	local tbSay = {};
	local szTitle = format("Hoạt động {{hỗ trợ tân thủ}} diễn ra từ %s đến %s. Trong thời gian này các vị đại hiệp có cấp độ trong khoảng từ 1-79 có thể tại 8 tân thủ thôn ở NPC {{Chiến Tâm tôn giả}} gần Lễ Quan nhận {{Hỗ trợ tân thủ}} và tham gia hoạt động {{Hỗ trợ tân thủ}}. Tham gia hoạt động hỗ trợ tân thủ thì các vị đại hiệp sẽ gặp nhiều thuận lợi khi hành hiệp  trên giang hồ.", "19/06/2009", "19/07/2009");
	tinsert(tbSay, 1, "<dec><npc>"..szTitle)
	tinsert(tbSay, "Kết thúc đối thoại/OnCancel")
	CreateTaskSay(tbSay);
end

