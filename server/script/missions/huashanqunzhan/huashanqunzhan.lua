Include("\\script\\missions\\basemission\\class.lua")
IncludeLib("RELAYLADDER");
Include("\\script\\missions\\huashanqunzhan\\taskctrl.lua")

if huashanqunzhan then
	--return 
end

huashanqunzhan = tbBaseMission:new() --从基类继承下来


local tbMissionData = 
{
	nLatencyTime		= 45,
	nDuelTime			= 30,
	szPlayerDeathScript	= "\\script\\missions\\huashanqunzhan\\playerdeath.lua",
	szMatchName			= "Hoa Sơn Đại Chiến"
}


tbMissionData.tbMissionV =
{
	MISSION_STATE	= 1,
	SECOND_COUNTER	= 2,
	PLAYER_COUNT	= 3,
	MATCH_ID		= 4,
}
tbMissionData.tbMissionS = 
{
	WINER_INDEX		= 1,
}
function huashanqunzhan:_init(tbMissionData, tbRef)
	tbMissionData			= tbMissionData or {}
	self.tbLevelLimit		= tbMissionData.tbLevelLimit or self.tbLevelLimit
	self.nMissionId			= tbMissionData.nMissionId or self.nMissionId
	self.tbTimer			= tbMissionData.tbTimer	 or self.tbTimer
	self.tbMissionV			= tbMissionData.tbMissionV or self.tbMissionV
	self.tbMissionS			= tbMissionData.tbMissionS or self.tbMissionS
	self.nMapId				= tbMissionData.nMapId or self.nMapId
	self.tbRef				= tbRef or self.tbRef
	self.nLatencyTime		= tbMissionData.nLatencyTime or self.nLatencyTime
	self.nDuelTime			= tbMissionData.nDuelTime or self.nDuelTime
	self.szMatchName		= tbMissionData.szMatchName or self.szMatchName
	self.szPlayerDeathScript= tbMissionData.szPlayerDeathScript or self.szPlayerDeathScript
	self.TSK_Kill			= 1773
	self.TSK_Winer			= 1774
	self.TSK_MatchId		= 1775
	self.nMoney				= 200000
	self.nPlayerCountLimit	= 300
	self.nMinPlayerCountLimit = 10
end

huashanqunzhan.tbRevPos = 
{
	{2, 2594, 3508},
	{2, 2616, 3508},
	{2, 2603, 3513},
	{2, 2602, 3533},
	{2, 2602, 3548},
	{2, 2608, 3557},
	{2, 2617, 3571},
	{2, 2600, 3598},
	{2, 2608, 3598},
	{2, 2615, 3598},
	{2, 2613, 3585},
	{2, 2604, 3573},
	{2, 2592, 3570},
	{2, 2610, 3563},
	{2, 2603, 3514},
	{2, 2595, 3515},
	{2, 2594, 3514},
	{2, 2604, 3522},
}

function huashanqunzhan:OnInit()
	
	SetMissionV(self.tbMissionV.MISSION_STATE, 1)
	SetMissionV(self.tbMissionV.MATCH_ID, tonumber(GetLocalDate("%y%m%d%H%M")))
	ClearMapTrap(self.nMapId); 
end
	
function huashanqunzhan:OnPlayerJoin()
	
	--doFunByPlayer(nPlayerIndex, SetTask, self.TSK_Kills, 0)
	
	
	if Pay(self.nMoney) == 0 then
		self:GotoSignUpPlace()
		Msg2Player("Không đủ ngân lượng.")
		return Say("Không đủ ngân lượng.", 0)
	end
	SetMissionV(self.tbMissionV.PLAYER_COUNT, GetMissionV(self.tbMissionV.PLAYER_COUNT) + 1);
	
	
	SetTask(self.TSK_Kills, 0)
	SetTask(self.TSK_Winer, 0)
	SetTask(self.TSK_MatchId, GetMissionV(self.tbMissionV.MATCH_ID))
	SetDeathScript(self.szPlayerDeathScript)
	
	local nRand = random(1,getn(self.tbRevPos))
	SetTempRevPos(self.tbRevPos[nRand][1], self.tbRevPos[nRand][2]*32, self.tbRevPos[nRand][3]*32)
	--设置与帮会有关的变量，不允许在竞技场战改变某个帮会阵营的操作
	SetTaskTemp(200,1);
	--设置战斗状态
--		SetFightState(1);
	--玩家退出时，保存RV并，在下次等入时用RV(城市重生点，非退出点)
	SetLogoutRV(1);
	
	
	
	SetFightState(1);
	--无死亡惩罚
	SetPunish(0);
	--关闭组队功能
	SetCreateTeam(0);
	LeaveTeam()
	--打开PK开关 
	
	--设置仇杀
	ForbidEnmity( 1 )
	--开始应该都不能PK
	SetPKFlag(1)
	--禁止交易;
	DisabledStall(1);
	ForbitTrade(0);
	
	ForbidChangePK(1);
	SetCurCamp(4);	--设置临时阵营
	DisabledUseTownP(1);	--禁止使用回程；
	
	local nTimerCount = GetMissionV(self.tbMissionV.SECOND_COUNTER)
	local szMsg	= format("Thi đấu bắt đầu, thời gian còn lại là <color=yellow>%d<color> phút.", self.nDuelTime - nTimerCount)
	Msg2Player(szMsg)
	return 1
end

