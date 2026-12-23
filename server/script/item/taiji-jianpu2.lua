-- Created by fangjieying 2003-5-17
-- 《太极剑谱·卷二》
-- 学会技能 人剑合一
-- 武当，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(368)
	if(party ~= "wudang") then							-- 不是武当
		Msg2Player("Bạn nghiên cứu Thái Cực Kiếm Phổ - Quyển 2 được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是武当但未到80级
		Msg2Player("Bạn nghiên cứu Thái Cực Kiếm Phổ - Quyển 2 được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Thái Cực Kiếm Phổ - Quyển 2, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(368,1)										-- 学会技能
		Msg2Player("Học được kỹ năng Nhân Kiếm Hợp Nhất. ")
		return 0
	end
end