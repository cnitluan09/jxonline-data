Include("\\script\\missions\\dungeon\\dungeonmanager.lua")
Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\activitysys\\answer.lua")

function main()
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end

	local tbDailog = DailogClass:new(szNpcName)
	
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog)
	--弹出对话框
	tbDailog:Show()
	
end

if not DungeonDlg then
	DungeonDlg = {};
end

function DungeonDlg:DungeonTempletDlg(szTile)
	local tbOpt = {};
	szTile = szTile or "<npc>Xin chào! Ta là người quản lý phó bản này.";
	
	for i, n in tbDungeonManager.tbDungeonTempletList do
		if (i ~= "n") then
			tinsert(tbOpt, {i, DungeonDlg.DungeonInfoDlg, {DungeonDlg, i, szTile}})
		end
	end
	tinsert(tbOpt, {"Tạm biệt", DungeonDlg.Cancel, {DungeonDlg}});
	if szTile== nil or szTile == "" then --防止报错
		szTile = " ";
	end
	CreateNewSayEx(szTile, tbOpt);
end

function DungeonDlg:DungeonInfoDlg(strDungeon, szTile)
	local tbOpt = {};
	szTile = szTile or "<npc>Xin chào! Ta là người quản lý phó bản này.";

	tinsert(tbOpt, {format("Khai mở [%s]",strDungeon), tbDungeonManager.OpenDungeon, {tbDungeonManager, strDungeon}});
	tinsert(tbOpt, {format("Kiểm tra khai mở  ở [%s]",strDungeon), DungeonDlg.DungeonListDlg, {DungeonDlg, strDungeon, szTile}});
	tinsert(tbOpt, {format("Quản lý ta khai mở [%s]",strDungeon), DungeonDlg.OptDungeonDlg, {DungeonDlg, strDungeon, szTile}});
	tinsert(tbOpt, {"Tạm biệt",DungeonDlg.Cancel, {DungeonDlg}});
	
	if szTile== nil or szTile == "" then --防止报错
		szTile = " ";
	end
	CreateNewSayEx(szTile, tbOpt);
end

function DungeonDlg:DungeonListDlg(strDungeon, szTile)
	local tbOpt = {};
	szTile = szTile or "<npc>Xin chào! Ta là người quản lý phó bản này.";
	local tbList = tbDungeonInfo:GetDungeonList(strDungeon);

	for i,v in tbList do
		if (i ~= "n") then
			if (v.bHiden ~= 1 and (v.nMemberLimit ~= nil and getn(v.tbMember) < v.nMemberLimit)) then
				if (v.nOpenMapId == nil or v.nOpenMapId == SubWorldIdx2ID(SubWorld)) then
					tinsert(tbOpt, {format("[%s] khai mở ở [%s]", v.strOwner, v.strDungeon), DungeonDlg.DungeonOpDlg, {DungeonDlg, v.nDungeonId, szTile}});
				end
			end
		end
	end
	tinsert(tbOpt, {"Tạm biệt",DungeonDlg.Cancel, {DungeonDlg}});
	if szTile== nil or szTile == "" then --防止报错
		szTile = " ";
	end
	CreateNewSayEx(szTile, tbOpt);
end

function DungeonDlg:MineDungeonListDlg(strDungeon, szTile)
	local tbOpt = {};
	szTile = szTile or "<npc>Xin chào! Ta là người quản lý phó bản này.";
	local tbList = tbDungeonInfo:GetDungeonList(strDungeon);
	local strName = GetName();
	
	for i,v in tbList do
		if (i ~= "n" and (v.nOpenMapId == nil or v.nOpenMapId == SubWorldIdx2ID(SubWorld))) then
			for j,u in v.tbMember do
				if (j ~= "n") then
					if (u.strName == strName) then
						tinsert(tbOpt, {format("[%s] khai mở ở [%s]", v.strOwner, v.strDungeon), DungeonDlg.DungeonOpDlg, {DungeonDlg, v.nDungeonId, szTile}});
					end
				end
			end
			
		end
	end
	tinsert(tbOpt, {"Tạm biệt", DungeonDlg.Cancel, {DungeonDlg}});
	if szTile== nil or szTile == "" then --防止报错
		szTile = " ";
	end
	CreateNewSayEx(szTile, tbOpt);
end