function huashanqunzhan:OnLeave()
	--关闭禁止光环
	ForbitAura(0)
	--关闭设置与帮会有关的变量，不允许在竞技场战改变某个帮会阵营的操作
	SetTaskTemp(200,0);
	--设置战斗状态
	SetFightState(0);
	--玩家退出时，保存RV并，在下次等入时用RV(城市重生点，非退出点)
	--SetLogoutRV(0);
	--死亡惩罚
	SetPunish(1);
	--开启组队功能
	SetCreateTeam(0);
	--打开PK开关 
	
	--设置仇杀
	ForbidEnmity( 0 )
	--开始应该都不能PK
	SetPKFlag(0)
	--关闭禁止交易;
	DisabledStall(0);
	ForbitTrade(0);
	
	local nCamp = GetCamp();
	SetCurCamp(nCamp);
	SetDeathScript(""); --清除死亡脚本
	ForbidChangePK(0);
	DisabledUseTownP(0);	--关闭禁止使用回程；	
end

function huashanqunzhan:OnClose()
	
	Msg2MSAll(self.nMissionId, "Thắng bại đã phân định.")
	SetMissionV(self.tbMissionV.MISSION_STATE, 2)
	local nPlayerCount	= GetMSPlayerCount(self.nMissionId, 0)
	local tbPlayer = {}
	if (nPlayerCount <= 0) then -- 比赛场没人者不处理
		return
	end;
	local idx, pidx = 0, 0;
	for i = 1, nPlayerCount do
		idx, pidx = GetNextPlayer(self.nMissionId, idx, 0);
		if (pidx > 0) then
			tinsert(tbPlayer, pidx)
		end;
		
		if (idx == 0) then
			break;
		end;
	end
	
	self:Judge(tbPlayer)
	for i = 1, getn(tbPlayer) do
		doFunByPlayer(tbPlayer[i], self.GotoSignUpPlace, self)
	end
	
end

function huashanqunzhan:OnTimer()
	local nTimerCount = GetMissionV(self.tbMissionV.SECOND_COUNTER)
	nTimerCount = nTimerCount + 1
	SetMissionV(self.tbMissionV.SECOND_COUNTER, nTimerCount)
	local nPlayerCount = GetMSPlayerCount(self.nMissionId, 0)
	local szMsg	= format("Thời gian thi đấu còn lại là <color=yellow>%d<color> phút.", self.nDuelTime - nTimerCount)
	
	
	if nTimerCount >= self.nDuelTime or nPlayerCount <= 1 then
		self:OnClose()		
	else
		Msg2MSAll(self.nMissionId, szMsg)
		Msg2MSAll(self.nMissionId, format("Số người còn lại: %d",nPlayerCount))
	end
	
	if nTimerCount >= self.nLatencyTime then
		Msg2MSAll("Thời gian đã đến.")
		self:CloseGame()
		return 
	end
	
	
end


function huashanqunzhan:Judge(tbPlayer)
	local nPlayerCount = getn(tbPlayer)
	
	if nPlayerCount > 1 then
		local compare = function (nPlayerIndex1, nPlayerIndex2)
			local Kills1 = doFunByPlayer(nPlayerIndex1, GetTask, %self.TSK_Kills)
			local Kills2 = doFunByPlayer(nPlayerIndex2, GetTask, %self.TSK_Kills)
			if Kills1 ~= Kills2 then
				return Kills1 > Kills2
			end
			local nLevel1 = doFunByPlayer(nPlayerIndex1, GetLevel)
			local nLevel2 = doFunByPlayer(nPlayerIndex2, GetLevel)
			if nLevel1 ~= nLevel2 then
				return nLevel1 < nLevel2
			end
			local nCurExp1 = doFunByPlayer(nPlayerIndex1, GetExp)
			local nCurExp2 = doFunByPlayer(nPlayerIndex2, GetExp)
			return nCurExp1 < nCurExp2
		end	
		sort(tbPlayer, compare)
	elseif nPlayerCount == 0 then
		return 
	end
	local szWinerName = doFunByPlayer(tbPlayer[1],GetName)
	local nCurTime = GetMissionV(self.tbMissionV.SECOND_COUNTER)
	
	
	local szMsg = format("Bạn là người chiến thắng cuối cùng, trong vòng <color=yellow>%d<color> phút có thể tiến hành nhận thưởng, nếu quá thời hạn sẽ không nhận được nữa.", self.nLatencyTime-nCurTime)
	SetMissionS(self.tbMissionS.WINER_INDEX, szWinerName)
	AddGlobalNews(format("Người chiến thắng cuối cùng của <color=red>%s<color>: <color=yellow>%s<color>.", self.szMatchName, szWinerName))
	
	local bilCountKill = doFunByPlayer(tbPlayer[1], GetTask, self.TSK_Kills)
	doFunByPlayer(tbPlayer[1], Msg2Player, "Bạn đã gạ gục được <color=yellow>"..bilCountKill.."<color> đối thủ, nhận được <color=yellow>"..(bilCountKill * 500000).."<color> điểm kinh nghiệm!")
	doFunByPlayer(tbPlayer[1], AddOwnExp, bilCountKill * 500000)
	doFunByPlayer(tbPlayer[1], SetTask, 5981, doFunByPlayer(tbPlayer[1], GetTask, 5981) + 1)
	doFunByPlayer(tbPlayer[1], Ladder_NewLadder, 10230, szWinerName, doFunByPlayer(tbPlayer[1], GetTask, 5981), 1)
	doFunByPlayer(tbPlayer[1], SetTask, self.TSK_Winer, GetMissionV(self.tbMissionV.PLAYER_COUNT))
	doFunByPlayer(tbPlayer[1], Msg2Player, szMsg)
end
	


function huashanqunzhan:GotoSignUpPlace()
	local nRand = random(1,getn(self.tbRevPos))
	NewWorld(self.tbRevPos[nRand][1], self.tbRevPos[nRand][2], self.tbRevPos[nRand][3])
	
end


huashanqunzhan:_init(tbMissionData)
