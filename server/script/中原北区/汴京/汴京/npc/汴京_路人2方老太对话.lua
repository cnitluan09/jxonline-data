--中原北区 汴京府 路人2方老太对话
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
	Say("Phương lão thái: Thảm họa Tĩnh Khang năm đó suốt đời ta không thể quên, năm đó ta mới 18 tuổi, vừa mới đính hôn còn chưa qua nhà chồng. Vị hôn phu bị bắt ra chiến trường đánh trận, không ngờ một đi không trở lại, dáng thương cho ta đã thủ tiết đợi chàng s",0)
end