function DungeonDlg:OptDungeonDlg(strDungeon, szTile)
	local tbOpt = {};
	local szTempTile = szTile or "<npc>Xin chào! Ta là người quản lý phó bản này.";
	local tbList = tbDungeonInfo:GetDungeonList(strDungeon);
	local tbDungeon = nil;
	local strName = GetName();
	for i,v in tbList do
		if (i ~= "n") then
			if  (v.strOwner == strName) then
				tbDungeon = v;
				szTempTile = format("%s bên dưới là ngươi khai mở [<color=yellow>%s<color>] thông tin <enter>=====================================<enter>",szTempTile, tbDungeon.strDungeon);
				szTempTile = format("%sId:<color=green>%0.f<color><enter>",szTempTile, tbDungeon.nDungeonId);
				szTempTile = format("%s Sở hữu :<color=yellow>%s<color><enter>",szTempTile, tbDungeon.strOwner);
				szTempTile = format("%s thời gian mở: <color=green>%04d-%02d-%02d %02d:%02d<color><enter>",szTempTile, 
									tbDungeon.nOpenTime/100000000, 
									mod(tbDungeon.nOpenTime, 100000000)/1000000,  
									mod(tbDungeon.nOpenTime, 1000000)/10000,
									mod(tbDungeon.nOpenTime, 10000)/100,
									mod(tbDungeon.nOpenTime, 100));
				if (v.nLifeTime ~= nil) then
					szTempTile = format("%s thời gian còn lại:<color=green>%0.f<color> giây<enter>",szTempTile, tbDungeon.nLifeTime);
				end
				szTempTile = format("%s thành viên( chữ màu đỏ là người chơi đang ở tại [<color=yellow>%s<color>]):<enter>",szTempTile, tbDungeon.strDungeon);
				for j,u in v.tbMember do
					if (j ~= "n") then
						if (u.bInDungeon == 1) then
							szTempTile = format("%s<color=red>%s,<color>",szTempTile, u.strName);
						else
							szTempTile = format("%s%s,",szTempTile, u.strName);
						end
					end
				end
			end
		end
	end

	if (tbDungeon ~= nil) then
		if (tbDungeon.bHiden ~= 1) then
			tinsert(tbOpt, {"Cấm làm phiền", DungeonDlg.Hiden, {DungeonDlg, tbDungeon.nDungeonId, 1}});
		else
			tinsert(tbOpt, {"Bỏ cấm làm phiền", DungeonDlg.Hiden, {DungeonDlg, tbDungeon.nDungeonId, 0}});
		end
		
		tinsert(tbOpt, {"Xử lý lời mời", DungeonDlg.OptApplyDlg, {DungeonDlg, tbDungeon.nDungeonId, szTile}});
		tinsert(tbOpt, {"Loại bỏ thành viên", DungeonDlg.DelMemberDlg, {DungeonDlg, tbDungeon.nDungeonId, szTile}});
		tinsert(tbOpt, {format("Đóng [%s]", tbDungeon.strDungeon), DungeonDlg.CloseDungeon, {DungeonDlg, tbDungeon.nDungeonId}});
	end
	
	tinsert(tbOpt, {"Tạm biệt", DungeonDlg.Cancel, {DungeonDlg}});
	if szTempTile== nil or szTempTile == "" then
		szTempTile = format("Ngươi vẫn chưa mở [%s]",strDungeon);
	end
	CreateNewSayEx(szTempTile, tbOpt);
end

