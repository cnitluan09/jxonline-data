-- 终极任务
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

Task = {
	m_Steps = {},
	m_Index = 0,
}

function Task:New()
	local tb = clone(Task)
	tb:AddStep(clone(Step1))
	tb:AddStep(clone(Step2))
	tb:AddStep(clone(Step3))
	tb:AddStep(clone(Step4))
	tb:AddStep(clone(Step5))
	tb:AddStep(clone(Step6))
	return tb
end

function Task:Start(maze, room)
	self.m_Maze = maze
	self.m_Room = room
	self.m_Pos = PositionList:GetPosition(room.m_Row, room.m_Col)
	self:Proceed()
end

function Task:Close(maze, room)
end

function Task:Destroy()
	if (self.m_Steps ~= nil) then
		for i = 1, getn(self.m_Steps) do
			self.m_Steps[i]:Destroy()
		end
		self.m_Steps = nil
		self.m_Index = 0
	end
end

function Task:IterPlayers(obj, func)
	self.m_Room:IterPlayers(obj, func)
end

function Task:AddStep(step)
	tinsert(self.m_Steps, step)
end

function Task:Proceed()
	if (self.m_Index > 0) then
		self.m_Steps[self.m_Index]:Close(self)
	end
	self.m_Index = self.m_Index + 1
	local step = self.m_Steps[self.m_Index]
	if (step ~= nil) then
		step:Start(self)
	else
		self.m_Room:FinishTask()
		-- DEBUG
		print("Task finished!")
	end
end

function Task:GetPosition()
	return PositionList:GetPosition(self.m_Room.m_Row, self.m_Room.m_Col)
end

function Task:GetMapId()
	return self.m_Maze.m_MapId
end

function Task:GetPlayerList()
	return self.m_Maze:GetPlayerList()
end

-- 第一步
-- 开始：出现钰龙护法和男女钰龙弟子
-- 完成：击败所有男女钰龙弟子
Step1 = {
	m_Yulongdizi = {},
	m_DiziCount = 0
}

function Step1:Start(task)
	local pos = task:GetPosition()
	local index = DlgNpcList:AddNpc("Ngọc Long Hộ Pháp",
		NPCID_YULONGHUFA,
		task:GetMapId(),
		pos.yulonghufa.x,
		pos.yulonghufa.y,
		self)
	if (index > 0) then
		SetNpcKind(index, 3)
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
		DlgNpcList:DelNpc(self.m_NpcIndex)
		self.m_NpcIndex = 0
	end
	if (self.m_Yulongdizi ~= nil) then
		for index, flag in self.m_Yulongdizi do
			if (flag ~= nil and index > 0) then
				FightNpcList:DelNpc(index)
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
		local index = FightNpcList:AddNpc(name, npcid, mapid, pt.x, pt.y, self)
		if (index > 0) then
			self.m_Yulongdizi[index] = 1
			self.m_DiziCount = self.m_DiziCount + 1
			-- DEBUG
			print(format("AddNpc: name(%s), index(%d), total_count(%d)", name, index, self.m_DiziCount))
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

function Step1:OnDeath(killer, npcindex)
	if (self.m_Yulongdizi[npcindex] ~= nil) then
		-- DEBUG
		AddOwnExp(10000000)
		print(format("DelNpc: name(%s), index(%d), left_count(%d)", GetNpcName(npcindex), npcindex, self.m_DiziCount - 1))
		FightNpcList:DelNpc(npcindex, 1)
		self.m_Yulongdizi[npcindex] = nil
		self.m_DiziCount = self.m_DiziCount - 1
		if (self.m_DiziCount <= 0) then
			self.m_Task:Proceed()
		end
	end
end

-- 第二步
-- 开始：出现龙九天（对话NPC）和8个酒杯（对话NPC）
-- 完成：所有人都点了酒杯
Step2 = {
	m_Cups = {},
	m_Boss = 0,
}

