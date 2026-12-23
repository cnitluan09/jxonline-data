--Created by fangjieying 2003-5-17
--《驭心术》
--学会醉仙错骨技能
--昆仑，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(394)   
	if(party ~= "kunlun") then							-- 不是昆仑
		Msg2Player("Bạn nghiên cứu Ngự Tâm Thuật được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是昆仑但未到80级
		Msg2Player("Bạn nghiên cứu Ngự Tâm Thuật được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Ngự Tâm Thuật, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(394,0)  
		Msg2Player("Học được kỹ năng Túy Tiên Tá Cốt. ")
		return 0
	end
end