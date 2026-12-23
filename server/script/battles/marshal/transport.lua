IncludeLib("BATTLE");
Include("\\script\\battles\\battlehead.lua")
Include("\\script\\battles\\marshal\\head.lua")
Include("\\script\\battles\\modified_transport.lua")

--传送员
function main()
	Say("Trinh sát tiền tuyến: Ta là trinh sát tiền tuyến, người cần gì cứ nói?",2, "Đưa ta ra tiền tuyến!/transport", "Không có gì./cancel");
end

--传送
function transport()
	
	if GetMissionV(MS_TIMER1) < RUNGAME_TIME then 
		Say("Trinh sát tiền tuyến: Chiến sự vẫn chưa mở, xin các hạ đừng nôn nóng!",1, "Ta đang sôi sục nhiệt huyết để ra sức nhỏ mọn này đền đáp đại quốc!/cancel");
		return
	end
	
	local RestTime =  GetGameTime() - BT_GetData(PL_LASTDEATHTIME) 
	if ( RestTime < TIME_PLAYER_REV) then
		Say((TIME_PLAYER_REV - RestTime) .. " giây sau bạn mới có thể rời khỏi hậu doanh! Xin đợi chút nữa!", 0)
		return
	end
	
	local nArea = nil;
	local nCamp = BT_GetData(PL_BATTLECAMP);	 
	if nCamp == 1 then
		nArea = BT_GetGameData(GAME_CAMP1AREA);
	else
		nArea = BT_GetGameData(GAME_CAMP2AREA);	
	end	
	tbVNG_Transport:Dialog(nArea)

	 
end

--取消
function cancel()
	return
end