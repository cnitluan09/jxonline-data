-- 文件名　：event.lua
-- 创建者　：zhongchaolong
-- 创建时间：2008-01-17 14:48:26
--队长组队(8人) 跟 NPC北斗老人对话以及接受任务
Include("\\script\\event\\springfestival08\\lib\\compose.lua")
Include("\\script\\event\\springfestival08\\lib\\addaward.lua")
Include("\\script\\event\\springfestival08\\allbrother\\taskhead.lua")
Include("\\script\\lib\\pay.lua")
Include("\\script\\lib\\log.lua")
allbrother_0801_tbLingPai = 
	{
		{szName="Thiên Xu Lệnh", tbProp={6, 1, 1643, 1, 0, 0}, },
		{szName="Thiên Toàn Lệnh", tbProp={6, 1, 1644, 1, 0, 0}, },
		{szName="Thiên Cơ Lệnh", tbProp={6, 1, 1645, 1, 0, 0}, },
		{szName="Thiên Quyền Lệnh", tbProp={6, 1, 1646, 1, 0, 0}, },
		{szName="Ngọc Hoành Lệnh", tbProp={6, 1, 1647, 1, 0, 0}, },
		{szName="Khai Dương Lệnh", tbProp={6, 1, 1648, 1, 0, 0}, },
		{szName="Dao Quang Lệnh", tbProp={6, 1, 1649, 1, 0, 0}, },
		{szName="Thất Tinh Lệnh", tbProp={6, 1, 1650, 1, 0, 0}, },
	}

function allbrother_0801_main()
	local nDate = tonumber(GetLocalDate("%y%m%d"))
	
	
	if allbrother_0801_IsAct() ~= 1 then
		Say(format("Xin lỗi, <color=yellow>%s<color> hoạt động đã kết thúc, đa tạ đã tham gia hoạt động.",allbrother_0801_szActName), 0)
		return 0;
	end
	
	local szTitle = "Xin chào, tại hạ là truyền nhân của Bắc Đẩu Môn, chẳng hay các hạ cần gì?";
	local tbOpt = 
	{
		"Tại hạ và các huynh đệ muốn tiếp nhận nhiệm vụ./allbrother_0801_WantTask",
		"Tại hạ đã hoàn thành nhiệm vụ của tiền bối./allbrother_0801_TaskPersonTaskAward",
		"Tại hạ cùng các huynh đệ đã hoàn thành nhiệm vụ của tiền bối./allbrother_0801_TeamTaskAward",
		"Thật áy náy, phiền lão nói lại 1 lần nữa nhiệm vụ./allbrother_0801_QueryPersonTask",
		"Tại hạ không thể hoàn thành nhiệm vụ cá nhân lần này./allbrother_0801_CancelTask",
		"Tại hạ cáo từ./OnCancel"
	}
	Say(szTitle, getn(tbOpt), tbOpt)
end

--某个人执行某个函数
function allbrother_0801_PlayerDo(nPlayerIdx,fun,...)
	local nOldPlayer = PlayerIndex;
	PlayerIndex = nPlayerIdx
	local re = call(fun, arg);
	PlayerIndex = nOldPlayer;
	return re
end

--查询个人任务
function allbrother_0801_QueryPersonTask()
	local nTaskState	= GetTask(TSK_allbrother_0801_TaskState)
	if allbrother_0801_CheckTaskState() == 0 then
		Say("Các hạ vẫn chưa nhận nhiệm vụ.", 0)
	else
		if nTaskState > 1073741824 then
			nTaskState = nTaskState - 1073741824
		end
		Say(format("Nhiệm vụ hiện tại là: %s", allbrother_0801_tbTaskList[nTaskState].szShow), 0)
	end
	
end

