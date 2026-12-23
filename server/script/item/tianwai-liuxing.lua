-- Created by fangjieying 2003-5-17
-- 《流星·刀法》
-- 学会技能天外流星
-- 天忍，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(362)
	if(party ~= "tianren") then							-- 不是天忍
		Msg2Player("Bạn nghiên cứu Lưu Tinh - Đao pháp  được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是天忍但未到80级
		Msg2Player("Bạn nghiên cứu Lưu Tinh - Đao pháp  được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Lưu Tinh - Đao pháp, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(362,1)										-- 学会技能
		Msg2Player("Học được kỹ năng Thiên Ngoại Lưu Tinh. ")
		return 0
	end
end