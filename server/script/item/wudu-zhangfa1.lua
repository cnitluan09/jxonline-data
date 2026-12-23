-- Created by fangjieying 2003-5-17
-- 《五毒掌法·卷一》
-- 学会技能阴风蚀骨
-- 五毒，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(353)
	if(party ~= "wudu") then							-- 不是五毒
		Msg2Player("Bạn nghiên cứu Ngũ Độc Chưởng Pháp - Quyển 1 được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是五毒但未到80级
		Msg2Player("Bạn nghiên cứu Ngũ Độc Chưởng Pháp - Quyển 1 được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Ngũ Độc Chưởng Pháp - Quyển 1, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(353,1)										-- 学会技能
		Msg2Player("Học được kỹ năng Âm Phong Thực Cốt. ")
		return 0
	end
end