--队伍想接任务
function allbrother_0801_WantTask()
	local nTeamSize = GetTeamSize()
	local i
	if IsCaptain() ~= 1 then
		Say("Việc này Phiền các hạ nhờ đội trưởng cùng ta bàn chuyện.", 0)
		return 0;
	end
	if nTeamSize < allbrother_0801_TeamSizeLimit then
		Say(format("Số thành viên trong tổ đội không đủ, xin hãy chiêu mộ thêm <color=yellow>%d<color> người nữa rồi quay lại đây ta giao cho nhiệm vụ.", allbrother_0801_TeamSizeLimit-nTeamSize), 0)
		return 0;
	end
	for i=1,nTeamSize do
		if not allbrother_0801_PlayerDo(GetTeamMember(i), allbrother_0801_islvl50) then
			Say("Tổ đội của bạn có người đẳng cấp chưa đạt 50 hoặc chưa nạp thẻ, không thể tiếp nhận nhiệm vụ.", 0)
			return 
		end
	end
	
	local nCount = allbrother_0801_CheckTeamTaskState();
	local tbTeamTask = {}
	if nCount == nTeamSize then
		for i=1,nTeamSize do
			local nTaskId = random(1,getn(allbrother_0801_tbTaskList))
			while tbTeamTask[nTaskId] == 1 do
				nTaskId = random(1,getn(allbrother_0801_tbTaskList))
			end
			tbTeamTask[nTaskId] = 1
			allbrother_0801_PlayerDo(GetTeamMember(i), allbrother_0801_AcceptTask, nTaskId)
		end
	else
		Say("Tổ đội của bạn có người chưa hoàn thành nhiệm vụ hoặc đã làm hết nhiệm vụ rồi .", 0)
	end
	tbLog:PlayerActionLog("TinhNangKey","NhanNhiemVuBacDau")
end


--检查 队伍内每个人的任务状态， 返回没接任务的人数
function allbrother_0801_CheckTeamTaskState()
	local nTeamSize = GetTeamSize()
	local nCount = 0;
	for i=1,nTeamSize do
		nCount = nCount + allbrother_0801_PlayerDo(GetTeamMember(i), allbrother_0801_CheckTaskState)
	end
	return nTeamSize-nCount;
end

--检查一个人的任务状态 0为没有任务，非零代表接受了哪种任务，如果任务已经超时，执行取消任务返回0 没有接任务
function allbrother_0801_CheckTaskState()
	local nTaskState	= GetTask(TSK_allbrother_0801_TaskState)
	local nTaskLimit	= GetTask(TSK_allbrother_0801_TaskLimit)
	local nTaskTime		= GetTask(TSK_allbrother_0801_TaskTime)
	local nDate			= tonumber(GetLocalDate("%y%m%d"))
	
	if nTaskState == 0 then --没有接任务
		if nDate ~= floor(nTaskLimit/256) then --如果不是今天 ，计数清零
			nTaskLimit = nDate * 256
			SetTask(TSK_allbrother_0801_TaskLimit, nTaskLimit)
		end
		if mod(nTaskLimit, 256) < TSKV_allbrother_0801_TaskLimit then --并且今天还能接
			return 0
		else
			Msg2Team(format("%s Hôm nay đã tiếp nhận %d lần nhiệm vụ cá nhân, hôm sau quay lại nhé.", GetName(), TSKV_allbrother_0801_TaskLimit))
			return 1;
		end
	else --接了任务，看是否超时
		if nTaskTime + TSKV_allbrother_0801_TaskTime <= GetCurServerTime() then --超时
			allbrother_0801_CancelTask()
			Msg2Team(format("%s Đã vượt quá thời gian quy định, nhiệm vụ bị hủy bỏ.", GetName()))
			Msg2Player(format("%s Đã vượt quá thời gian quy định, nhiệm vụ bị hủy bỏ.", GetName()))
			return 0;
		else --没有超时，说明已经接了任务
			Msg2Team(format("%s Đã tiếp nhận nhiệm vụ của Bắc Đẩu Lão Nhân.", GetName()))
			return 1;
		end
	end
end

--一个人接受任务的处理 给他一个nTaskId的任务，并且设置时间，个人任务次数+1
function allbrother_0801_AcceptTask(nTaskId)
	--设置人物身上 n任务状态
	SetTask(TSK_allbrother_0801_TaskState, nTaskId)
	SetTask(TSK_allbrother_0801_TaskLimit, GetTask(TSK_allbrother_0801_TaskLimit)+1)
	SetTask(TSK_allbrother_0801_TaskTime, GetCurServerTime())
	Msg2Player(format("Nhận được nhiệm vụ: %s", allbrother_0801_tbTaskList[nTaskId].szShow))
end



--队伍取消任务 
function allbrother_0801_TeamCancelTask()
	local nTeamSize = GetTeamSize()
	for i=1,nTeamSize do
		allbrother_0801_PlayerDo(GetTeamMember(i), allbrother_0801_CancelTask)
	end
