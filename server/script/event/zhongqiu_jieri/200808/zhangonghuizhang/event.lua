

Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\event\\zhongqiu_jieri\\200808\\taskctrl.lua")
function zhongqiu0808_zhangonghuizhang(nBattleLevel, i)
	local nDate = tonumber(GetLocalDate("%y%m%d"))
	local tbItem = 	{szName="Huy chương chiến công", tbProp={6, 1, 1818, 1, 0, 0}}
	if nDate >= zhongqiu0808_ZhanGongStartTime and nDate <= zhongqiu0808_ZhanGongEndTime then
		if zhongqiu0808_PlayerLimit() == 1 and nBattleLevel == 3  then
			if BT_GetData(PL_CURRANK) == 5 then
				Msg2Player("Tặng đại hiệp 1 Huy chương chiến công vì thành tích xuất sắc!")
				tbAwardTemplet:GiveAwardByList(tbItem,tbItem.szName )
			else
				Msg2Player("Huy chương chiến công chỉ có thể tặng cho người chơi đạt danh hiệu đại tướng, hãy cố gắng hơn trong lần sau!")
			end
		end
	end
	
	
	
end

function zhongqiu0808_gongxuanlingpai()
	local tbSay = 
	{
		"<dec><npc>Dùng 2000 điểm tích lũy Tống Kim đổi 1 Công trạng lệnh bài.",
		"Xác nhận/zhongqiu0808_gongxuanlingpai_ok",
		"Hủy bỏ /no"
	}
	CreateTaskSay(tbSay)
end

function zhongqiu0808_gongxuanlingpai_ok()
	if GetLevel() < 120 or IsCharged() ~= 1 then 
		return Say("Chỉ có nhân vật cấp 120 trở lên đã nạp thẻ mới có thể đổi Công Trạng Lệnh Bài.", 0)
	end
	
	local tbItem = 	{szName="Công trạng lệnh bài", tbProp={6, 1, 1819, 1, 0, 0}}
	local nPoint = 2000
	if nt_getTask(747) < nPoint then
		Say(format("Điểm tích lũy của bạn không đủ %d, không đủ để đổi Công trạng lệnh bài.", nPoint),0);
		return 0;
	end
	nt_setTask(747, floor(nt_getTask(747) - nPoint));
	tbAwardTemplet:GiveAwardByList(tbItem,tbItem.szName )
end