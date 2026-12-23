-- Created by fangjieying 2003-5-17
-- 《云龙击·矛法》
-- 学会技能 云龙击
-- 天忍，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(361)
	if(party ~= "tianren") then							-- 不是天忍
		Msg2Player("Bạn nghiên cứu Vân Long Kích - Mâu Pháp được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是天忍但未到80级
		Msg2Player("Bạn nghiên cứu Vân Long Kích - Mâu Pháp được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Vân Long Kích - Mâu Pháp, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(361,1)										-- 学会技能
		Msg2Player("Học được kỹ năng Vân Long Kích. ")
		return 0
	end
end