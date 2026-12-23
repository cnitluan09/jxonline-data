Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\activitysys\\answer.lua")
Include("\\script\\missions\\tianchimijing\\floor_templet\\game.lua")

tbEnterPosConfigPath = {
	[1] = "\\settings\\maps\\tianchimijing\\floor1\\enter1.txt",
	[2] = "\\settings\\maps\\tianchimijing\\floor1\\enter2.txt",
	[3] = "\\settings\\maps\\tianchimijing\\floor1\\enter3.txt",
	[4] = "\\settings\\maps\\tianchimijing\\floor1\\enter4.txt",
	[5] = "\\settings\\maps\\tianchimijing\\floor1\\enter5.txt",
	[6] = "\\settings\\maps\\tianchimijing\\floor1\\enter6.txt",
  [7] = "\\settings\\maps\\tianchimijing\\floor1\\enter7.txt",
	[8] = "\\settings\\maps\\tianchimijing\\floor1\\enter8.txt",
	[9] = "\\settings\\maps\\tianchimijing\\floor1\\enter9.txt"							
	}

function main()
		local nNpcIndex = GetLastDiagNpc()
		local szNpcName = GetNpcName(nNpcIndex)
		local tbDailog = DailogClass:new(szNpcName)
		tbDailog.szTitleMsg = "<#><npc>vị tiểu hiệp này, ta phát hiện trong đầm nước này có một đường mật đạo, trong mật đạo này bày bố rất nhiều cơ quan cạm bẫy, cần phải luyện tập Khinh Công đại hiệp mới có thể đi qua được, nghe đồn rằng ở đoạn cuối của mật đạo có vô số Bảo Tàng"
		G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex)
		tinsert(tbDailog, {"Ta muốn tìm hiểu một chút", Realize})
		tinsert(tbDailog, {"Kết thúc đối thoại"})
		CreateNewSayEx(tbDailog.szTitleMsg, tbDailog)
end

function Realize()
	local tbOpt = {}
	local szTitle = "<#><npc>Chỗ mật đạo này hình như không có đáy, những người từ chỗ này đi vào từ trước đến nay cũng chưa có một ai mà ra được, nghe đồn rằng ở trong mật đạo này ẩn nấp rất nhiều người Kim, bọn họ rất là tàn ác, tiểu hiệp ngươi tốt nhất là tìm thêm vài người cùng nhau tổ đội để đi vào."
	tinsert(tbOpt, {"Đi vào mật đạo", ReadyGo})
	--Check team member condition - Modified By DinhHQ - 20120405
	if GetTeamSize() >= 2 then
		tinsert(tbOpt, {"Kiểm tra điều kiện tổ đội", VnCheckTeamCondition, {1, 1}})
	end
	tinsert(tbOpt, {"Hay là thôi  nhé"})
	CreateNewSayEx(szTitle, tbOpt)
end

function ReadyGo()
	if GetTeamSize() <= 1 then
		SingleEnter()
	else
		TeamEnter()
	end
end

function SingleEnter()
	local tbOpt = {}
	local szTitle = "<#><npc> Thiếu hiệp ngươi xác định vượt mật đạo một mình ư ?"
	tinsert(tbOpt, {"Đúng rồi.",SingleEnterSure})
	tinsert(tbOpt, {"Để ta suy nghĩ đã"})
	CreateNewSayEx(szTitle, tbOpt)
end

function TeamEnter()
	if IsCaptain() ~= 1 then
		DealWithNotCaption()
	else
		DealWithIsCaption()
	end
end

function DealWithNotCaption()
	local tbOpt = {}
	local szTitle = "<#><npc> Thiếu hiệp ngươI không phải là đội trưởng, hay là mời đội trưởng của ngươi đến đây nhé"
	tinsert(tbOpt, {"Được rồi."})
	CreateNewSayEx(szTitle, tbOpt)
end

function DealWithIsCaption()
	local nTeamSize = GetTeamSize()
	local szTitle = ""
	local _, _, nMapId = GetPos()
	local tbOpt = {}
	local bInSameMap = 1
	for i = 1, nTeamSize do
		local nPlayerIndex = GetTeamMember(i);
		local _, _, nTempMapId = DynamicExecuteByPlayer(nPlayerIndex, "", "GetPos")
		--Check enter pass - Modified By DinhHQ - 20120405
		local nHavePass = DynamicExecuteByPlayer(nPlayerIndex, "", "CalcItemCount", 3, 6, 1, 30194, -1)
		if nTempMapId ~= nMapId or not nHavePass then
			bInSameMap = 0
			break
		end
	end
	if bInSameMap ~= 0 then
		TeamEnterSure()
	else	
		szTitle = "<#><npc> Hiệp sỹ trong đội ngũ của ngươi còn có người chưa chuẩn bị xong, xin hãy triệu tập tất cả mọi người đến chỗ của ta đây mới có thể đi vào được."
		tinsert(tbOpt, {"Được, ta triệu tập họ lại ngay bây giờ."})
		CreateNewSayEx(szTitle, tbOpt)
	end
