Include("\\script\\trip\\define.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua")

--local nExchangeTaskId = 2906
--local nExchangeTaskId_Date = 2907
local tbXunJinYuPai = {szName = "Huyền Kim Ngọc Bài", tbProp = {6, 1, 3035, 1, 0, 0},}
local POINT2EXP_RATE = 3000

tbTripBattlePoint2Exp = {}



function tbTripBattlePoint2Exp:DialogMain()
	local szTitle = format("Tỉ lệ quy đổi điểm cống hiến liên server và kinh nghiệm là 1:%d", %POINT2EXP_RATE)
	local tbOpt =
	{
		{"Kiểm tra điểm cống hiến liên server", self.QueryPoint,{self}},
		{"Đổi kinh nghiệm", self.ToExp,{self}},
		{"Kết thúc đối thoại"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end


function tbTripBattlePoint2Exp:QueryPoint()
	local nTaskValue = GetTask(%TSK_TRIP_BATTLE_POINT)
	local szName = GetName()
	local szTitle = format("<npc><color=yellow>%s<color>Điểm cống hiến liên server của ngươi là <color=yellow>%d<color>", szName, nTaskValue)
	local tbOpt =
	{
		{"Trở về", self.DialogMain, {self}},
		{"Ta biết rồi!"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function tbTripBattlePoint2Exp:ToExp()
	
	local nMaxValue = GetTask(%TSK_TRIP_BATTLE_POINT)
	if nMaxValue <= 0 then
		return Talk(1, "", "Xin lượng thứ điểm cống hiến liên server của ngươi đã được đổi hết rồi")
	end
	
	g_AskClientNumberEx(0, nMaxValue, format("Còn dư lại %d có thể đổi", nMaxValue), {self.GetExp, {self}})
end

function tbTripBattlePoint2Exp:GetExp(nValue)
	local nCurValue = GetTask(%TSK_TRIP_BATTLE_POINT)
	if nCurValue < nValue then
		nValue = nCurValue
	end
	if nValue <= 0 then
		return
	end
	SetTask(%TSK_TRIP_BATTLE_POINT, nCurValue - nValue)
	
	local nAddExp = nValue * %POINT2EXP_RATE
	
	tbAwardTemplet:Give( {nExp_tl = nAddExp}, 1, {"TRIP", "EXCHANGE EXP"})
end