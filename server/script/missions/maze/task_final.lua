-- 终极任务
Include("\\script\\missions\\maze\\task.lua")
Include("\\script\\global\\dlgnpc_list.lua")
Include("\\script\\global\\fightnpc_list.lua")
Include("\\script\\lib\\timerlist.lua")



IL("NPCINFO")

NPCID_YULONGHUFA 	= 1628	-- 钰龙护法
NPCID_YULONGBOY		= 1629	-- 钰龙男弟子
NPCID_YULONGGIRL	= 1630	-- 钰龙女弟子
NPCID_DIALOGBOSS	= 1625	-- 龙九天（对话）
NPCID_CUP			= 1627	-- 酒杯	
NPCID_FIGHTBOSS		= 1657	-- 龙九天（战斗）
NPCID_FENGLINGLONG	= 1626	-- 凤玲珑
DEATH_YULONGDIZI	= 1

STR_YULONGHUFA = "Muốn gặp được Trang Chủ bắt buộc phải bước qua cửa của ta trước, xin hãy ra tay đi!"

pTask = Task:New(49)

function pTask:InitStep()
end


-- 第一步
-- 开始：出现钰龙护法和男女钰龙弟子
-- 完成：击败所有男女钰龙弟子
Step1 = Step:New()
Step1.m_Yulongdizi = {}
Step1.m_DiziCount = 0
function Step1:Start(task)
	local pos = task:GetPosition()
	local index = DlgNpcManager:AddNpc("Ngọc Long Hộ Pháp",
		NPCID_YULONGHUFA,
		task:GetMapId(),
		pos.yulonghufa.x,
		pos.yulonghufa.y,
		self)
	if (index > 0) then
		local nNpcIndex = DlgNpcManager:GetNpcIndex(index)
		SetNpcKind(nNpcIndex, 3)
		self.m_NpcIndex = index
	end
	self.m_Task = task
	self.m_SayOnce = 0
end

function Step1:Close(task)
	self:ClearNpc()
end

function Step1:Destroy()
	self:ClearNpc()
end

function Step1:ClearNpc()
	if (self.m_NpcIndex > 0) then
		DlgNpcManager:DelNpc(self.m_NpcIndex)
		self.m_NpcIndex = 0
	end
	if (self.m_Yulongdizi ~= nil) then
		for i = 1, getn(self.m_Yulongdizi) do
			local nIndex = self.m_Yulongdizi[i]
			if (nIndex > 0) then
				FightNpcManager:DelNpc(nIndex)
			end
		end
		self.m_Yulongdizi = nil
		self.m_DiziCount = 0
	end
end

function Step1:AddYulongdizi(pts, name, npcid)
	local mapid = self.m_Task:GetMapId()
	for i = 1, 10 do
		local pt = pts[i]
		local nParam = getn(self.m_Yulongdizi) + 1
		local nIndex = FightNpcManager:AddNpc(name, npcid, mapid, pt.x, pt.y, self, nParam, 1, 1)
		tinsert(self.m_Yulongdizi, nIndex)
		if (nIndex > 0) then
			self.m_DiziCount = self.m_DiziCount + 1
		end
	end
end

function Step1:Say(player)
	player:Say("Muốn gặp được Trang Chủ bắt buộc phải bước qua cửa của ta trước, xin hãy ra tay đi!")
	if (self.m_SayOnce == 0) then
		local pos = self.m_Task:GetPosition()
		self:AddYulongdizi(pos.yulongboys, "Ngọc Long Nam Đệ Tử", NPCID_YULONGBOY)
		self:AddYulongdizi(pos.yulonggirls, "Ngọc Long Nữ Đệ Tử", NPCID_YULONGGIRL)
		self.m_SayOnce = 1
	end
end

function Step1:OnDeath(nKilled, pPlayer, nParam)
	self.m_Yulongdizi[nParam] = 0
	self.m_DiziCount = self.m_DiziCount - 1
	if (self.m_DiziCount <= 0) then
		self.m_Task:Proceed()
	end
end

-- 第二步
-- 开始：龙九天变为战斗NPC（龙老虎技能）
-- 完成：打到低于50%生命

Step2 = Step:New()
function Step2:Start(task)
	local mapid = task:GetMapId()
	local pos = task:GetPosition()
	local boss = FightNpcManager:AddNpc("Long Cửu Thiên", NPCID_DIALOGBOSS, mapid, pos.boss.x, pos.boss.y, self, nil, 1, 1)
	if (boss > 0) then
		local nNpcIndex = FightNpcManager:GetNpcIndex(boss)
		SyncNpc(nNpcIndex)
		NpcChat(nNpcIndex, "<color=yellow>Các vị quả là nhân trung long phượng, quả nhiên có thể vượt qua được trùng trùng nguy hiểm để đến đây gặp ta. Hiện tại các vị đang phảI đối mặt với thí luyện cuối cùng, chỉ cần đánh bại ta và Thê Tử của ta, thì có thể nhận được trang bị cực phẩm nhất và có uy danh cao quý nhất. <color>")
		self.m_Boss = boss
		self.m_Timer = TimerList:AddTimer(self, 9)
	end
	self.m_Task = task
	self.m_MapId = mapid
