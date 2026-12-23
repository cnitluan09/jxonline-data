Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\dailogsys\\g_dialog.lua")

function main()
	local szTitle = "<#><npc> Cần mua thuốc không?"
	local tbOpt = {}
	tinsert(tbOpt, {"Giao dịch", yes})
	tinsert(tbOpt, {"Không giao dịch"})
	CreateNewSayEx(szTitle, tbOpt)
end;


function yes()
	Sale(12)
end;

