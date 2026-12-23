Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\lib\\progressbar.lua")
Include("\\script\\lib\\awardtemplet.lua")

local nHideTime = 7200

local _limit = function()
	if (GetLevel() < 50) then
	Talk(1,"","<color=yellow>Đẳng cấp 50 trở lên <color> mới gặt cỏ.")
	return 1;
	end	
	if (0 == GetCamp()) then
	Talk(1,"","Bạn chưa gia nhập <color=yellow> Môn Phái <color> không thể gặt cỏ")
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
		Talk(1,"","Hãy Để Trống Tối Thiểu 1 Ô Rồi Thu Hoạch")
		return
	end 

	tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4891,0,0,0},nCount = 1}, "test", 1);
	AddGlobalNews(format("Chúc mừng <color=green>%s<color> hái được <color=red>Cỏ Tươi<color> tại  <color=yellow>%s<color> ở Mạc Bắc Thảo Nguyên",GetName(),"Điểm 2 154/150"))	
	HideNpc(nNpcIndex, %nHideTime * 18)
	
end 


function main()
local nNpcIndex = GetLastDiagNpc()
local dwNpcId = GetNpcId(nNpcIndex)
	if %_limit() then
		return
	end
	tbProgressBar:OpenByConfig(1000, %_GetAward, {nNpcIndex, dwNpcId}, %_OnBreak)
end