end

function Step2:Close(task)
	self:Clear()
	self.m_Task = nil
end

function Step2:Destroy()
	self:Clear()
end

function Step2:OnDeath()
	self.m_Boss = nil
	self:Clear()
	if (self.m_Task ~= nil) then
		self.m_Task:Proceed()
	end
end

function Step2:OnTime()
	if (self.m_Boss ~= nil and self.m_Task ~= nil) then
		local nNpcIndex = FightNpcManager:GetNpcIndex(self.m_Boss)
		local cur_life = NPCINFO_GetNpcCurrentLife(nNpcIndex)
		local max_life = NPCINFO_GetNpcCurrentMaxLife(nNpcIndex)
		if (cur_life < max_life * 0.5) then
			self.m_Timer = nil
			self.m_Task:Proceed()
			return 0
		end
	end
	return 1
end

function Step2:Clear()
	if (self.m_Timer ~= nil) then
		TimerList:DelTimer(self.m_Timer)
		self.m_Timer = nil
	end
	if (self.m_Boss ~= nil) then
		FightNpcManager:DelNpc(self.m_Boss)
		self.m_Boss = nil
	end
end

-- 第三步
-- 开始：出现3个一模一样的龙九天（龙老虎技能），其中随机一个是真的
-- 完成：把真的打到40%的血时才会进入下一步
Step3 = Step:New()

function Step3:Start(task)
	local mapid = task:GetMapId()
	local pos = task:GetPosition()
	local tb = {}
	self.m_BossIndex = random(1, 3)
	for i = 1, 3 do
		local idx = self:AddBoss("Long Cửu Thiên", mapid, pos.bosses[i], i)
		tinsert(tb, idx)
	end
	self.m_Bosses = tb
	self.m_Timer = TimerList:AddTimer(self, 9)
	self.m_Task = task
	self.m_MapId = mapid
end

function Step3:Close(task)
	self:Clear()
end

function Step3:Destroy()
	self:Clear()
end

function Step3:Clear()
	if (self.m_Bosses ~= nil) then
		for i = 1, getn(self.m_Bosses) do
			local nIndex = self.m_Bosses[i]
			if (nIndex > 0) then
				FightNpcManager:DelNpc(nIndex)
			end
		end
		self.m_Bosses = nil
	end
	if (self.m_Timer ~= nil) then
		TimerList:DelTimer(self.m_Timer)
		self.m_Timer = nil
	end
	self.m_BossIndex = nil
end

function Step3:OnTime()
	if (self.m_BossIndex ~= nil) then
		local npc = self.m_Bosses[self.m_BossIndex]
		local nNpcIndex = FightNpcManager:GetNpcIndex(npc)
		local cur_life = NPCINFO_GetNpcCurrentLife(nNpcIndex)
		local max_life = NPCINFO_GetNpcCurrentMaxLife(nNpcIndex)
		if (cur_life < max_life * 0.4) then
			self.m_Timer = nil
			self.m_Task:Proceed()
			return 0
		end
	end
	return 1
end

function Step3:OnDeath(killed, player, index)
	self.m_Bosses[index] = 0
	if (index == self.m_BossIndex) then
		if (self.m_Timer ~= nil) then
			TimerList:DelTimer(self.m_Timer)
			self.m_Timer = nil
		end
		self.m_BossIndex = nil
		self.m_Task:Proceed()
	end
end

function Step3:AddBoss(name, mapid, pt, param)
	local boss = FightNpcManager:AddNpc(name, NPCID_DIALOGBOSS, mapid, pt.x, pt.y, self, param, 1, 1)
	if (boss > 0) then
		local nNpcIndex = FightNpcManager:GetNpcIndex(boss)
		SyncNpc(nNpcIndex)
		NpcChat(nNpcIndex, "<color=yellow>Xem ra ta bại dưới tay của các ngươi rồi, hãy xem ' Bách Biến Ma Thân' của ta đây ! <color>")
		return boss
	else
		return 0
	end
end

