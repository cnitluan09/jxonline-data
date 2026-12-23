Include("\\script\\activitysys\\npcdailog.lua")
Include("\\script\\missions\\basemission\\lib.lua")
Include("\\script\\missions\\zhaojingling\\head.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\objbuffer_head.lua")

local tbPaiMingAward = 
{
	[1] = 
	{
		nExp_tl = 20e6	
	},
	[2] = 
	{
		nExp_tl = 15e6
	},
	[3] = 
	{
		nExp_tl = 13e6
	},
	[4] = 
	{
		nExp_tl = 10e6
	},
	[5] = 
	{
		nExp_tl = 8e6
	},
	[6] = 
	{
		nExp_tl = 6e6
	},
	[7] = 
	{
		nExp_tl = 5e6
	},
	[8] = 
	{
		nExp_tl = 4e6
	},
	[9] = 
	{
		nExp_tl = 3e6
	},
	[10] = 
	{
		nExp_tl = 2e6
	},
}

local tbAllPaiMingAward = 
{
	[1]={
		[1]={szName="Chí Tôn Bí Bảo",tbProp={6,1,2375,1,0,0},nRate = 20.0,nCount = 3,},
		[2]={szName="Tài Bảo Thủy Tặc",tbProp={6,1,2376,1,0,0},nRate = 40.0,nCount = 4,},
		[3]={nJxb=1,nRate = 20.0,nCount = 30000000,},
		[4]={nExp_tl=1,nRate = 20.0,nCount = 60000000,},
	},
	[2]={
		[1]={szName="Chí Tôn Bí Bảo",tbProp={6,1,2375,1,0,0},nRate = 20.0,nCount = 2,},
		[2]={szName="Tài Bảo Thủy Tặc",tbProp={6,1,2376,1,0,0},nRate = 40.0,nCount = 3,},
		[3]={nJxb=1,nRate = 20.0,nCount = 24000000,},
		[4]={nExp_tl=1,nRate = 20.0,nCount = 48000000,},
	},
	[3]={
		[1]={
			[1]={szName="Chí Tôn Bí Bảo",tbProp={6,1,2375,1,0,0},},
			[2]={szName="Tài Bảo Thủy Tặc",tbProp={6,1,2376,1,0,0},},
			nRate = 25.0,
		},
		[2]={szName="Tài Bảo Thủy Tặc",tbProp={6,1,2376,1,0,0},nRate = 25.0,},
		[3]={nJxb=1,nRate = 25.0,nCount = 22000000,},
		[4]={nExp_tl=1,nRate = 25.0,nCount = 44000000,},
	},
	[4]={
		[1]={szName="Tài Bảo Thủy Tặc",tbProp={6,1,2376,1,0,0},nRate = 33.0,nCount = 2,},
		[2]={nJxb=1,nRate = 33.0,nCount = 18000000,},
		[3]={nExp_tl=1,nRate = 34.0,nCount = 36000000,},
	},
	[5]={
		[1]={szName="Tài Bảo Thủy Tặc",tbProp={6,1,2376,1,0,0},nRate = 33.0,nCount = 2,},
		[2]={nJxb=1,nRate = 33.0,nCount = 16000000,},
		[3]={nExp_tl=1,nRate = 34.0,nCount = 32000000,},
	},
	[6]={
		[1]={szName="Chí Tôn Bí Bảo",tbProp={6,1,2375,1,0,0},nRate = 33.0,},
		[2]={nJxb=1,nRate = 33.0,nCount = 12000000,},
		[3]={nExp_tl=1,nRate = 34.0,nCount = 24000000,},
	},
	[7]={
		[1]={szName="Tài Bảo Thủy Tặc",tbProp={6,1,2376,1,0,0},nRate = 33.0,},
		[2]={nJxb=1,nRate = 33.0,nCount = 10000000,},
		[3]={nExp_tl=1,nRate = 34.0,nCount = 20000000,},
	},
	[8]={
		[1]={szName="Tài Bảo Thủy Tặc",tbProp={6,1,2376,1,0,0},nRate = 33.0,},
		[2]={nJxb=1,nRate = 33.0,nCount = 8000000,},
		[3]={nExp_tl=1,nRate = 34.0,nCount = 16000000,},
	},
	[9]={
		[1]={nJxb=1,nRate = 50.0,nCount = 5000000,},
		[2]={nExp_tl=1,nRate = 50.0,nCount = 10000000,},
	},
	[10]={
		[1]={nJxb=1,nRate = 50.0,nCount = 3000000,},
		[2]={nExp_tl=1,nRate = 50.0,nCount = 6000000,},
	},
}

local szRemoteScript = "\\script\\event\\zhaojingling\\event.lua"