end

function SingleEnterSure()
	--Check enter pass - Modified By DinhHQ - 20120405
	if not VnCheckPass(PlayerIndex) or not VnConsumePass(PlayerIndex) then
		Talk(1, "", "Chỉ cần giao cho ta 1 cái <color=red>Thiên Trì Mật Lệnh<color> ta sẽ chỉ cho ngươi lối vào.")
		return
	end
	local nTbSize = getn(tbEnterPosConfigPath)
	local nConfigId = random(1, nTbSize)
	local szConfigPath = tbEnterPosConfigPath[nConfigId]
	local nTmp = TabFile_Load(szConfigPath, szConfigPath);
	local nTotalRow = TabFile_GetRowCount(szConfigPath)
	local nRowId = random(2, nTotalRow)
	local nPosX = tonumber(TabFile_GetCell(szConfigPath, nRowId, "TRAPX"))
	local nPosY = tonumber(TabFile_GetCell(szConfigPath, nRowId, "TRAPY"))
	NewWorld(935, nPosX/32, nPosY/32)
end

function TeamEnterSure()
	--Last time check team enter pass- Modified By DinhHQ - 20120405
	if not VnCheckTeamCondition(1) then
		return
	end
	local nTeamSize = GetTeamSize()
	local nTbSize = getn(tbEnterPosConfigPath)
	local nConfigId = random(1, nTbSize)
	local szConfigPath = tbEnterPosConfigPath[nConfigId]
	local nTmp = TabFile_Load(szConfigPath, szConfigPath);
	local nTotalRow = TabFile_GetRowCount(szConfigPath)
	for i = 1, nTeamSize do 
		local nPlayerIndex = GetTeamMember(i)		
		if VnConsumePass(nPlayerIndex) then
			local nRowId = random(2, nTotalRow)
			local nPosX = tonumber(TabFile_GetCell(szConfigPath, nRowId, "TRAPX"))
			local nPosY = tonumber(TabFile_GetCell(szConfigPath, nRowId, "TRAPY"))
			DynamicExecuteByPlayer(nPlayerIndex, "", "NewWorld", 935, nPosX/32, nPosY/32)			
		end		
	end
end

--Check enter pass - Modified By DinhHQ - 20120404
function VnCheckPass(nPlayerIdx)
	local nOldPlayer = PlayerIndex
	PlayerIndex = nPlayerIdx
	if CalcItemCount(3, 6, 1, 30194, -1) < 1 then		
		PlayerIndex = nOldPlayer
		return nil
	end
	PlayerIndex = nOldPlayer
	return 1
end
function VnConsumePass(nPlayerIdx)
	local nOldPlayer = PlayerIndex
	PlayerIndex = nPlayerIdx
	if ConsumeItem(3, 1, 6, 1, 30194, -1) ~= 1 then
		PlayerIndex = nOldPlayer
		return nil
	end
	PlayerIndex = nOldPlayer
	return 1
end
function VnCheckTeamCondition(bShowDialog1, bShowDialog2)
	if IsCaptain() ~= 1 then
		Talk(1, "", "Ngươi không phải là đội trưởng không thể thực hiện thao tác này, hãy kêu đội trưởng của ngươi tới đây!")
		return
	end
	local tbDialog = {}
	local nTeamSize = GetTeamSize()	
	local nOldPlayer = PlayerIndex
	for i = 1, nTeamSize do		
		--Check enter pass
		PlayerIndex = GetTeamMember(i)
		if not VnCheckPass(PlayerIndex) then
			tinsert(tbDialog, getn(tbDialog) + 1, format("<color=red>%s<color>: %s", GetName(), "Không có Thiên Trì Mật Lệnh"))
		end	
	end
	PlayerIndex = nOldPlayer
	if getn(tbDialog) > 0 then		
		if bShowDialog1 then
			local strTittle = "Tổ đội hiện tại không thể vào Thiên Trì Mật Cảnh:"
			for i = 1, getn(tbDialog) do
				strTittle = strTittle.."\n"..tbDialog[i]
			end
			Describe(strTittle, 1, "Đóng/OnCancel")
		end
		return nil
	else
		if bShowDialog2 then
			local strTittle = "Tổ đội hiện tại có thể vào Thiên Trì Mật Cảnh"
			Describe(strTittle, 1, "Đóng/OnCancel")
		end
		return 1
	end
end