end
--个人取消任务,任务状态设为0
function allbrother_0801_CancelTask()
	if GetTask(TSK_allbrother_0801_TaskState) == 0 then
		Say("Hiện tại, bạn vẫn chưa có nhiệm vụ à? Vượt quá thời gian quy định làm nhiệm vụ xem như nhiệm vụ bị hủy bỏ.", 0)
		return 0;
	end
	SetTask(TSK_allbrother_0801_TaskState, 0)
	Msg2Player("Hủy bỏ nhiệm vụ.")
end

--是否50级
function allbrother_0801_islvl50()
	if GetLevel() >= 50 and IsCharged() == 1 then
		return 1
	else 
		Msg2Team(format("%s Đẳng cấp chưa đạt 50 hoặc chưa nạp thẻ.",GetName()))
	end
end

function allbrother_0801_TaskPersonTaskAward() --
	local nTaskState	= GetTask(TSK_allbrother_0801_TaskState)
	local nTaskTime		= GetTask(TSK_allbrother_0801_TaskTime)
	local nTaskId		= 0;
	if nTaskState == 0 then
		Say("Bạn vẫn chưa tiếp nhận nhiệm vụ nào cả.",0)
		return	
	end
	if nTaskState < 1073741824 then
		if nTaskTime + TSKV_allbrother_0801_TaskTime <= GetCurServerTime() then --超时
			SetTask(TSK_allbrother_0801_TaskState, 0)
			Say("Xin chia buồn! Thời gian trôi qua thật nhanh, vẫn chưa hoàn thành, nhiệm vụ thất bại rồi.", 0)
			return
		end
		nTaskId = nTaskState
		if allbrother_0801_tbTaskList[nTaskId].nTaskType == 0 then 
			local tbAward = {0, allbrother_0801_TaskFindItemAward, 1}
			springfestival08_lib_material_compose({allbrother_0801_tbTaskList[nTaskId].tbList, tbAward, "Hoàn thành nhiệm vụ ", "Vật phẩm nhiệm vụ không đúng hoặc số lượng không đủ", "Nhiệm vụ sai"}, "Giao vật phẩm")
		else
			Say("Nhiệm vụ vẫn chưa hoàn thành", 0)	
		end
	else
		allbrother_0801_TaskFindNpcAward();
	end
	
	
	
end

function allbrother_0801_TaskFindItemAward(nTaskId)
	if allbrother_0801_CompleteTask() == 1 then
		return allbrother_0801_TaskFindNpcAward()
	end
end

--个人任务领奖，判断任务是否完成，是否超时，然后给物品，任务状态设置为0
function allbrother_0801_TaskFindNpcAward()
	
	local nExpAward = 0;
	local nTransCount = ST_GetTransLifeCount();
	
	if nTransCount == 0 then
		nExpAward = 5000000;
	elseif nTransCount == 1 then
		nExpAward = 9000000;
	elseif nTransCount >= 2 then
		nExpAward = 12000000;
	end
		
	local nTaskState	= GetTask(TSK_allbrother_0801_TaskState)
	local nTaskTime		= GetTask(TSK_allbrother_0801_TaskTime)
	local tbAward = 
	{
		{szName="Phúc Duyên Lộ (Đại) ", tbProp={6, 1, 124, 1, 0, 0}},
		{nExp = nExpAward},
	}
	if (nTaskState > 1073741824) then --相当于判断最高位设置是否为1
		SetTask(TSK_allbrother_0801_TaskState, 0)
		--是否超时
		if nTaskTime + TSKV_allbrother_0801_TaskTime <= GetCurServerTime() then --超时
			Say("Xin chia buồn! Thời gian trôi qua thật nhanh, vẫn chưa hoàn thành, nhiệm vụ thất bại rồi.", 0)
			return
		end
		--给奖励
		springfestival08_lib_AddAward(tbAward[2], allbrother_0801_szActName)
		
		local nCurRate = random(1,100)
		if nCurRate < 20 then
			springfestival08_lib_AddAward(tbAward[1], allbrother_0801_szActName)
		end
		
		nCurRate = random(1,getn(allbrother_0801_tbLingPai))
		springfestival08_lib_AddAward(allbrother_0801_tbLingPai[nCurRate], allbrother_0801_szActName)
		return 1;
	else
		Say("Bạn dường như vẫn chưa hoàn thành nhiệm vụ.", 0)
	end
