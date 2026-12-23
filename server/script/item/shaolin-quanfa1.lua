--Created by fangjieying 2003-5-17
--《少林拳法·卷一》
--学会达摩渡江技能
--少林，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(318)
	if(party ~= "shaolin") then							-- 不是少林
		Msg2Player("Bạn nghiên cứu Thiếu Lâm Quyền Pháp - Quyển 1 được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是少林但未到80级
		Msg2Player("Bạn nghiên cứu Thiếu Lâm Quyền Pháp - Quyển 1 được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Thiếu Lâm Quyền Pháp - Quyển 1, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(318,1)										-- 学会技能
		Msg2Player("Học được kỹ năng Đạt Ma Độ Giang. ")
		return 0
	end
end