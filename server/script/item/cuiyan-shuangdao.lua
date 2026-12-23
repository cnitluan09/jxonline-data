-- Created by fangjieying 2003-5-17
-- 《翠烟双刀》
-- 学会技能冰心仙子
-- 翠烟，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(337)	
	if(party ~= "cuiyan") then							-- 不是翠烟
		Msg2Player("Bạn cầm quyển Thúy Yên Đao pháp  nghiên cứu đã nửa ngày, kết quả chẳng lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是翠烟但未到80级
		Msg2Player("Bạn cầm quyển Thúy Yên Đao pháp  nghiên cứu đã nửa ngày, kết quả lĩnh ngộ chút ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn nghiên cứu kỹ quyển Thúy Yên Đao pháp, không rút ra được gì. ")
		return 1
	else
		AddMagic(337,1)										-- 学会技能
		Msg2Player("Học được kỹ năng Băng Tâm Tiên Tử ")
		return 0
	end
end