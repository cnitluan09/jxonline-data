--玄金玉牌应该是 跨服道具
--不应该和跨服宋金有关，因此放在这里
--该文件定义的有关跨服宋金函数应转移至，\mission\battle



Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\missions\\battle\\manager.lua")
Include("\\script\\global\\judgeoffline.lua")
Include("\\script\\trip\\define.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua")
Include("\\script\\missions\\battle\\npc\\point2exp.lua")
function main()
	dialog_menu()
	return 1
end

function dialog_menu()
	local nTripMode = GetTripMode()
	if nTripMode ~= TRIP_MODE_CLIENT then
		return 1
	end
	local tbOpt =
	{
		{"Liên server", across_server},
		{"Kiểm tra ngân lượng server liên kết", show_across_server_money},
		{"Điểm cống hiến server liên kết", tbTripBattlePoint2Exp.DialogMain, {tbTripBattlePoint2Exp}},
		{"Kết thúc đối thoại"},
	}
	CreateNewSayEx("Huyền Kim Ngọc Bài", tbOpt)
end

function across_server()
	local tbOpt = {}
	local nCount = TripC_GetServerCount()
	for i=1, nCount do
		local szServerName = TripC_GetServerName(i)
		tinsert(tbOpt, {szServerName, sign_up, {i}})
	end
	tinsert(tbOpt, {"Trở về", dialog_menu})
	tinsert(tbOpt, {"Kết thúc đối thoại"})
	CreateNewSayEx("Ngươi muốn đi tới nơi nào?", tbOpt)
end

function show_across_server_money()
	local tbOpt =
	{
		{"Trở về", dialog_menu},
		{"Kết thúc đối thoại"},
	}
	local szTitle = format("<color=yellow>%s<color>Ngươi có <color=yellow>%d<color> ngân lượng server liên kết, <color=yellow> số ngân lượng này là ngươi có thể đem từ server nguồn đến server công cộng, hoàn toàn không phải số ngân lượng của server công cộng. Ngân lượng server công cộng ngươi có thể đích thân đến server công cộng để kiểm tra. <color>", GetName(), GetTask(TSK_TRIP_MONEY))
	CreateNewSayEx(szTitle, tbOpt)
end

function sign_up(nServerId)
	local _, nValue = GetRoleEquipValue()
	local szTitle = format("Trị số binh giáp hiện tại của ngươi là %d, Ngươi muốn đi Tống Kim Liên Server cấp độ nào? <enter>", nValue)
	local tbOpt = {}
	for i=1, getn(BattleManagerDef) do
		local nMapId = BattleManagerDef[i][2]
		local pManager = BattleManagerList[nMapId]
		if pManager then
			if pManager.nMinEqValue and pManager.nMaxEqValue then
				szTitle = szTitle..format("%s yêu cầu giá trị binh giáp(%d~%d)<enter>", pManager.szName, pManager.nMinEqValue, pManager.nMaxEqValue)
			elseif pManager.nMinEqValue and not pManager.nMaxEqValue then
				szTitle = szTitle..format("%s yêu cầu giá trị binh giáp %d trở lên<enter>", pManager.szName, pManager.nMinEqValue)
			elseif pManager.nMaxEqValue and not pManager.nMinEqValue then
				szTitle = szTitle..format("%s yêu cầu giá trị binh giáp%d trở xuống<enter>", pManager.szName, pManager.nMaxEqValue)
			else
				szTitle = szTitle..format("%s không yêu cầu giá trị binh giáp", pManager.szName)
			end
			tinsert(tbOpt, {pManager.szName, select_mamager, {nMapId, nServerId}})
		end
	end
	tinsert(tbOpt, {"Kết thúc đối thoại"})
	CreateNewSayEx(szTitle, tbOpt)
end

function select_mamager(nMapId, nServerId)
	local pManager = BattleManagerList[nMapId]
	if not pManager then
		return
	end
	local _, nValue = GetRoleEquipValue()
	if (not pManager.nMinEqValue or nValue >= pManager.nMinEqValue) and
		(not pManager.nMaxEqValue or nValue <= pManager.nMaxEqValue) then
		local szServerName = TripC_GetServerName(nServerId)
		local nIfCanOffLine = check_if_can_offline()
		if szServerName and nIfCanOffLine == nil then
			TripC_Apply(szServerName, 0, pManager.nMapId, 1541, 3178)
		end
	else
		return  Talk(1, "", format("Giá trị binh giáp của ngươi(%d)không phù hợp yêu cầu", nValue))
	end
end

function get_item()
	tbAwardTemplet:Give({szName="Huyền Kim Ngọc Bài",tbProp={6,1,3035,1,0,0},}, 1, {"TRIP", "get item"})
end

--EventSys:GetType("AddNpcOption"):Reg("Vệ binh thành môn","Ta muốn nhận huyền Kim Ngọc Bài", get_item)