--Created by fangjieying 2003-5-17
--《驭雷术》
--学会缠字诀技能
--昆仑，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(375)
	if(party ~= "kunlun") then							-- 不是昆仑
		Msg2Player("Bạn nghiên cứu Ngự Lôi Thuật được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是昆仑但未到80级
		Msg2Player("Bạn nghiên cứu Ngự Lôi Thuật được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Ngự Lôi Thuật, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(375,1)
		Msg2Player("Học được kỹ năng Lôi Động Cửu Thiên. ")
		return 0
	end
end