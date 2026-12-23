-- 明月镇入口 武林盟传人处
-- lixin 2005-9-7

--武林盟传人	
WULINMENG_NPC = "<#><link=image[0,1]:\\spr\\npcres\\passerby\\passerby092\\passerby092_st.spr>Võ lâm truyền nhân<link>"


tab_city = {
{1,520,1601,3269, "<#> Phượng Tường phủ "},
{11,521,1601,3269, "<#> Thành Đô phủ "},
{37,522,1601,3269, "<#> Biện Kinh phủ "},
{78,523,1601,3269, "<#> Tương Dương phủ "},
{80,524,1601,3269, "<#> Dương Châu phủ "},
{162,525,1601,3269, "<#> Đại Lý phủ "},
{176,526,1601,3269, "<#> Lâm An phủ "},
}

startdate = 05091618
enddate = 05091824

function mid_autumn_main()
	local nDay = tonumber(GetLocalDate("%y%m%d"))
	local mid_sdate = floor(startdate / 100)
	local mid_edate = floor(enddate / 100)
	if ( nDay >= mid_sdate and nDay <= mid_edate ) then
		Describe(WULINMENG_NPC.."<#> Đường gia bảo ở Ba Thục gần đây đã có những biểu hiện trở mặt với Võ lâm! Độc Cô minh chủ muốn tổ chức một hội thi làm bánh ở Minh Nguyệt trấn nhằm tìm hiểu thực hư của Đường môn! Xem ra lần này lành ít dữ nhiều. Có nhiều cao thủ sẽ xuất hiện. Các ngươi đến đó tham gia nhớ phải hết sức thận trọng!", 4, "<#> Ta biết rồi!, đưa ta đến Minh Nguyệt trấn nhé./autumn_enter", "<#> Ta muốn đến chỗ đại hội hoa đăng /lantern_enter", "<#> Liên quan về hoạt động hỗ trợ trung thu /autumn_help","<#> Để ta suy nghĩ lại!/cancel");
	else
		Describe(WULINMENG_NPC.."<#> Đường gia bảo ở Ba Thục gần đây đã có những biểu hiện trở mặt với Võ lâm! Độc Cô minh chủ muốn tổ chức một hội thi làm bánh ở Minh Nguyệt trấn nhằm tìm hiểu thực hư của Đường môn! Xem ra lần này lành ít dữ nhiều. Có nhiều cao thủ sẽ xuất hiện. Các ngươi đến đó tham gia nhớ phải hết sức thận trọng!", 2, "<#> Ta biết rồi!, đưa ta đến Minh Nguyệt trấn nhé./autumn_enter", "<#> Để ta suy nghĩ lại!/cancel");
	end
end;


function autumn_enter()
	local nDate = tonumber(date("%y%m%d%H"));
	local nCount = getn(tab_city);
	local cityid = 0;

	for i=1,nCount do
		if( SubWorldIdx2ID( SubWorld ) == tab_city[i][1] ) then
			cityid = i
			break
		end;
	end;
	if ( GetPlayerCount() >=700 or cityid <= 0 ) then
		Describe(WULINMENG_NPC.."<#> Từ đấy đến Minh Nguyệt trấn rất nguy hiểm! Hay là ngươi d0i từ thành thị khác vào đó nhé!", 1, "<#> Vậy cũng được! Cảm ơn!/cancel");
		return
	end
	NewWorld(tab_city[cityid][2],tab_city[cityid][3],tab_city[cityid][4]);
	SetFightState(0);
	if(nDate >= startdate and nDate <= enddate) then
		Say("<#> Các khu vực tổ chức hội Hoa Đăng là: Hoa Sơn, Thanh Thành sơn, Vũ Di sơn, Điểm Thương sơn và Minh Nguyệt trấn.Từ ngày đến ngày, mỗi ngày từ 18:00-24:00, bạn có thể đến đó ngắm hoa đăng, thưởng nguyệt, tham gia các hoạt động và nhận thưởng.",0)
	end