function dialogmain()
	local tbOpt = {}
	local szTitleMsg = "<npc>Chàng trai trẻ, ngươi muốn huấn luyện năng lực phản ứng của mình không? Thử tìm càng nhiều <color=yellow> Mộc Nhân <color> nhé, sẽ nhận được phần thưởng"
	local szTitleMsg = format("%s, mỗi ngày ngươi chỉ có <color=yellow>%d<color>lần cơ hội có thể tham gia miễn phí, cố gắng tập luyện đi nhé!", szTitleMsg, MAXGAMETIME)
	tinsert(tbOpt, {"Ta muốn thử xem", onok})
	tinsert(tbOpt, {"Nhận lãnh phần thưởng", getaward})
--	tinsert(tbOpt, {"查看前一天的前十名", querytopten})
	tinsert(tbOpt, {"Về việc huấn luyện Mộc Nhân", detail})	
	tinsert(tbOpt, {"Ta hiện tại rất bận, khi khác sẽ quay lại.", oncancel})
	CreateNewSayEx(szTitleMsg, tbOpt)
end

function onok()
	local tbOpt = {}
	tinsert(tbOpt, {"Được!", wantjoin})
	tinsert(tbOpt, {"Ta có việc gấp, hãy đợi ta tí", oncancel})
	CreateNewSayEx("<npc>Ngươi qua bên kia chuẩn bị đi, đợi một lát sẽ bắt đầu chuẩn bị", tbOpt)
end

function wantjoin()
	if checkjoingame() ~= 1 then
		return
	end
	dojoingame()
end

function detail()
	local tbOpt = {}
	tinsert(tbOpt, {"Ta biết rồi!", oncancel})
	CreateNewSayEx("<npc>Huấn luyện Mộc Nhân một trận là<color=yellow>15<color> phút, trong đó có<color=yellow>5<color> phút chuẩn bị, sau khi báo danh tham gia ngươi sẽ được đưa đến bản đồ chuẩn bị, sau khi hoạt động bắt đầu ngươi  sẽ được đưa vào đấu trường huấn luyện,nếu như ở đó ngươI nhìn thấy <color=yellow> Mộc Nhân<color>chỉ cần dùng chuột<color=yellow> click chuột trái <color> lên nó là được, tuy nhiên ngươI sẽ bị người chơi khác cản trở, trong lúc này ngươi có thể sử dụng đạo cụ để ứng phó với tình hình như vậy, chỉ cần ngươI tìm được nhiều <color=yellow> Mộc Nhân<color> sẽ nhận được phần thưởng đáng kể", tbOpt)
end

function oncancel()
end

function checkjoingame()
	if PlayerFunLib:CheckTotalLevel(MINLEVEL, "Cấp 125 và cấp 125 trở lên hoặc những tráng sỹ đã trùng sinh mới được tham gia hoạt động Mộc Nhân này", ">=") ~= 1 then
		return
	end
	local nCurHour = tonumber(GetLocalDate("%H"))
	if nCurHour >= 0 and nCurHour < 12 then
		Talk(1, "", "Mỗi ngày vào lúc 12:00 đến 24:00 bắt đầu hoạt động Bắt Mộc Nhân, hiện tại không phải là thời gian diễn ra hoạt động")
		return
	end
	local nTimes = GetTaskA(TSK_PLAYTIMES, TSK_DAYKEY)
	if nTimes >= MAXGAMETIME then
		Talk(1, "", "Mỗi ngày chỉ có thể tham gia 3 trận đấu, ngày mai hãy đến nhé")
		return
	end
	
	if GetTask(TSK_RANK) ~= 0 and GetTask(TSK_COUNT_ONETIME) > 0 then
		Talk(1, "", "Cần phải nhận phần thưởng của trận ngày hôm qua mới tiếp tục tham gia được, nhanh đi nhận thưởng đi")
		return
	end

	return 1
end

function dojoingame()
	local nMapId, nX, nY = GetWorldPos()
	SetTask(TSK_LEAVERMAPID, nMapId)
	SetTask(TSK_LEAVERPOSX, nX)
	SetTask(TSK_LEAVERPOSY, nY)
	DynamicExecuteByPlayer(PlayerIndex, "\\script\\missions\\zhaojingling\\templet\\gametemplet.lua", "GameTemplet:MoveTo", PREPARE_MAP, POSPATH, 2, PREPAREPOSENDLINE)	
end

function getaward()
	local tbOpt = {}
	tinsert(tbOpt, {"Nhận thưởng xếp hạng mỗi trận", getonetimeaward})
	--Change request 14/7/2011 - Modified by DinhHQ - 20110714
--	tinsert(tbOpt, {"Phần thưởng tổng xếp hạng mỗi ngày", getallpaimingaward})
	CreateNewSayEx("<npc>Hãy nhận hết phần thưởng của trận trước đó rồi mói có thể tiếp tục tham gia trận tiếp theo", tbOpt)		
