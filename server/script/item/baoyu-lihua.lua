--Create by yfeng 2004-3-15
--Modified by fangjieying 2003-5-17
--《袖箭术·暴雨梨花》
--学会暴雨梨花技能
--唐门，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(302)
	if(party ~= "tangmen") then							-- 不是唐门
		Msg2Player("Bạn cầm quyển Tụ Tiễn Thuật, Bạo Vũ Lê Hoa nghiên cứu đã nửa ngày, kết quả chẳng lĩnh ngộ được gì. ")
		return 1
	elseif(GetLevel() < 80) then							-- 是唐门但未到80级
		Msg2Player("Bạn cầm quyển Tụ Tiễn Thuật, Bạo Vũ Lê Hoa nghiên cứu đã nửa ngày, kết quả lĩnh ngộ chút ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ quyển Tụ Tiễn Thuật, Bạo Vũ Lê Hoa, nhung không rút ra được gì. ")
		return 1
	else
		AddMagic(302,1)										-- 学会技能
		Msg2Player("Học được kỹ năng 'Bạo Vũ Lê Hoa'. ")
		return 0
	end
end