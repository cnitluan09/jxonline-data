-- Created by fangjieying 2003-5-17
-- 《天王枪法·卷二》
-- 学会技能追星逐月
-- 天王，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(323)
	if(party ~= "tianwang") then							-- 不是天王
		Msg2Player("Bạn nghiên cứu Thiên Vương Thương Pháp - Quyển 2 được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是天王但未到80级
		Msg2Player("Bạn nghiên cứu Thiên Vương Thương Pháp - Quyển 2 được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Thiên Vương Thương Pháp - Quyển 2, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(323,1)										-- 学会技能
		Msg2Player("Học được kỹ năng Truy Tinh Trục Nguyệt. ")
		return 0
	end
end