function Step2:Start(task)
	local mapid = task:GetMapId()
	local pos = task:GetPosition()
	local boss = DlgNpcList:AddNpc("Long Cửu Thiên",
					NPCID_DIALOGBOSS,
					mapid,
					pos.boss.x,
					pos.boss.y)
	if (boss > 0) then
		SetNpcKind(boss, 3)
		SyncNpc(boss)
		NpcChat(boss, "<color=yellow>các vị quả nhiên là những anh hùng kiệt xuất, quả nhiên có thể vượt qua được trùng trùng lớp lớp những khảo nghiệm để đến trước mặt của ta đây. Đỉnh Ngọc Long của Ngọc Long Sơn Trang có nguồn từ trong mây mà xuống, Hiệt Thiên Địa Chi Linh Khí, Đắc Nhật Nguyệt Chi Thanh Hoa, mặc dù Quỳnh Tương Ngọc Lộ không bằng một phần, lấy Nhưỡng Tửu này tên là Long Tuyền. Trước khi bắt đầu thí luyện cuối cùng, xin hãy cho ta lấy rượu này kính các vị một ly, chúc các vị vượt ải thuận lợi. <color>")
		for i = 1, 8 do
			local pt = pos.cups[i]
			local index = DlgNpcList:AddNpc("Long Mạch Tửu",
								NPCID_CUP,
								mapid,
								pt.x,
								pt.y,
								self,
								i)
			if (index > 0) then
				self.m_Cups[i] = index
			end
		end
		self.m_Boss = boss
		self.m_Task = task
		local choices = {}
		local players = self.m_Task:GetPlayerList()
		for i = 1, getn(players) do
			choices[players[i]] = 0
		end
		self.m_Choices = choices
		self.m_ChoiceCount = getn(players)
		-- DEBUG
		print(format("PlayerCount:%d", getn(players)))
	end
end

function Step2:Close(task)
	self:Clear()
	-- TODO
end

function Step2:Destroy()
	self:Clear()
end

function Step2:Clear()
	if (self.m_Cups ~= nil) then
		for i, index in self.m_Cups do
			if (index > 0) then
				DlgNpcList:DelNpc(index)
			end
		end
		self.m_Cups = nil
	end
	if (self.m_Boss > 0) then
		DlgNpcList:DelNpc(self.m_Boss)
		self.m_Boss = 0
	end
end

function Step2:Say(player, i)
	if (not self.m_Choices) then
		return
	end
	local name = player:GetName()
	local flag = self.m_Choices[name]
	if (flag ~= 0) then
		return
	end
	self.m_Choices[name] = 1
	self.m_ChoiceCount = self.m_ChoiceCount - 1
	if (self.m_ChoiceCount <= 0) then
		self.m_Task:Proceed()
	end
	self:DelCup(i)
end

function Step2:DelCup(index)
	if (self.m_Cups ~= nil) then
		local npc = self.m_Cups[index]
		if (npc > 0) then
			DlgNpcList:DelNpc(npc)
			self.m_Cups[index] = 0
		end
	end
end

-- 第三步
-- 开始：龙九天变为战斗NPC（龙老虎技能）
-- 完成：打到低于50%生命
Step3 = {}

function Step3:Start(task)
	-- DEBUG
	print("Step3:Start()")
	local mapid = task:GetMapId()
	local pos = task:GetPosition()
	local boss = FightNpcList:AddNpc("Long Cửu Thiên", NPCID_DIALOGBOSS, mapid, pos.boss.x, pos.boss.y, self, nil, 1, 1)
	if (boss > 0) then
		-- TODO 龙老虎技能
		SyncNpc(boss)
		NpcChat(boss, "<color=yellow>bây giờ các vị đã đối diện với thí luyện cuối cùng rồi, chỉ cần đánh bại ta và vợ của ta, có thể nhận được trang bị cao cấp nhất và vinh dự cao quý nhất.<color>")
		self.m_Boss = boss
		self.m_Timer = TimerList:AddTimer(self, 9)
		-- TODO: 定时器
	end
	self.m_Task = task
end

function Step3:Close(task)
	self:Clear()
	self.m_Task = nil
end

function Step3:Destroy()
	self:Clear()
end

function Step3:OnDeath()
	self:Clear(1)
	if (self.m_Task ~= nil) then
		self.m_Task:Proceed()
	end
end

