--zero 20070713 玉牌召唤
--第一个字节记录银 第二个字节记录金 第三个字节记录玉，因为只用一次，只需要记录时间
--tinhpn 20100720: forbid item
Include("\\script\\item\\forbid_jinpai_yupai.lua");

Include( "\\script\\event\\mengjiang2007\\callboss.lua" )
Include("\\script\\lib\\pay.lua");

--tinhpn 20100803: Patch Request
local tbUseOnlyInMap = 
{
	586,587,588,589,590,591,592,593,594,595,596,597,598,599,600,601,602,603,604,
}
local checkOnlyUseInMap = function()
	local nMapId = SubWorldIdx2MapCopy(SubWorld)
	for i = 1, getn( %tbUseOnlyInMap ) do		--特殊地图禁用
		if( %tbUseOnlyInMap[i] == nMapId ) then
			return 1
		end
	end
	return 0
end


yupai_Task=1827;
function main( nItemIdx )
	local TaskValue=GetTask(yupai_Task);
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	--if(nDate>20080331) then
	--	Say("令牌过了使用期限，无效了，只能丢掉",0)
	--	return 0;
	--end
	
	--tinhpn 20100803: Patch ReQuest
	-- if %checkOnlyUseInMap() ~= 1 then
		-- Msg2Player("Không thể sử dụng vật phẩm này tại đây.")
		-- return 1
	-- end
	
	--tinhpn 20100720: forbid item
	--if (ForbidMap() == 1) then
		--return 1
	--end

	if( GetLevel() < 90 ) then
		Say("Thật đáng tiếc, chỉ có người chơi cấp 90 trở lên mới có thể sử dụng.",0);
		return 1;
	end
	nDate = tonumber(GetLocalDate("%d"));
	if(nDate ~= GetByte(TaskValue,3) ) then --不是今天
		if( CallBoss(5) == 0) then
			TaskValue=SetByte(TaskValue,3,nDate); --设置玉牌日期 第1字节
			SetTask(yupai_Task,TaskValue);
			return 0;
		else
			return 1;
		end	
		
	else
		Say("Hôm nay đã sử dụng 1 Ngọc Bài rồi! Hãy đợi ngày mai mới có thể tiếp tục sử dụng!",0);
		return 1;
	end
end

function GetDesc(nItem)
end