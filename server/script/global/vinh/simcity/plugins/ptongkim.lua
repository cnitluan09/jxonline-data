IncludeLib("BATTLE")
Include("\\script\\battles\\battlehead.lua")
Include("\\script\\battles\\marshal\\head.lua")

SimCityTongKim = {

	playerInTK = {}

}


SimCityTongKim.RANKS={"Binh Sĩ", "Hiệu úy", "Thống Lĩnh", "Phó Tướng", "Đại Tướng" , "Nguyên Soái"}

SimCityTongKim.ITEM_DROPRATE_TABLE = { 
						{ { 6,1,156,1,0,0 }, { 0.003,0.0200,0.0520,0.0400,0.0500,0.0600 } },	-- 战鼓
						{ { 6,1,157,1,0,0 }, { 0.003,0.0200,0.0520,0.0400,0.0500,0.0600 } },	-- 令旗
						{ { 6,1,158,1,0,0 }, { 0.003,0.0200,0.0300,0.0400,0.0500,0.0600 } },	-- 号角
						{ { 6,1,160,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0376,0.0360 } },	-- 金之战魂
						{ { 6,1,161,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0376,0.0360 } },	-- 木之战魂
						{ { 6,1,162,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0376,0.0360 } },	-- 水之战魂
						{ { 6,1,163,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0376,0.0360 } },	-- 火之战魂
						{ { 6,1,164,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0376,0.0360 } },	-- 土之战魂
						{ { 6,1,165,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0376,0.0120 } },	-- 金之护甲
						{ { 6,1,166,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0376,0.0120 } },	-- 木之护甲
						{ { 6,1,167,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0376,0.0120 } },	-- 水之护甲
						{ { 6,1,168,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0376,0.0120 } },	-- 火之护甲
						{ { 6,1,169,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0376,0.0120 } },	-- 土之护甲
						{ { 6,1,170,1,0,0 }, { 0.002,0.0360,0.0180,0.0390,0.0140,0.0360 } },	-- 金之利刃
						{ { 6,1,171,1,0,0 }, { 0.002,0.0360,0.0180,0.0390,0.0140,0.0360 } },	-- 木之利刃
						{ { 6,1,172,1,0,0 }, { 0.002,0.0360,0.0180,0.0390,0.0140,0.0360 } },	-- 水之利刃
						{ { 6,1,173,1,0,0 }, { 0.002,0.0360,0.0180,0.0390,0.0140,0.0360 } },	-- 火之利刃
						{ { 6,1,174,1,0,0 }, { 0.002,0.0360,0.0180,0.0390,0.0140,0.0360 } },	-- 土之利刃
						{ { 6,1,175,1,0,0 }, { 0.002,0.0200,0.0400,0.0390,0.0140,0.0120 } },	-- 行军丹
						{ { 6,1,176,1,0,0 }, { 0.002,0.0200,0.0400,0.0390,0.0140,0.0120 } },	-- 小还丹
						{ { 6,1,177,1,0,0 }, { 0.002,0.0200,0.0400,0.0390,0.0140,0.0120 } },	-- 五花露
						{ { 6,1,178,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用外普丸
						{ { 6,1,179,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用外毒丸
						{ { 6,1,180,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用外冰丸
						{ { 6,1,181,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用内普丸
						{ { 6,1,182,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用内毒丸
						{ { 6,1,183,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用内冰丸
						{ { 6,1,184,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用内火丸
						{ { 6,1,185,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用内电丸
						{ { 6,1,186,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用长命丸
						{ { 6,1,187,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用加跑丸
						{ { 6,1,188,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用高闪丸
						{ { 6,1,189,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用高中丸
						{ { 6,1,190,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用飞速丸
						{ { 6,1,191,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用普防丸
						{ { 6,1,192,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用冰防丸
						{ { 6,1,193,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用雷防丸
						{ { 6,1,194,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用火防丸
						{ { 6,1,195,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 宋金专用毒防丸
						{ { 6,1,207,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0360 } },	-- 疾风之靴	
						{ { 6,1,209,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0360 } },	-- 白驹护腕	
						{ { 6,1,210,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	-- 后羿之眼	
						{ { 6,1,211,1,0,0 }, { 0.002,0.0200,0.0130,0.0160,0.0140,0.0120 } },	-- 问号
						{ { 6,1,208,1,0,0 }, { 0.002,0.0200,0.0180,0.0160,0.0140,0.0120 } },	--三清之气
						{ { 6,1,212,1,0,0 }, { 0.003,0.0200,0.0150,0.0200,0.0200,0.0200 } },	--信鸽
						{ { 6,1,214,1,0,0 }, { 0.003,0.0200,0.0520,0.0200,0.0200,0.0200 } },	--抗弹之角
					  }
					  
SimCityTongKim.NPC_RANK_DROPRATE_TABLE = { 1, 1, 2, 3, 4, 5 }


function SimCityTongKim:OnDeathTest( nNpcIndex )
	State = GetMissionV(MS_STATE) ;
	if (State ~= 2) then
		return
	end
	
	--如果是死于其它Npc则不统计排行
	if (PlayerIndex == nil or PlayerIndex == 0) then
		return
	end
	local rank = 1
	self:dropItem( nNpcIndex, rank, PlayerIndex )
	BT_SetData(PL_KILLNPC, BT_GetData(PL_KILLNPC) + 1);
	BT_SetData(PL_KILLRANK1 + rank - 1, BT_GetData(PL_KILLRANK1 + rank - 1) + 1)
	pointnpc = bt_addtotalpoint(BT_GetTypeBonus(PL_KILLRANK1 + rank - 1, GetCurCamp()))
	mar_addmissionpoint(BT_GetTypeBonus(PL_KILLRANK1 + rank - 1, GetCurCamp()))
	if (pointnpc == nil or pointnpc == 0 ) then
		Msg2Player("Bạn nhận được <color=yellow>0<color> điểm tích lũy!")
	else
		Msg2Player("Bạn nhận được <color=yellow>"..pointnpc .."<color> điểm tích lũy!")
	end
	BT_SortLadder()
	BT_BroadSelf()
end;

function SimCityTongKim:OnDeath( nNpcIndex , currank)
	State = GetMissionV(MS_STATE)
	if (State ~= 2) then
		return
	end
	
	if (PlayerIndex == nil or PlayerIndex == 0) then
		return
	end 

	local DeathName = GetNpcName(nNpcIndex)	
	self:dropItem( nNpcIndex, currank, PlayerIndex )
	local launchrank = BT_GetData(PL_CURRANK)
	
	LaunName = GetName();
	--更新杀Npc数目和排行榜
	BT_SetData(PL_KILLPLAYER, BT_GetData(PL_KILLPLAYER) + 1) --记录玩家杀其它玩家的总数
	serieskill = BT_GetData(PL_SERIESKILL) + 1
	BT_SetData(PL_SERIESKILL, serieskill) --记录玩家当前的连斩数
		
	if (TAB_SERIESKILL[launchrank] and TAB_SERIESKILL[launchrank][currank] == 1) then
		serieskill_r = GetTask(TV_SERIESKILL_REALY) 
		serieskill_r = serieskill_r + 1
		SetTask(TV_SERIESKILL_REALY,serieskill_r)

		if (mod(serieskill_r, 3) == 0) then
			if (deathcamp == 1) then
				local npoint = bt_addtotalpoint(BT_GetTypeBonus(PL_MAXSERIESKILL, 2)) or 0 
				mar_addmissionpoint(BT_GetTypeBonus(PL_MAXSERIESKILL, 2))
				Msg2Player("<color=yellow> bạn nhận được điểm tích lũy Liên trảm "..npoint)
			else
				local npoint = bt_addtotalpoint(BT_GetTypeBonus(PL_MAXSERIESKILL, 1)) or 0
				mar_addmissionpoint(BT_GetTypeBonus(PL_MAXSERIESKILL, 1))
				Msg2Player("<color=yellow> bạn nhận được điểm tích lũy Liên trảm "..npoint)
			end
		end
	end
	if (BT_GetData(PL_MAXSERIESKILL) < serieskill) then 
		BT_SetData(PL_MAXSERIESKILL, serieskill) -- 统计玩家的最大连斩数
	end
	
	local rankradio = 1;
	
	if ( RANK_PKBONUS[launchrank] == nil or RANK_PKBONUS[launchrank][currank] == nil) then
		rankradio = 1
		--print("battle rank tab error!!!please check it !")
		return 1
	else
		rankradio = RANK_PKBONUS[launchrank][currank]
	end
	local earnbonus = 0
	earnbonus = floor(BT_GetTypeBonus(PL_KILLPLAYER, 1) * rankradio)
	pointplayer = bt_addtotalpoint(earnbonus) or 0
	mar_addmissionpoint(earnbonus)
	Msg2Player("<color=yellow> Bạn hạ gục đối phương nhân và nhận dược <color>"..pointplayer.." <color=yellow>điểm tích lũy " )

	local rankname = "";
	rankname = tbRANKNAME[currank]
	launchrank = BT_GetData(PL_CURRANK)
	launrankname = tbRANKNAME[launchrank]
	
	BT_SortLadder();
	BT_BroadSelf();

	str  = "Người chơi "..launrankname.." "..LaunName.." hạ trọng thương "..DeathName..", tổng PK là "..BT_GetData(PL_KILLPLAYER);
	
	Msg2Player("<color=pink> Chúc mừng! Bạn đã hạ được: "..DeathName..", Tổng PK là "..BT_GetData(PL_KILLPLAYER))
	Msg2MSAll(MISSIONID, str);

	
	local nW, nX, nY = CallPlayerFunction(PlayerIndex, GetWorldPos)
	if not self.playerInTK[nW] then
		self.playerInTK[nW] = {}
	end
	self.playerInTK[nW][pId] = {
		phe = "T",
		rank = launrankname,
		score = BT_GetData(PL_TOTALPOINT),
		name = LaunName
	}

end;



function SimCityTongKim:dropItem( nNpcIndex, nNpcRank, nBelongPlayerIdx )
	local nItemCount = getn( self.ITEM_DROPRATE_TABLE );
	local nMpsX, nMpsY, nSubWorldIdx = GetNpcPos( nNpcIndex );
	
	for nDropTimes = 1, self.NPC_RANK_DROPRATE_TABLE[nNpcRank] do
		local nRandNum = random();
		local nSum = 0;
		for i = 1, nItemCount do
			nSum = nSum + self.ITEM_DROPRATE_TABLE[i][2][nNpcRank];
			if( nSum > nRandNum ) then
				DropItem( nSubWorldIdx, nMpsX, nMpsY, nBelongPlayerIdx, self.ITEM_DROPRATE_TABLE[i][1][1], self.ITEM_DROPRATE_TABLE[i][1][2], self.ITEM_DROPRATE_TABLE[i][1][3], self.ITEM_DROPRATE_TABLE[i][1][4], self.ITEM_DROPRATE_TABLE[i][1][5], self.ITEM_DROPRATE_TABLE[i][1][6], self.ITEM_DROPRATE_TABLE[i][1][7] );
				break
			end
		end
	end
end

 
function SimCityTongKim:announceRank(nW, name, newRank)
	Msg2Map(nW, "<color=white>"..name.."<color> thăng cấp <color=yellow>"..self.RANKS[newRank].."<color>")
end