-- 第四步
-- 开始：龙九天（对话NPC）说话，凤玲珑出现
-- 完成：显示完对话N秒后
Step4 = Step:New()
function Step4:Start(task)
	local pos = task:GetPosition()
	local mapid = task:GetMapId()
	local boss = FightNpcManager:AddNpc("Long Cửu Thiên", NPCID_DIALOGBOSS, mapid, pos.boss.x, pos.boss.y, self, nil, 1, 1)
	if (boss > 0) then
		local nNpcIndex = FightNpcManager:GetNpcIndex(boss)
		SetNpcKind(nNpcIndex, 3)
		SyncNpc(nNpcIndex)
		local delay = 4
		local seconds = 0
		NpcChat(nNpcIndex, "<color=yellow>Các vị quả là những cao thủ mà trăm năm ta mới được gặp một lần, quả nhiên đã đánh bại được Bách Biến Ma Thân của ta. Không giấu gì các vị, Chủ nhân đích thực của Ngọc Long Sơn Trang chính là Quốc Vương của Đại Kim, Triều Tốngsớm muộn cũng bị diệt vong chỉ là chuyện của thời gian mà thôi, các vị hà tất phải hy sinh một cách vô ích như vậy chi bằng gia nhập vào Bổn Sơn Trang mà giúp sức phò trợ Đại Kim, sau này thành đại nghiệp thì tiền tài phú quý sẽ thuộc về các vị! Không biết ý của các vị thế nào? <color>")
		seconds = seconds + delay
		NpcChat(nNpcIndex, "<color=yellow>Nếu như các vị vẫn cứng đầu cố chấp như vậy, thì đừng có trách ta hạ thủ không lưu tình, các ngươi đã bị ta hạ một độc cổ gọi là Kim Tàm Tuyệt Mệnh Cổ, chỉ cần Thê Tử của ta vẫy tay một cái thì Cổ Độc sẽ phát ra, đến lúc đó các ngươi sống không bằng sống chết không bằng chết, ha ha ha! <color>", seconds)
		seconds = seconds + delay
		NpcChat(nNpcIndex, "<color=yellow>Linh Lung, ra tay đi, hãy cho cái bọn người ngoan cố này nếm mùi lợi hại của ta! <color>", seconds)
		seconds = seconds + delay
		NpcChat(nNpcIndex, "<color=yellow>Lung Linh, Lung Linh, ngươi đâu rồi còn không ra tay đi? nhanh phát động Cổ Độc của ngươi đi, ta chịu không nỗi bọn người này nữa rồi! <color>", seconds)
		self.m_Timer = TimerList:AddTimer(self, (seconds + 1) * 18, 1)
		self.m_Boss = boss
		self.m_Task = task
		self.m_MapId = mapid
		self.m_Pos = pos
	end
end

function Step4:Close(task)
	self:Clear()
end

function Step4:Destroy()
	self:Clear()
end

function Step4:Clear()
	if (self.m_Timer ~= nil) then
		TimerList:DelTimer(self.m_Timer)
		self.m_Timer = nil
	end
	if (self.m_Boss ~= nil) then
		FightNpcManager:DelNpc(self.m_Boss)
		self.m_Boss = nil
	end
	if (self.m_Girl ~= nil) then
		DlgNpcManager:DelNpc(self.m_Girl)
		self.m_Girl = nil
	end
end

function Step4:OnTime(id)
	if (id == 1) then
		local girl = DlgNpcManager:AddNpc("Phượng Lung Linh", NPCID_FENGLINGLONG, self.m_MapId, self.m_Pos.fenglinglong.x, self.m_Pos.fenglinglong.y)
		if (girl > 0) then
			self.m_Girl = girl
			local nGirlIndex = DlgNpcManager:GetNpcIndex(girl)
			SetNpcKind(nGirlIndex, 3)
			SyncNpc(nGirlIndex)
			NpcChat(nGirlIndex, "<color=yellow>Thiên Ca, tại sao huynh còn chưa tỉnh ngộ lại, bao năm nay huynh luôn lấy những trang bị tốt để dụ dỗ các hão hán giang hồ, lấy Kiếm Gia để làm vang danh thiên hạ, giết hại không biết bao nhiêu võ lâm cao thủ, vì sao huynh vẫn cứ suốt đời làm chó dẫn đường cho bọn người Kim như vậy? Hôm nay muội không thể tiếp tục để cho huynh phải tội lại chồng lên tội được nữa<color>")
			local nBoyIndex = FightNpcManager:GetNpcIndex(self.m_Boss)
			NpcChat(nBoyIndex, "<color=yellow>Linh Lung, ngươi, ngươi ! <color>")
		end
		self.m_Timer = TimerList:AddTimer(self, 2 * 18, 2)
		return 0
	elseif (id == 2) then
		FightNpcManager:DelNpc(self.m_Boss)
		self.m_Boss = FightNpcManager:AddNpc("Long Cửu Thiên", NPCID_FIGHTBOSS, self.m_MapId, self.m_Pos.boss.x, self.m_Pos.boss.y, self, nil, 1, 1)
		self.m_Timer = TimerList:AddTimer(self, 18 * 5, 3)
		return 0
	elseif (id == 3) then
		-- 给玩家加血
		self.m_Task:IterPlayers(self, self.AddBlood)
		return 1
	else
		return 0
	end
end

function Step4:AddBlood(player)
	-- 慈航普渡
	player:CastSkill(93, 20)
end

function Step4:OnDeath()
	if (self.m_Timer ~= nil) then
		TimerList:DelTimer(self.m_Timer)
		self.m_Timer = nil
	end
	self.m_Boss = nil
	self.m_Task:Proceed()
end

pTask:AddStep(clone(Step1))
pTask:AddStep(clone(Step2))
pTask:AddStep(clone(Step3))
pTask:AddStep(clone(Step4))
