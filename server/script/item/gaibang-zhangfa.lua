--Created by fangjieying 2003-5-17
--《丐帮掌法》
--学会飞龙在天技能
--丐帮，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(357)
	if(party ~= "gaibang") then							-- 不是丐帮
		Msg2Player("Bạn nghiên cứu quyển Cái Bang Côn Pháp được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是丐帮但未到80级
		Msg2Player("Bạn nghiên cứu quyển Cái Bang Côn Pháp được nửa ngày, lĩnh ngộ được rất ít, không hiệu quả. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ quyển Cái Bang Côn Pháp, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(357,1)
		Msg2Player("Học được kỹ năng Phi Long Tại Thiên ")
		return 0
	end
end