Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\activitysys\\answer.lua")
Include("\\script\\missions\\tianchimijing\\floor_templet\\game.lua")
--Bonus award - Modified By DinhHQ - 20120405
Include("\\script\\missions\\tianchimijing\\vnextaward.lua")
function main()
		local nNpcIndex = GetLastDiagNpc()
		local szNpcName = GetNpcName(nNpcIndex)
		local tbDailog = DailogClass:new(szNpcName)
		tbDailog.szTitleMsg = "<#><npc> Tiểu hiệp không ngờ ngươi lại có thể vượt được đến nơi này, đây là tầng 2 của Thiên Trì Mật Cảnh, ta có thể giúp ngươi đi vào Mật Cảnh tầng 3, có điều ngươi phải cẩn thận nhé, Mật Cảnh tầng 3 vô cùng nguy hiểm."
		G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex)
		tinsert(tbDailog, {"Giới thiệu quy tắc đi vào Thiên Trì Mật Cảnh tầng 3", Realize})
		tinsert(tbDailog, {"Ta muốn đi Thiên Trì Mật Cảnh tầng 3", ToFloor3})
		----Bonus award - Modified By DinhHQ - 20120405		
		tinsert(tbDailog, {"Ta muốn nhận phần thưởng vượt qua tầng 2", tbVnExtAward.ToFloor3GetAward, {tbVnExtAward}})
		tinsert(tbDailog, {"Thiên Trì Mật Cảnh đáng sợ quá, ta muốn rời khỏi Thiên Trì Mật Cảnh", LeaveMijing})
		tinsert(tbDailog, {"Kết thúc đối thoại"})
		CreateNewSayEx(tbDailog.szTitleMsg, tbDailog)
end

function Realize()
	local tbOpt = {}
	local szTitle = ""
	szTitle = "<#><npc> Bên trong Mật Cảnh tầng 3 cất giấu rất nhiều kho báu, tiểu hiệp ngươi tốt nhất nên tìm vài người cùng tổ đội với ngươi đi vào Mật Cảnh tầng 3, bên trong Mật Cảnh tầng 3 có 10 gian Mật Phòng, ta có thể đưa ngươi vào một gian Mật Phòng tùy ý, nếu ngươi đang ở trong trạng thái tổ đội, ta sẽ đưa ngươi và tổ đội của ngươi cùng nhau vào 1 trong những Mật Phòng đó. Trong Mật Phòng không cho phép mở <Cẩm Nang Hồi Thiên Tái Tạo> và những loại túi thuốc khác, hiệu quả đặc biệt của Tiên Thảo Lộ và những đạo cụ tăng kinh nghiệm cũng vô hiệu."
	tinsert(tbOpt, {"Trở về", main})
  CreateNewSayEx(szTitle, tbOpt)
end

function ToFloor3()
	local nTeamSize = GetTeamSize()
	if (nTeamSize ~= 0 ) then
		if (IsCaptain() ~= 1) then
			Msg2Player("Ngươi không phải đội trưởng")
			return 0
		else 
			local szMsg = ""
			local _, _, nMapId = GetPos()
			local bInSameMap = 1
			for i = 1, nTeamSize do
				local nPlayerIndex = GetTeamMember(i);
				local _, _, nTempMapId = DynamicExecuteByPlayer(nPlayerIndex, "", "GetPos")
				local szName = DynamicExecuteByPlayer(nPlayerIndex, "", "GetName")
				if nTempMapId ~= nMapId then
					szMsg = format("%s\n%sthành viên trong đội không ở gần, không thể đi vào Thiên Trì Mật Cảnh tầng 3", szMsg, szName)
					bInSameMap = 0
				end
			end
			if bInSameMap == 0 then
				Msg2Player(szMsg)
				return 0
			end
		end
	end
	DynamicExecuteByPlayer(PlayerIndex, "\\script\\missions\\tianchimijing\\floor3\\gamefloor3.lua", "GameFloor3:WantEnterMap")
end

function LeaveMijing()
	local szPosPath = "\\settings\\maps\\tianchimijing\\common\\exit.txt"
	local nMapId = 934
	if GetTeamSize() >= 1 then
		LeaveTeam()
	end
	Game:MoveTo(nMapId, szPosPath)
end

