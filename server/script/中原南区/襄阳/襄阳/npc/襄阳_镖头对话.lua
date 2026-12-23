--中原南区 襄阳府 镖头对话
Include("\\script\\misc\\eventsys\\eventsys.lua")
Include("\\script\\dailogsys\\dailog.lua")

function main()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	EventSys:GetType("AddNpcOption"):OnEvent(szNpcName,tbDailog , nNpcIndex)
	if getn(tbDailog.tbOptionList) > 0 then
		tbDailog:AddOptEntry("Ta đến tìm ông có việc khác", old_main)
		tbDailog:Show()
	else
		old_main()
	end
end
function old_main()
Say("Tiêu Cục uy vũ ta nổi tiếng ở Tương Ngạc. Các bằng hữu hắc bạch đạo rất nhiều. Ngay cả quan phủ cũng thường nhờ bọn ta.Ha ha! Chỉ cần có tiền nhiều, hàng gì bọn ta cũng dám nhận!", 0);
end;


