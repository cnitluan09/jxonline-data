--by 廖志山 [2006-09-12]
--2006中秋活动之做对话奖励,新手村小孩对话奖励
--Illustration: 灯笼 -- lightcage au06- -- midautumn2006

Include([[\script\event\mid_autumn06\head.lua]]);

--领奖入口
function main()
	if (au06_is_inperiod() == 0) then --
		Say("Hoạt động đã kết thúc.", 0);
		return 1;
	end;
	if (au06_IsPayed_player() == 0) then
		Say("Chỉ có người chơi nạp thẻ mới có thể tham gia hoạt động Trung thu", 0);
		return
	end;
	local str_Content = {
		"Tặng lồng đèn bươm bướm đặc biệt./#determine_get( 1 )",
		"Tặng lồng đèn ngôi sao đặc biệt./#determine_get( 2 )",
		"Tặng lồng đèn ống đặc biệt./#determine_get( 3 )",
		"Tặng lồng đèn tròn đặc biệt./#determine_get( 4 )",
		"Tặng lồng đèn cá chép đặc biệt./#determine_get( 5 )",
		"Tặng lồng đèn kéo quân đặc biệt./#determine_get( 6 )",
		"Hiện tại ta đang rất bận!/oncancel"
	};
	Say("<color=yellow>Lồng đèn<color> này đẹp quá! Có thể tặng cho muội làm quà cho các em nhỏ  không? Muội sẽ tặng lại đại hiệp bánh Trung Thu do chính tay muội làm.", getn(str_Content), str_Content);
end;

--确定领奖
function determine_get(nIndex)
	if (nIndex < 1 or nIndex > 6) then
		return
	end;
	tab_Index = {1, 2, 3, 4, 5, 6};
	Say("Đại hiệp muốn tặng lồng đèn này cho các em nhỏ sao?", 2, "Uhm! Hy vọng muội không chê!/#getaward("..tab_Index[nIndex]..")", "Chưa được! Lồng đèn này ta còn đang dùng/oncancel");
end;

--最终得奖
function getaward(nIndex)
	if (nIndex < 1 or nIndex > 6) then
		return
	end;
	local szCageName = tab_Lightcage[nIndex][3];
	
	--如果没有物品
	if (CalcEquiproomItemCount(6, 1, tab_Lightcage[nIndex][1], -1) < 1) then
		Say("Sao hứa là tặng muội lồng đèn mà vẫn chưa thấy vậy!?", 1, "Ah! Ta để quên ở rương chứa đồ./oncancel");
		return
	end;
	
	--如果经验达到上限
	if (GetTask(AU06_TK_EXP) >= EXP_AWARD_LIMIT) then
		Say("Đa tạ! Nhưng muội đã có đủ lồng đèn rồi.", 1, "Hì hì! Đi chơi hội nhớ cẩn thận nhé!/oncancel");
		return
	end;
	
	--扣除东西
	if (ConsumeEquiproomItem(1, 6, 1, tab_Lightcage[nIndex][1], -1) ~= 1) then
		return
	end;
	--给予物品
	AddItem(6, 1, tab_Lightcage[nIndex][7], 1, 0, 0, 0);
	--公告
	Say("Cảm ơn! Đây là bánh trung thu do muội làm, xin hãy nhận lấy.", 0);
	Msg2Player("Bạn nhận được <color=yellow>"..tab_Lightcage[nIndex][8].."<color>.");
end;
