--西北南区 凤翔府 茶馆老板对话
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
	i = random(0,1)
	if (i == 0) then
		Say("Trà có thể tu tâm dưỡng tánh, một ngụm trà xanh có thể khiến con người quên đi thế tục.",0)
	else
		Say("Trà của chúng ta nổi tiếng khắp nơi.", 0)
	end
end