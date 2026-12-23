-- Created by fangjieying 2003-5-17
-- 《摄魂·诅咒》
-- 学会技能摄魂乱心
-- 天忍，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(391)
	if(party ~= "tianren") then							-- 不是天忍
		Msg2Player("Bạn nghiên cứu Nhiếp Hồn - Tổ Chú được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是天忍但未到80级
		Msg2Player("Bạn nghiên cứu Nhiếp Hồn - Tổ Chú được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Nhiếp Hồn - Tổ Chú, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(391,0)	
		Msg2Player("Học được kỹ năng Nhiếp Hồn Loạn Tâm. ")
		return 0
	end
end