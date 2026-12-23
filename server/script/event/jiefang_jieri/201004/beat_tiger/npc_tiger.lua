-- 寻花打虎 老虎
Include("\\script\\event\\jiefang_jieri\\201004\\beat_tiger\\head.lua")

function OnDeath(nNpcIndex)
	
	if tbBeatTiger:IsCarryOn() ~= 1 then
		Msg2Player("Hoạt động đã kết thúc");
		return
	end
	
	local nFieldId = tbBeatTiger:GetFieldId();
	if  nFieldId <= 0 then
		Msg2Player("Hoạt động vẫn chưa bắt đầu, xin hãy chú ý thời gian của đợt hoạt động đó.");
		return
	end		
	
	-- 记录怪物死亡时间
	local nDeathTime = GetCurServerTime();
	local tbPlayerInfo = tbBeatTiger.nValue_tbPlayerInfo[nFieldId].tbPlayer[GetName()];
	
	if tbPlayerInfo == nil then
		tbBeatTiger.nValue_tbPlayerInfo[nFieldId].tbPlayer[GetName()] = {nkillTime = nDeathTime, nAwardDate = 0,};
	else
		tbPlayerInfo.nkillTime = nDeathTime;
	end
	
	Msg2Player("Đại hiệp đã đả bại Sát Huyết Lão Hổ rồi, xin hãy đến Lưu Hương nhận thưởng!");
	
end

