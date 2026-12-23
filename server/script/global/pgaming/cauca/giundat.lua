Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\lib\\progressbar.lua")
Include("\\script\\lib\\awardtemplet.lua")

local nHideTime = 10

local _limit = function()
	if (GetLevel() < 50) then
	Talk(1,"","<color=yellow>Đẳng cấp 50 trở lên <color> mới bắt giun.")
	return 1;
	end	
	if (0 == GetCamp()) then
	Talk(1,"","Bạn chưa gia nhập <color=yellow> Môn Phái <color> không thể bắt giun")
	return 1;
end
end

local _OnBreak = function()
	Msg2Player("Thu thập đã bị gián đoạn.")
end

local _GetAward = function(nNpcIndex, dwNpcId)
	if nNpcIndex <= 0 or GetNpcId(nNpcIndex) ~= dwNpcId then
		return
	end
	
	if IsNpcHide(nNpcIndex) == 1 then
		return 0
	end

	if CalcFreeItemCellCount() < 1 then
		Talk(1,"","Hãy Để Trống Tối Thiểu 1 Ô Rồi hãy bắt giun")
		return
	end 
	
	if (GetFightState() == 0) then
	Talk(1,"","Trạng thái phi chiến đấu không bắt giun")
	return 1;
	end
local nYear  = tonumber(date("%y"));
local nMonth  = tonumber(date("%m"));
local nDay  = tonumber(date("%d")) + 1;
if nDay < 10 then
nDay2 = "0"..nDay..""
else
nDay2 = nDay
end
if nMonth < 10 then
nMonth2 = "0"..nMonth..""
else
nMonth2 = nMonth
end
local nTime = "20"..nYear..""..nMonth2..""..nDay2..""
	tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4897,0,0,0},nCount = 1,nExpiredTime = nTime}, "test", 1);	
	HideNpc(nNpcIndex, %nHideTime * 18)
	
end 


function main()
local nNpcIndex = GetLastDiagNpc()
local dwNpcId = GetNpcId(nNpcIndex)
	if %_limit() then
		return
	end
	tbProgressBar:OpenByConfig(20, %_GetAward, {nNpcIndex, dwNpcId}, %_OnBreak)
end