function Step3:OnTime()
	if (self.m_Boss ~= nil and self.m_Task ~= nil) then
		local cur_life = NPCINFO_GetNpcCurrentLife(self.m_Boss)
		local max_life = NPCINFO_GetNpcCurrentMaxLife(self.m_Boss)
		if (cur_life < max_life * 0.5) then
			self.m_Timer = nil
			self.m_Task:Proceed()
			return 0
		end
	end
	return 1
end

function Step3:Clear(flag)
	if (self.m_Timer ~= nil) then
		TimerList:DelTimer(self.m_Timer)
		self.m_Timer = nil
	end
	if (self.m_Boss ~= nil) then
		FightNpcList:DelNpc(self.m_Boss, flag)
		self.m_Boss = nil
	end
end

-- 第四步
-- 开始：出现3个一模一样的龙九天（龙老虎技能），其中随机一个是真的
-- 完成：把真的打到40%的血时才会进入下一步
Step4 = {}

function Step4:Start(task)
	local mapid = task:GetMapId()
	local pos = task:GetPosition()
	local tb = {}
	for i = 1, 3 do
		local idx = self:AddBoss(mapid, pos.bosses[i], i)
		tinsert(tb, idx)
	end
	self.m_Bosses = tb
	self.m_BossIndex = random(1, getn(tb))
	self.m_Timer = TimerList:AddTimer(self, 9)
	self.m_Task = task
	-- DEBUG
	print(format("[MAZE]Step4: boss(%d), index(%d), count(%d)", self.m_Bosses[self.m_BossIndex], self.m_BossIndex, getn(tb)))
end

function Step4:Close(task)
	self:Clear()
end

function Step4:Destroy()
	self:Clear()
end

function Step4:Clear()
	if (self.m_Bosses ~= nil) then
		for _, index in self.m_Bosses do
			if (index > 0) then
				FightNpcList:DelNpc(index)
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

function Step4:OnTime()
	if (self.m_BossIndex ~= nil) then
		local npc = self.m_Bosses[self.m_BossIndex]
		local cur_life = NPCINFO_GetNpcCurrentLife(npc)
		local max_life = NPCINFO_GetNpcCurrentMaxLife(npc)
		if (cur_life < max_life * 0.4) then
			self.m_Timer = nil
			self.m_Task:Proceed()
			return 0
		end
	end
	return 1
end

function Step4:OnDeath(killer, npc, index)
	-- DEBUG
	print(format("[MAZE]Step4:OnDeath(%d,%d,%d)", killer, npc, index))
	if (self.m_Timer ~= nil) then
		TimerList:DelTimer(self.m_Timer)
		self.m_Timer = nil
	end
	FightNpcList:DelNpc(self.m_Bosses[index], 1)
	self.m_Bosses[index] = 0
	if (self.m_BossIndex ~= nil and self.m_BossIndex == index) then
		-- DEBUG
		print("[MAZE]real boss is down!")
		self.m_Task:Proceed()
		self.m_BossIndex = nil
	end
end

function Step4:AddBoss(mapid, pt, param)
	local boss = FightNpcList:AddNpc("Long Cửu Thiên", NPCID_DIALOGBOSS, mapid, pt.x, pt.y, self, param, 1, 1)
	if (boss > 0) then
		-- TODO 龙老虎技能
		SyncNpc(boss)
		NpcChat(boss, "<color=yellow>xem ra ta đã đánh giá thấp các ngươi rồi, hãy xem ta đây Bách Biến Ma Thân!<color>.")
		return boss
	else
		return 0
	end
end

