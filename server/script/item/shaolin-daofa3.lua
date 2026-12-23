--Created by fangjieying 2003-5-17 
--《少林刀法·卷三》
--学会无相斩技能
--少林，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(321)
	if(party ~= "shaolin") then							-- 不是少林
		Msg2Player("Bạn nghiên cứu Thiếu Lâm Đao pháp - Quyển 3 được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是少林但未到80级
		Msg2Player("Bạn nghiên cứu Thiếu Lâm Đao pháp - Quyển 3 được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Thiếu Lâm Đao pháp - Quyển 3, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(321,1)										-- 学会技能
		Msg2Player("Học được kỹ năng Vô Tướng Trảm. ")
		return 0
	end
end