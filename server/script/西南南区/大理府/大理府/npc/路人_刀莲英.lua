-- 大理　路人　刀莲英
-- byÊºDan_Deng(2003-09-16)
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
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
	if allbrother_0801_CheckIsDialog(187) == 1 then
		allbrother_0801_FindNpcTaskDialog(187)
		return 0;
	end
	Talk(3,"","Trong nhà đang có khách, ta đi mua vài con cá Nhĩ Hải tươi sống về làm một món cá Đại lý.","Đúng rồi! Mua thêm một ít nguyên liệu như nấm hương, ngọc lan phiến, mộc nhĩ, tôm kim câu.","Chờ xem việc này như thế nào cũng có thể đi đến nhà ta ăn cơm, nếm tử món cá Sa Nồi do ta làm. Đây là món của người Đại Lý dành để đãi khách, ngươi đừng có e ngại.")
end;