end

function autumn_help()
	Describe(WULINMENG_NPC.."<#> Hoạt động trung thu lần này bao gồm cả <color=red>thi làm bánh tại Minh Nguyệt trấn<color>. Từ <color=red>Ngày 16 tháng 9 đến ngày 18 tháng 9, mỗi ngày từ 18:00-24:00<color>, cả 4 khu vực đều mở hội <color=red>hoa đăng<color>. Ngươi muốn đến khu vực nào?", 3, "<#> Liên quan về Hoạt động 'Hoa Đăng' Trung thu /huadeng_help","<#> Liên quan đến hoạt động làm bánh trung thu /yuebing_help","<#> Ta đã biết rồi /cancel");
end;

function huadeng_help()
	Describe(WULINMENG_NPC.."<#> Từ <color=red>ngày 16 tháng 9 đến 18 tháng 9, mỗi ngày 18:00-24:00 <color>, <color=yellow>Thanh Thành sơn<color>, <color=yellow>Vũ Di sơn<color>, <color=yellow>Điểm Thương sơn<color>, <color=yellow>Hoa Sơn<color> sẽ đồng loạt mở hội hoa đăng. Chỉ cần bạn <color=red>liên tục đáp dđúng 3 câu đố<color> sẽ nhận được phần thưởng. Mỗi ngày chỉ có <color=red>100 phần thưởng<color>!",1,"<#> Ta đã biết rồi /cancel")
end

function yuebing_help()
	Describe(WULINMENG_NPC.."<#> Trong thời gian từ 16/9 đến 30/9 mọi người có thể nhờ Võ Lâm Truyền Nhân đưa vào Minh Nguyệt trấn, sau đó tìm các <color=red>Thợ bánh<color> để tìm hiểu quy tắc làm bánh. Đồng thời mỗi ngày từ <color=red>9:00-24:00<color> tại 7 thành thị sẽ có Hành Cước thương nhân trao đổi các nguyên liệu làm bánh!",1,"<#> Trang kế /yuebing_help2")
end

function yuebing_help2()
	Describe(WULINMENG_NPC.."<#> Làm bánh trung thu gồm 3 bước: <color=red>'nhào bột' <color>, <color=red>'làm nhân bánh'<color>, <color=red>'nướng bánh'<color>, mỗi khâu có một thời gian nhất định, hoàn thành mỗi khâu bạn sẽ được thông báo đến bước kế tiếp, nếu vượt quá thời gian, sẽ bị thất bại. Nếu bạn làm thành công <color=red>Bánh trung thu Thập cẩm<color>, <color=red>Bánh trung thu Hạnh nhân<color>, <color=red>Bánh trung thu đậu trứng<color>, <color=red>Bánh trung thu nhân đậu<color> có thể mang đến Minh Nguyệt trấn tìm <color=red>Minh Nguyệt Lão nhân<color> đổi thưởng!",1,"<#> Kết thúc đối thoại!/cancel")
end

function lantern_enter()
	Describe(WULINMENG_NPC.."<#> Đại hội trung thu hoa đăng được tổ chức ở 4 khu vực: Thanh Thành sơn, Vũ Di sơn, Điểm Thương sơn, Hoa Sơn. Ngươi thích đến khu nào?",5, "<#> Thanh Thành sơn/#lantern_enter_lantern(21)", "<#> Vũ Di sơn/#lantern_enter_lantern(193)", "<#> Điểm Thương sơn/#lantern_enter_lantern(167)", "<#> Hoa Sơn/#lantern_enter_lantern(2)", "<#> Kết thúc đối thoại!/cancel")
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

function lantern_enter_lantern(area)
	local tb_enter_pos = tbLANTERN_ENTER_POS[area]
	if ( tb_enter_pos ~= nil ) then
		local randnum = random( getn( tb_enter_pos ) )
		NewWorld(area, tb_enter_pos[randnum][1], tb_enter_pos[randnum][2])
		SetFightState(1)
	end
end



function cancel()
end
	