function DungeonDlg:DungeonOpDlg(nDungeonId, szTile)
	local tbOpt = {};
	local szTempTile = szTile or "<npc>Xin chào! Ta là người quản lý phó bản này.";
	local tbDungeon = tbDungeonInfo:GetDungeon(nDungeonId);
	local strName = GetName();
	local bMember = 0;
	if (tbDungeon ~= nil) then
		szTempTile = format("%s bên dưới là [<color=yellow>%s<color>] thông tin<enter>=====================================<enter>",szTempTile, tbDungeon.strDungeon);
		szTempTile = format("%sId:<color=green>%0.f<color><enter>",szTempTile, tbDungeon.nDungeonId);
		szTempTile = format("%s Sở hữu :<color=yellow>%s<color><enter>",szTempTile, tbDungeon.strOwner);
		szTempTile = format("%s thời gian mở:<color=green>%d-%02d-%02d %02d:%02d<color><enter>",szTempTile, 
							tbDungeon.nOpenTime/100000000, 
							mod(tbDungeon.nOpenTime, 100000000)/1000000,  
							mod(tbDungeon.nOpenTime, 1000000)/10000,
							mod(tbDungeon.nOpenTime, 10000)/100,
							mod(tbDungeon.nOpenTime, 100));
		if (tbDungeon.nLifeTime ~= nil) then
			szTempTile = format("%s thời gian còn lại:<color=green>%0.f<color> giây<enter>",szTempTile, tbDungeon.nLifeTime);
		end
		szTempTile = format("%s thành viên( chữ màu đỏ là người chơi đang ở tại [<color=yellow>%s<color>]):<enter>",szTempTile, tbDungeon.strDungeon);
		for j,u in tbDungeon.tbMember do
			if (j ~= "n") then
				if (u.strName == strName) then
					bMember = 1;
				end
				if (u.bInDungeon == 1) then
					szTempTile = format("%s<color=red>%s,<color>",szTempTile, u.strName);
				else
					szTempTile = format("%s%s,",szTempTile, u.strName);
				end
			end
		end
		
		if (tbDungeon.strOwner == strName) then
			tinsert(tbOpt, {format("Vào [%s]", tbDungeon.strDungeon), tbDungeonManager.EnterDungeon, {tbDungeonManager, nDungeonId}});
			tinsert(tbOpt, {format("Quản lý ta khai mở [%s]", tbDungeon.strDungeon), DungeonDlg.OptDungeonDlg, {DungeonDlg, tbDungeon.strDungeon, szTile}});
		elseif (bMember ~= 1) then
			tinsert(tbOpt, {"Gửi yêu cầu gia nhập", tbDungeonManager.ApplyJoinDungeon, {tbDungeonManager, nDungeonId, strName}});
		else
			tinsert(tbOpt, {format("Vào [%s]", tbDungeon.strDungeon), tbDungeonManager.EnterDungeon, {tbDungeonManager, nDungeonId}});
			tinsert(tbOpt, {format("Thoát [%s]", tbDungeon.strDungeon), tbDungeonManager.DelMember, {tbDungeonManager, nDungeonId, strName}});
		end
		
	end
	
	tinsert(tbOpt, {"Tạm biệt", DungeonDlg.Cancel, {DungeonDlg}});
	if szTempTile== nil or szTempTile == "" then
		szTempTile = format("Ngươi vẫn chưa mở [%s]",strDungeon);
	end
	CreateNewSayEx(szTempTile, tbOpt);
end

function DungeonDlg:OptApplyDlg(nDungeonId, szTile)
	local tbOpt = {};
	szTile = szTile or "<npc>Xin chào! Ta là người quản lý phó bản này.";
	local tbDungeon = tbDungeonInfo:GetDungeon(nDungeonId);
	if (tbDungeon ~= nil and tbDungeon.strOwner == GetName() and (SubWorldIdx2ID(SubWorld) == tbDungeon.nDungeonId or tbDungeon.nOpenMapId == nil or tbDungeon.nOpenMapId == SubWorldIdx2ID(SubWorld))) then
		for i,v in tbDungeon.tbApply do
			if (i ~= "n") then
				tinsert(tbOpt, {format("Đồng ý gia nhập [%s]",v), DungeonDlg.AddMember, {DungeonDlg, nDungeonId, v}});
			end
		end
	end
	tinsert(tbOpt, {"Tạm biệt", DungeonDlg.Cancel, {DungeonDlg}});
	if szTile== nil or szTile == "" then --防止报错
		szTile = " ";
	end
	CreateNewSayEx(szTile, tbOpt);
end

function DungeonDlg:AddMember(nDungeonId, strName)
	local tbDungeon = tbDungeonInfo:GetDungeon(nDungeonId);
	if (tbDungeon ~= nil and tbDungeon.strOwner == GetName() and (SubWorldIdx2ID(SubWorld) == tbDungeon.nDungeonId or tbDungeon.nOpenMapId == nil or tbDungeon.nOpenMapId == SubWorldIdx2ID(SubWorld))) then
		tbDungeonManager:AddMember(nDungeonId, strName);
	end
end

