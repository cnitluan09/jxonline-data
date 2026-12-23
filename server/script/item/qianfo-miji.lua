-- Created by fangjieying 2003-5-17
-- 《千佛秘籍》
-- 学会技能千佛千叶
-- 峨嵋，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(380)
	if(party ~= "emei") then							-- 不是峨嵋
		Msg2Player("Bạn nghiên cứu Nga Mi Phật Quang Chưởng Mật Tịch được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是峨嵋但未到80级
		Msg2Player("Bạn nghiên cứu Nga Mi Phật Quang Chưởng Mật Tịch được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Nga Mi Phật Quang Chưởng Mật Tịch, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(380,1)										-- 学会技能
		Msg2Player("Học được kỹ năng Phong Sương Toái ảnh. ")
		return 0
	end
end