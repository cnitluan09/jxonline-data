-- Created by fangjieying 2003-5-17
-- 《天王刀法·卷三》
-- 学会技能追风诀
-- 天王，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(322)	
	if(party ~= "tianwang") then							-- 不是天王
		Msg2Player("Bạn nghiên cứu Thiên Vương Đao pháp - Quyển 3 được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是天王但未到80级
		Msg2Player("Bạn nghiên cứu Thiên Vương Đao pháp - Quyển 3 được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Thiên Vương Đao pháp - Quyển 3, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(322,1)										-- 学会技能 
		Msg2Player("Học được kỹ năng Phá Thiên Trảm. ")
		return 0
	end
end