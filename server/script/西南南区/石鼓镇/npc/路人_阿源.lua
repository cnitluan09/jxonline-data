-- 石鼓镇　路人　阿源
-- byÊºDan_Deng(2003-09-16)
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
	Talk(1,"","Hừ! Đàn ông bên ngoài đều cho con gái rằng Thúy Yên đẹp. Đúng là bọn họ đẹp thật, nhưng hoa nào mà không có độc? Đụng đến bọn họ ngươi có chết cũng không biết tại sao! ")
end;