end



function allbrother_0801_TeamTaskAward()
	local nTeamSize = GetTeamSize()
	if IsCaptain() ~= 1 then
		Say("Việc này Phiền các hạ nhờ đội trưởng cùng ta bàn chuyện.", 0)
		return 0;
	end
	if nTeamSize < allbrother_0801_TeamSizeLimit then
		Say("Huynh đệ trong tổ đội vẫn chưa đủ, xin chiêu mộ thêm nhé.", 0)
		return
	end
	for i=1,nTeamSize do
		if not allbrother_0801_PlayerDo(GetTeamMember(i), allbrother_0801_islvl50) then
			Say("Tổ đội của bạn có người đẳng cấp chưa đạt 50 hoặc chưa nạp thẻ, không thể tiếp nhận nhiệm vụ.", 0)
			return 
		end
	end
	local tbAward = {0, allbrother_0801_TeamTaskAwardFun, 1}
	springfestival08_lib_material_compose({allbrother_0801_tbLingPai, tbAward, "Hoàn thành nhiệm vụ ", "Vật phẩm nhiệm vụ không đúng hoặc số lượng không đủ", "Nhiệm vụ sai"}, "Giao vật phẩm", "8 loại lệnh bài Bắc Đẩu Môn (Thiên Xu Lệnh, Thiên Toàn Lệnh, Thiên Cơ Lệnh, Thiên Quyền Lệnh, Ngọc Hoành Lệnh, Khai Dương Lệnh, Dao Quang Lệnh, Thất Tinh Lệnh)")
end

--function allbrother_0801_CheckAllTeamTaskLimit()
--	local nTeamSize = GetTeamSize()
--	local nCount = 0;
--	for i=1,nTeamSize do
--		nCount = nCount + allbrother_0801_PlayerDo(GetTeamMember(i), allbrother_0801_CheckTeamTaskLimit)
--	end
--	return nCount;
--end

function allbrother_0801_CheckTeamTaskLimit()
	local nTaskTeamLimit = GetTask(TSK_allbrother_0801_TaskTeamLimit)
	local nDate = tonumber(GetLocalDate("%y%m%d"))
	if nDate ~= floor(nTaskTeamLimit/256) then
		nTaskTeamLimit = nDate * 256
		SetTask(TSK_allbrother_0801_TaskTeamLimit, nTaskTeamLimit)
	end
	if mod(nTaskTeamLimit, 256) < TSKV_allbrother_0801_TaskTeamLimit then
		return 1;
	else
		Msg2Player(format("%s Hôm nay đã hoàn thành %d lần nhiệm vụ tập thể, đã đạt đến tối đa, không thể nhận phần thưởng.", GetName(), TSKV_allbrother_0801_TaskTeamLimit))
		return 0;
	end
	return 0;
end

function allbrother_0801_TeamTaskAwardFun()
	local nTeamSize = GetTeamSize()
	for i=1,nTeamSize do
		allbrother_0801_PlayerDo(GetTeamMember(i), allbrother_0801_TaskAwardFun)
	end
	while GetTeamSize() > 0 do
		allbrother_0801_PlayerDo(GetTeamMember(1), LeaveTeam);
	end
	return 1;	
end

function allbrother_0801_TaskAwardFun()
	
	if allbrother_0801_CheckTeamTaskLimit() == 0 then
		return 1
	end
	
	local tbExp = {nExp = 8000000}
	local tbItem = 
	{
		{szName="Phúc Duyên Lộ (Đại) ", tbProp={6, 1, 124, 1, 0, 0}, nRate = 20},
		{szName="Tiên Thảo Lộ ", tbProp={6, 1, 71, 1, 0, 0}, nRate = 5},
		{szName="Tử Thủy Tinh", tbProp={4, 239, 1, 0, 0, 0}, nRate = 1},
	}
	springfestival08_lib_AddAward(tbExp, allbrother_0801_szActName)
	springfestival08_lib_GiveRandomAward(tbItem, allbrother_0801_szActName)
	SetTask(TSK_allbrother_0801_TaskTeamLimit, GetTask(TSK_allbrother_0801_TaskTeamLimit)+1)
	return 1;
end


function OnCancel()
end