-- 第五步
-- 开始：龙九天（对话NPC）说话，凤玲珑出现
-- 完成：显示完对话N秒后
Step5 = {}
function Step5:Start(task)
	local pos = task:GetPosition()
	local mapid = task:GetMapId()
	local boss = FightNpcList:AddNpc("Long Cửu Thiên", NPCID_DIALOGBOSS, mapid, pos.boss.x, pos.boss.y, self)
	if (boss > 0) then
		SetNpcKind(boss, 3)
		SyncNpc(boss)
		local delay = 4
		local seconds = 0
		NpcChat(boss, "<color=yellow>các vị quả là những cao thủ võ lâm trăm năm mới gặp một lần, quả nhiên đánh bại được Bách Biến Ma Thân của ta. Nói thật với các vị nhé, chủ nhân đích thực của Ngọc Long Sơn Trang vẫn là Vương Quốc Đại Kim, Tống Triều bị diệt vong chỉ là chuyện sớm hay muộn mà thôi, các vị phải hy sinh vô ích chi bằng gia nhập vào Bổn Sơn Trang vì Đại Kim mà hiến sức, sau này vinh hoa phú quý tha hồ mà tận hưởng, không biết ý của các vị thế nào? <color>")
		seconds = seconds + delay
		NpcChat(boss, "<color=yellow>Các vị đã ngoan cố như vậy thì đừng có trách ta hạ thủ không lưu tình, vừa rồi các vị đã uống Long Tuyền Mỹ Tửu ta đã hạ Kim Tàm Tuyệt Mệnh Độc vào trong đó, chỉ cần vợ của ta điều khiển Độc Cổ, thì các vị sống không ra sống chết không ra chết., ha ha ha ha <color>!", seconds)
		seconds = seconds + delay
		NpcChat(boss, "<color=yellow>Lung Linh, ra tay đi, để cho cái thứ ngoan cố không chịu tỉnh ngộ này nếm mùi đau khổ!<color>", seconds)
		seconds = seconds + delay
		NpcChat(boss, "<color=yellow>Lung Linh, Lung Linh, sao ngươi còn chưa đi ra nữa hả? Nhanh hủy hoại độc tuyệt mệnh của ngươi đi, ta chịu không nổi nữa rồi!<color>", seconds)
		self.m_Timer = TimerList:AddTimer(self, (seconds + 1) * 18, 1)
		self.m_Boss = boss
		self.m_Task = task
		self.m_MapId = mapid
		self.m_Pos = pos
	end
end

function Step5:Close(task)
	self:Clear()
end

function Step5:Destroy()
	self:Clear()
end

function Step5:Clear()
	if (self.m_Timer ~= nil) then
		TimerList:DelTimer(self.m_Timer)
		self.m_Timer = nil
	end
	if (self.m_Boss ~= nil) then
		FightNpcList:DelNpc(self.m_Boss)
		self.m_Boss = nil
	end
	if (self.m_Girl ~= nil) then
		DlgNpcList:DelNpc(self.m_Girl)
		self.m_Girl = nil
	end
end

function Step5:OnTime(id)
	if (id == 1) then
		local girl = DlgNpcList:AddNpc("Phượng Lung Linh", NPCID_FENGLINGLONG, self.m_MapId, self.m_Pos.fenglinglong.x, self.m_Pos.fenglinglong.y)
		if (girl > 0) then
			SetNpcKind(girl, 3)
			SyncNpc(girl)
			NpcChat(girl, "<color=yellow>Đại hiệp, ngươi vì sao còn chưa giác ngộ, ngươi lấy những trang bị cao cấp để làm mồi nhử, lấy việc thí luyện Kiếm Gia để vang danh, đã sát hại biết bao nhiêu võ lâm nhân sỹ rồi, ngươI hà tất phải làm chó dẫn đường cho bon người Kim kia chứ ? Hôm nay ta quyết không thể để cho ngươi tiếp tục làm những chuyện sai trái như vậy nữa<color>.")
			NpcChat(self.m_Boss, "<color=yellow>Lung Linh, ngươi, ngươi <color>")
			self.m_Girl = girl
		end
		self.m_Timer = TimerList:AddTimer(self, 2 * 18, 2)
		return 0
	elseif (id == 2) then
		FightNpcList:DelNpc(self.m_Boss)
		self.m_Boss = FightNpcList:AddNpc("Long Cửu Thiên", NPCID_FIGHTBOSS, self.m_MapId, self.m_Pos.boss.x, self.m_Pos.boss.y, self)
		-- TODO: 霍克技能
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

function Step5:AddBlood(player)
	-- 慈航普渡
	player:CastSkill(93, 20)
end

function Step5:OnDeath()
	if (self.m_Timer ~= nil) then
		TimerList:DelTimer(self.m_Timer)
		self.m_Timer = nil
	end
	if (self.m_Boss ~= nil) then
		FightNpcList:DelNpc(self.m_Boss, 1)
		self.m_Boss = nil
	end
	self.m_Task:Proceed()
end

-- DEBUG
--for i = 1, 49 do
--	TaskList:RegisterTask(i, Task)
--end
