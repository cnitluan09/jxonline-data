Include("\\script\\lib\\gb_taskfuncs.lua")
Include("\\script\\event\\great_night\\lantern\\create_lanterns.lua")
Include("\\script\\event\\great_night\\huangzhizhang\\event.lua")
DescLink_LiGuan = "<#><link=image[0,13]:\\spr\\npcres\\passerby\\passerby181\\passerby181_pst.spr>Lễ quan:<link>"

Great_Night_DiaStr = {
	"Đêm Huy Hoàng",
	format("%s Huy chi chương bắt đầu lúc 12h00 mỗi ngày. Võ Lâm Minh Chủ sẽ tận tâm gieo trồng những hạt huy hoàng. Sau 5 phút, các vị võ lâm nhân sỹ có thể bắt đầu hái những quả huy hoàng chín này, ăn vào công lực sẽ tăng tiến.<enter>",DescLink_LiGuan),
	
	format("%s Hoàng chi chương bắt đầu mỗi tối <color=yellow>từ 19h55 giờ đến 21h45 giờ<color>. Trong khoảng thời gian này, các vị đại hiệp có thể tham gia các hoạt động để được nhân đôi phần thưởng. <enter> Trước mắt gồm các hoạt động:  <enter>%s<enter>%s<enter>%s<enter>. Các vị đại hiệp vào lúc <color=yellow>19h45<color> có thể đến gặp Lễ Quan để hỏi xem hoạt động nào được nhân đôi phần thưởng trong ngày.",DescLink_LiGuan,"Chiến trường Tống Kim","Thách thức thời gian","Chuỗi nhiệm vụ Dã Tẩu"),
	
	"Tìm hiểu hoạt động 'Huy hoàng'/gn_huizhizhang",
	"Tìm hiểu hoạt động 'Hoàng chi chương'/gn_huangzhizhang",
	"Chỉ là đi dạo chơi thôi!/OnCancel",
	"Trở lại/onGreat_Night",
	"Hiểu rồi/OnCancel",
}

function onGreat_Night()
	Describe(format("%s Trước mắt là thời gian mưa thuận gió hòa, để đáp tạ công sức đóng góp các vị đại hiệp, Võ lâm minh chủ Độc Cô Kiếm đã tổ chức hoạt động <color=yellow>'Đêm huy hoàng'<color>. Thời gian bắt đầu hoạt động mỗi ngày là 12h00. <enter><color=yellow>12h00 trưa nay sẽ diễn ra hoạt động 'Huy chi chương', những nơi sẽ xuất hiện quả hoàng kim là:  %s<color><enter><color=yellow>19h45 hôm nay sẽ diễn ra hoạt động 'Hoàng chi chương', hoạt động nhân đôi phần thưởng là: %s<color><enter>",
				DescLink_LiGuan,
				"Mạc Bắc Thảo Nguyên",
				huang_event_name()),
	 3, 
	Great_Night_DiaStr[4], 
	Great_Night_DiaStr[5],
	Great_Night_DiaStr[6]
 	)
end

function gn_huizhizhang()
	Describe(Great_Night_DiaStr[2],2,
	 Great_Night_DiaStr[7],
	 Great_Night_DiaStr[8])
end

function gn_huangzhizhang()
	Describe(Great_Night_DiaStr[3], 2, Great_Night_DiaStr[7], Great_Night_DiaStr[8])
end


tbLANTERN_ENTER_POS = {
		[2] = { 	--huashan
			{ 2287 ,4092 },
			{ 2595, 3501 },
			{ 2546, 3618 },
			{ 2360, 3758 },
			{ 2332, 3912 },
			{ 2355, 4045 },
			{ 2428, 4054 },
			{ 2525, 4052 },
			{ 2290, 4087 },
			{ 2546, 4035 },
		 },
		[21] = { 	--qingchengshan
			{ 2621, 4501 },
			{ 2577, 3292 },
			{ 2387, 3706 },
			{ 2561, 3313 },
			{ 2365, 4016 },
			{ 2735, 3965 },
			{ 2542, 3915 },
			{ 2270, 3842 },
			{ 2830, 3700 },
			{ 2049, 4107 },
		 },
		[167] = { 	--diancangshan
			{ 1606, 3214 },
			{ 1373, 2532 },
			{ 1689, 2620 },
			{ 1430, 2692 },
			{ 1617, 2738 },
			{ 1216, 2805 },
			{ 1586, 2850 },
			{ 1430, 2950 },
			{ 1671, 3034 },
			{ 1517, 3215 },
		 },
		[193] = { 	--wuyishan
			{ 1937, 2851},
			{ 1071, 2843 },
			{ 1130, 3074 },
			{ 1113, 2641 },
			{ 1447, 3243 },
			{ 1808, 2705 },
			{ 1513, 2497 },
			{ 1213, 2565 },
			{ 1431, 2776 },
			{ 1310, 2435 },
		 },
}

function gn_lanternjoin()
	local area = gb_GetTask(GN_LANTERN_NAME_TSK, GN_LANTERN_TSK_MAP)
	if (area == 0 or area == nil) then
		Describe(DescLink_LiGuan.."Hoạt động đoán chữ 'Hoa Đăng' vẫn chưa bắt đầu! Xin trở lại sau nhé!", 1, "Ta biết rồi!/OnCancel")
		return
	end
	for i = 1, getn(tbLANTERNS_NPC) do
		if (area == tbLANTERNS_NPC[i][1]) then
			Describe(DescLink_LiGuan.."tối nay hoạt động 'Hoa Đăng' sẽ tổ chức tại <color=yellow>"..tbLANTERNS_NPC[i][7].."<color>, hay là bây giờ đến đó trước nhé!", 2, "Đến khu vực đoán chữ hoa đăng/lantern_enter_lantern", "Để ta suy nghĩ lại đã!/OnCancel")
		end
	end
end

function lantern_enter_lantern()
	local nNowTime = tonumber(GetLocalDate("%H%M"));
	if (nNowTime < 1930 or nNowTime > 2001) then
		Describe(DescLink_LiGuan.."Hoạt động đoán chữ 'Hoa Đăng' vẫn chưa bắt đầu! Xin trở lại sau nhé!", 1, "Ta biết rồi!/OnCancel")
		return
	end
	
	local area = gb_GetTask(GN_LANTERN_NAME_TSK, GN_LANTERN_TSK_MAP)
	if (area == 0 or area == nil) then
		Describe(DescLink_LiGuan.."Hoạt động đoán chữ 'Hoa Đăng' vẫn chưa bắt đầu! Xin trở lại sau nhé!", 1, "Ta biết rồi!/OnCancel")
		return
	end
	local tb_enter_pos = tbLANTERN_ENTER_POS[area]
	if ( tb_enter_pos ~= nil ) then
		local randnum = random( getn( tb_enter_pos ) )
		NewWorld(area, tb_enter_pos[randnum][1], tb_enter_pos[randnum][2])
		SetFightState(1)
	end
end

function OnCancel()
end