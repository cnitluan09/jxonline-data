Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\EventThangLong1000\\head.lua")

function main()
	local n_size = GetTeamSize();
	local strLeaderName = ""
	if (n_size < 2) then
		CreateTaskSay({"<dec><npc>Hãy tổ đội với thành viên rồi mới mở Rương !", "Kết thúc đối thoại/OnCancel"});
		return
	end
	if (IsCaptain() == 0) then
		CreateTaskSay({"<dec><npc>Chỉ có đội trưởng mới có thể mở Rương.", "Kết thúc đối thoại/OnCancel"});
		return
	else
		strLeaderName = GetName()
	end
	if (GetTask(Task_Allow_OpenBox) ~= 1) then
		Talk(1,"","Cần phải tiêu diệt <color=yellow>Trấn Long Hộ Bảo <color>  thì mới có thể mở được Rương !")
		return
	end
	if (PlayerFunLib:CheckTaskDaily(Task_Daily_OpenBox,3,"Mỗi ngày chỉ có thể mở 3 Rương Cổ Vật mà thôi !","<") ~= 1) then
			return
	end
	PlayerFunLib:AddTaskDaily(Task_Daily_OpenBox,1)
	
	local oldPlayer = PlayerIndex;
	for i = 1, n_size do
		local nplayer = GetTeamMember(i);
		PlayerIndex = nplayer;
		SetTask(Task_Allow_OpenBox, 0)
		Talk(1,"","Đội Trưởng <color=yellow>" ..strLeaderName.. "<color> vừa mới mở Rương Cổ Vật thành công !")
		if (PlayerFunLib:CheckTaskDaily(Task_Daily_GetBonusByKillBoss,21,"Mỗi ngày người chơi có thể nhận điểm kinh nghiệm chung với tổ đội tối đa  21 lần !","<") ~= 1) then
			Msg2Player("Hôm nay đại hiệp đã nhận điểm kinh nghiệm chung với tổ đội đủ 21 lần")
		else
			PlayerFunLib:AddTaskDaily(Task_Daily_GetBonusByKillBoss,1)
			GetBonusOpenBox(IsCaptain())
		end
	end;
	PlayerIndex = oldPlayer;
end

function GetBonusOpenBox(nValue)
	
	if (nValue ~= 0) then--la doi truong
		local nVar = random(1, 3)
		if (nVar ==1) then
			for i=1,2 do
				local nItemIndex = AddStackItem(50, 6, 1, 30045, 1, 0, 0)
				ITEM_SetExpiredTime(nItemIndex, 20101025);
				SyncItem(nItemIndex)
			end
		end
		if (nVar ==2) then
			for i=1,2 do
				local nItemIndex = AddStackItem(50, 6, 1, 30046, 1, 0, 0)
				ITEM_SetExpiredTime(nItemIndex, 20101025);
				SyncItem(nItemIndex)
			end
		end
		if (nVar ==3) then
			for i=1,2 do
				local nItemIndex = AddStackItem(50, 6, 1, 30047, 1, 0, 0)
				ITEM_SetExpiredTime(nItemIndex, 20101025);
				SyncItem(nItemIndex)
			end
		end
		AddOwnExp(4000000)
		Msg2Player("Ban nhận được 4000000 điểm kinh nghiệm")
		WriteLog(date("%Y%m%d %H%M%S").."\t".."Event 1000 Năm Thăng Long"..GetAccount().."\t"..GetName().."\t".."Mở Rương nhận được 4000000 điểm EXP ")
	else --la thanh vien
			local nVar2 = random(1, 3)
			if (nVar2 ==1) then
					local nItemIndex = AddStackItem(20, 6, 1, 30045, 1, 0, 0)
					ITEM_SetExpiredTime(nItemIndex, 20101025);
					SyncItem(nItemIndex)
			end
			if (nVar2 ==2) then
					local nItemIndex = AddStackItem(20, 6, 1, 30046, 1, 0, 0)
					ITEM_SetExpiredTime(nItemIndex, 20101025);
					SyncItem(nItemIndex)
			end
			if (nVar2 ==3) then
					local nItemIndex = AddStackItem(20, 6, 1, 30047, 1, 0, 0)
					ITEM_SetExpiredTime(nItemIndex, 20101025);
					SyncItem(nItemIndex)
			end
	AddOwnExp(1000000)
	Msg2Player("Ban nhận được 1000000 điểm kinh nghiệm")
	WriteLog(date("%Y%m%d %H%M%S").."\t".."Event 1000 Năm Thăng Long"..GetAccount().."\t"..GetName().."\t".."Mở Rương nhận được 1000000 điểm EXP ")
	end
end

function OnCancel()
end