end

function checkbox()
	local nWidth = 1
	local nHeight = 1
	local nCount = 2
	if CountFreeRoomByWH(nWidth, nHeight) >= nCount then
		return 1
	else
		local szMsg = format("Để bảo đảm tài sản của đại hiệp, xin hãy để trống %d %dx%d hành trang", nCount, nWidth, nHeight)
		Talk(1,"", szMsg)
		return
	end
end

function getonetimeaward()
	local nRank = GetTask(TSK_RANK)
	local nCount = GetTask(TSK_COUNT_ONETIME)
	if nRank <= 0 or nRank > 10 then
		Talk(1, "", "Không có phần thưởng để nhận")
		return
	end
	if nCount <= 0 then
		Talk(1, "", "Không có phần thưởng để nhận")
		return		
	end
	
	if checkbox() ~= 1 then
		return
	end
	tbAwardTemplet:GiveAwardByList(%tbPaiMingAward[nRank], "Nhận thưởng xếp hạng mỗi trận hoạt động Mộc Nhân")
	SetTask(TSK_RANK, 0)
end

function getallpaimingaward()
	local nIsAward = GetTaskA(TSK_IS_AWARD, TSK_IS_AWARD_DAYKEY)
	if nIsAward > 0 then
		Talk(1, "", "Phần thưởng tổng xếp hạng đã nhận rồi")
		return
	end
	local obj = ObjBuffer:New()
	obj:Push(GetName())
	DynamicExecute("\\script\\missions\\zhaojingling\\enterdialog.lua",
		"RemoteExecute", %szRemoteScript, "tbJingLing:g2s_GetFormerPaiMing", obj.m_Handle, "receivepaiming", 0)
	obj:Destroy()		
end

function receivepaiming(nParam, ResultHandle)
	local szName = ObjBuffer:PopObject(ResultHandle)
	local nPaiMing = ObjBuffer:PopObject(ResultHandle)
	local nPlayerIndex = SearchPlayer(szName)
	if nPlayerIndex == nil or nPlayerIndex <= 0 then
		return
	end
	if nPaiMing ~= nil and nPaiMing <= 10 then
		if dogetallpaimingaward(nPlayerIndex, nPaiMing) == 1 then
			CallPlayerFunction(nPlayerIndex, AddTaskA, TSK_IS_AWARD, TSK_IS_AWARD_DAYKEY, 1)
			CallPlayerFunction(nPlayerIndex, Msg2Player, format("Nhận thưởng tổng xếp hạng thứ %s", nPaiMing))
		end
	else
		CallPlayerFunction(nPlayerIndex, Talk, 1, "", "Không có phần thưởng để nhận")
	end
end

function dogetallpaimingaward(nPlayerIndex, nPaiMing)
	if CallPlayerFunction(nPlayerIndex, checkbox) ~= 1 then
		return 
	end 
	CallPlayerFunction(nPlayerIndex, tbAwardTemplet.GiveAwardByList, tbAwardTemplet, %tbAllPaiMingAward[nPaiMing], "Nhận phần thưởng  xếp hạng mỗi ngày hoạt động Mộc Nhân")
	return 1
end

function querytopten()
	local obj = ObjBuffer:New()
	obj:Push(GetName())
	DynamicExecute("\\script\\missions\\zhaojingling\\enterdialog.lua",
		"RemoteExecute", %szRemoteScript, "tbJingLing:g2s_QueryTopTen", obj.m_Handle, "displaytopten", 0)
	obj:Destroy()			
end

function displaytopten(nParam, ResultHandle)
	local szName = ObjBuffer:PopObject(ResultHandle)
	local nPlayerIndex = SearchPlayer(szName)
	if nPlayerIndex == nil or nPlayerIndex <= 0 then
		return
	end
	
	local tbTopTen = ObjBuffer:PopObject(ResultHandle)
	if tbTopTen == nil then
		CallPlayerFunction(nPlayerIndex, Talk, 1, "", "Trước mắt vẫn chưa có xếp hạng")
		return
	end
	local nCount = getn(tbTopTen)
	if nCount == 0 then
		CallPlayerFunction(nPlayerIndex, Talk, 1, "", "Trước mắt vẫn chưa có xếp hạng")
		return
	end
	local szMsg = format("%-32s%-10s\n", "Tên", "Số điểm")
	for i=1, nCount do
		local szTemp = format("%-32s%-10d\n", tbTopTen[i][1], tbTopTen[i][2])
		szMsg = szMsg.. szTemp
	end
	CallPlayerFunction(nPlayerIndex, CreateNewSayEx, szMsg, {{"Kết thúc đối thoại"}})
end


