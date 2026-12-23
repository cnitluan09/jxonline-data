--Created by fangjieying 2003-5-17
--《少林棍法·卷二》
--学会横扫千军技能
--少林，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(319)
	if(party ~= "shaolin") then							-- 不是少林
		Msg2Player("Bạn nghiên cứu Thiếu Lâm Côn Pháp - Quyển 2 được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是少林但未到80级
		Msg2Player("Bạn nghiên cứu Thiếu Lâm Côn Pháp - Quyển 2 được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Thiếu Lâm Côn Pháp - Quyển 2, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(319,1)										-- 学会技能
		Msg2Player("Học được kỹ năng Hoành Tảo Thiên Quân. ")
		return 0
	end
end