function DungeonDlg:DelMemberDlg(nDungeonId, szTile)
	local tbOpt = {};
	szTile = szTile or "<npc>Xin chào! Ta là người quản lý phó bản này.";
	local tbDungeon = tbDungeonInfo:GetDungeon(nDungeonId);
	local strName = GetName();
	if (tbDungeon ~= nil) then
		if (tbDungeon ~= nil and tbDungeon.strOwner == strName and (SubWorldIdx2ID(SubWorld) == tbDungeon.nDungeonId or tbDungeon.nOpenMapId == nil or tbDungeon.nOpenMapId == SubWorldIdx2ID(SubWorld))) then
			for i,v in tbDungeon.tbMember do
				if (i ~= "n" and v.strName ~= tbDungeon.strOwner) then
					tinsert(tbOpt, {format("[%s] rời khỏi [%s]", v.strName, tbDungeon.strDungeon), DungeonDlg.DelMember, {DungeonDlg, nDungeonId, v.strName}});
				end
			end
		end
	end
	tinsert(tbOpt, {"Tạm biệt", DungeonDlg.Cancel, {DungeonDlg}});
	if szTile== nil or szTile == "" then --防止报错
		szTile = " ";
	end
	CreateNewSayEx(szTile, tbOpt);
end

function DungeonDlg:DelMember(nDungeonId, strName)
	local tbDungeon = tbDungeonInfo:GetDungeon(nDungeonId);
	if (tbDungeon ~= nil and tbDungeon.strOwner == GetName() and (SubWorldIdx2ID(SubWorld) == tbDungeon.nDungeonId or tbDungeon.nOpenMapId == nil or tbDungeon.nOpenMapId == SubWorldIdx2ID(SubWorld))) then
		tbDungeonManager:DelMember(nDungeonId, strName);
	end
end

function DungeonDlg:Hiden(nDungeonId, bHiden)
	local tbDungeon = tbDungeonInfo:GetDungeon(nDungeonId);
	if (tbDungeon ~= nil and tbDungeon.strOwner == GetName() and (SubWorldIdx2ID(SubWorld) == tbDungeon.nDungeonId or tbDungeon.nOpenMapId == nil or tbDungeon.nOpenMapId == SubWorldIdx2ID(SubWorld))) then
		tbDungeon.bHiden = bHiden;
		Talk(1,"",bHiden == 1 and format("Ngươi đã thiết đặt [%s] có trang thái cấm làm phiền!",tbDungeon.strDungeon) or
			 format("Hủy bỏ [%s] trạng thái làm phiền!",tbDungeon.strDungeon));
	end
end

function DungeonDlg:CloseDungeon(nDungeonId)
	local tbOpt = {};
	local szTile = "<npc> ";
	local tbDungeon = tbDungeonInfo:GetDungeon(nDungeonId);
	if (tbDungeon ~= nil and tbDungeon.strOwner == GetName() and (SubWorldIdx2ID(SubWorld) == tbDungeon.nDungeonId or tbDungeon.nOpenMapId == nil or tbDungeon.nOpenMapId == SubWorldIdx2ID(SubWorld))) then
		szTile = format("Ngươi xác nhận muốn đóng [<color=red>%s<color>]?",tbDungeon.strDungeon);
		tinsert(tbOpt, {"Xác nhận", DungeonDlg.CloseDungeonCommit, {DungeonDlg, tbDungeon.nDungeonId}});
	end
	tinsert(tbOpt, {"Tạm biệt", DungeonDlg.Cancel, {DungeonDlg}});
	if szTile== nil or szTile == "" then --防止报错
		szTile = " ";
	end
	CreateNewSayEx(szTile, tbOpt);
end

function DungeonDlg:CloseDungeonCommit(nDungeonId)
	local tbDungeon = tbDungeonInfo:GetDungeon(nDungeonId);
	if (tbDungeon ~= nil and tbDungeon.strOwner == GetName() and (SubWorldIdx2ID(SubWorld) == tbDungeon.nDungeonId or tbDungeon.nOpenMapId == nil or tbDungeon.nOpenMapId == SubWorldIdx2ID(SubWorld))) then
		WriteLog(format("[%s] %s close owen [%s] dungeon(id:%d), templet mapid is [%0.f].", GetLocalDate("%Y-%m-%d %H:%M:%S"), tbDungeon.strOwner, tbDungeon.strDungeon , tbDungeon.nDungeonId, tbDungeon.nMapTemplet));
		tbDungeonManager:CloseDungeon(nDungeonId);
	end
end

function DungeonDlg:Cancel()
end