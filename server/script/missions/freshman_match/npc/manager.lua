Include("\\script\\missions\\freshman_match\\head.lua")

--武林新秀赛官员
function main()
	Say("Sứ giả kiệt xuất: Từ 1 tháng 6 năm 2005 đến 10 tháng 6 năm 2005, mỗi ngày 20:00 đến 23:00 sẽ tổ chức <color=yellow>liên đấu Võ lâm kiệt xuất<color>. Cuộc thi này nhằm mục đích tạo cơ hội cho các Tân Thủ giang hồ (cấp 50 đến cấp 89) giao lưu với các đồng môn, nâng cao kỹ năng võ công của Tân Thủ, mau đến tham gia đi!", 1, "Đồng ý!/want_bid_option")
end

function str__findicon(string)
	len = strlen(string)
	for i = 1, len do 
		if (strbyte(string, i) == 93) then
			return 1
		end
	end
	return 0
end

function want_bid_option()
	local optiontab = {}
	if ( validateDate( CP_UPTO_TRYOUT, CP_END_TRYOUT ) ) then	--在新秀赛的时间时
		talkstr = "Sứ giả kiệt xuất: Muốn báo danh thi đấu kiệt xuất ư?"	--已经决出总领队
		optiontab = {
						"Báo danh tham gia liên đấu 'kiệt xuất'/regist_freshman",
						"Ta muốn vào khu vực thi đấu 'kiệt xuất'/transtoplace",
						"Hỗ trợ thi đấu Võ lâm kiệt xuất/help_freshmanmatch",
						"Ta sẽ quay lại sau!/OnCancel"
			}
	elseif(tonumber( date( "%y%m%d%H" ) ) >= CP_END_TRYOUT ) then
		talkstr = "Sứ giả kiệt xuất: Võ lâm kiệt xuất liên đấu đã kết thúc, ngươi có thể kiểm tra 5 hạng đầu của các môn phái."	--已经决出总领队
		optiontab = {
						"Kiểm tra kiệt xuất các môn phái/look_freshman",
						"Lãnh thưởng danh hiệu thi đấu kiệt xuất/catch_title",
						"Hỗ trợ thi đấu Võ lâm kiệt xuất/help_freshmanmatch",
						"Ta sẽ quay lại sau!/OnCancel"
			}
	else
		Say("Sứ giả kiệt xuất: Thi đấu kiệt xuất chưa bắt đầu, xin hãy đợi thêm!", 0);
		return
	end

	Say(talkstr, getn(optiontab), optiontab)
end




function catch_title()	--10大门派前五领取称号
	local factionnumber = GetLastFactionNumber()
	if( factionnumber < 0 or factionnumber > 9 ) then
		Say("Sứ giả kiệt xuất: Ngươi không phải là người của Thập đại môn phái sao?", 0);
		return
	end
	if( tonumber(date("%y%m%d%H")) < CP_END_TRYOUT ) then
		Say("Sứ giả kiệt xuất: Thi đấu kiệt xuất chưa kết thúc, chưa chọn ra được 5 môn phái đứng đầu, không thể ban danh hiệu.", 0)
		return
	end
	biwu_loadfile( FactionData[factionnumber + 1][1] );
		for i = 1, 5 do
		Name = biwu_getdata(FactionData[factionnumber+1][1], FactionData[factionnumber+1][2], "Top"..i);
		if ( GetName() == Name ) then
			nt_settask(CP_TASKID_TITLE, 9)
			Title_AddTitle(factionnumber + 20, 1, TITLETIME);
			Title_ActiveTitle(factionnumber + 20);
			WriteLog(date("%Y%m%d %H:%M:%S")..GetAccount()..",["..GetName().."]đạt được"..FactionTitle[factionnumber+1].."danh hiệu");
			Msg2Player("Bạn đạt được"..FactionTitle[factionnumber+1].."danh hiệu");
			return 1
		end
	end
	Say("Sứ giả kiệt xuất: Ban không đủ tư cách nhận danh hiệu Võ lâm kiệt xuất.",0);
	return
end


function look_freshman()
	if (tonumber(date("%y%m%d%H")) < CP_END_TRYOUT) then
		Say("Sứ giả kiệt xuất: Võ lâm kiệt xuất vẫn chưa kết thúc, chưa có danh sách các môn phái tham gia thi đấu chung kết.", 0)
		return
	end
local factab = {"Thiếu Lâm/#look_list_fac(1)", "Thiên Vương/#look_list_fac(2)", "Đường Môn/#look_list_fac(3)", "Ngũ Độc/#look_list_fac(4)", "Nga Mi/#look_list_fac(5)", "Thúy Yên/#look_list_fac(6)", "Cái Bang/#look_list_fac(7)", "Thiên Nhẫn/#look_list_fac(8)", "Võ Đang/#look_list_fac(9)", "Côn Lôn/#look_list_fac(10)" , "Không xem nữa!/OnCancel"}
	Say("Sứ giả kiệt xuất: Muốn xem danh sách kiệt xuất của môn phái à?", getn(factab), factab)
end

function look_list_fac(nfact)
	local ncount = 0
	biwu_loadfile( FactionData[nfact][1] );
	local topfac_mem = {}
	for i = 1, 5 do
		name = biwu_getdata(FactionData[nfact][1], FactionData[nfact][2], "Top"..i);
		 if (name ~= "" and name ~= nil) then
		 	ncount = ncount + 1
		 	topfac_mem[ncount] = name.."/OnCancel"
		 end
	end
	if (ncount > 0) then
		Say("Sứ giả kiệt xuất:"..FactionData[nfact][3].."Danh sách môn phái trúng tuyển:", getn(topfac_mem), topfac_mem);
	else
		Say("Sứ giả kiệt xuất:"..FactionData[nfact][3].."Danh sách trúng tuyển thi đấu dự tuyển môn phái vẫn chưa có.", 0)
	end
end


function regist_freshman()

	if (GetLevel() >= 90  ) then
		Say("Sứ giả kiệt xuất: Cấp 90 hoặc cao hơn không được phép tham gia thi đấu Võ lâm môn phái kiệt xuất. Bạn có thể vào xem thi đấu mà thôi!", 0)
		return
	end
	
	if ( GetLevel() < 50 ) then
		Say( "Sứ giả kiệt xuất: Đẳng cấp của bạn chưa đạt yêu cầu (cấp50) , không được phép báo danh thi đấu nhưng bạn có thể vào xem.", 0 )
		return
	end
	
	if (GetLastFactionNumber() == -1) then
		Say("Sứ giả kiệt xuất: Chỉ có người của Thập đại phái được tham gia Đại hội võ lâm, ngươi không có môn phái không thể tham gia. Sau khi gia nhập Thập đại phái mới được tham gia thi đấu!", 0)
		return
	end
	
	if ( nt_gettask( CP_TASKID_REGIST ) == CP_UPTO_TRYOUT ) then
		Msg2Player( "Bạn đã báo danh rồi, trực tiếp đến gặp Sứ giả kiệt xuất là có thể vào." )
		transtoplace()
	else
		local talkstr = "Sứ giả kiệt xuất: Ngươi mới lần đầu tham gia Võ lâm kiệt xuất? Có muốn tham gia không?"
		Say( talkstr, 2, "Ta muốn báo danh/sure_regist", "Để ta xem lại/OnCancel" )
		return
	end
end

function sure_regist()

		nt_settask( CP_TASKID_REGIST, CP_UPTO_TRYOUT )
		for i = 1096 , 1105 do
			nt_settask( i, 0 )
		end
		nt_settask( CP_TASKID_LOGOUT, 0 )
		
		transtoplace()

end



function look_the_time( THETIME )
	local the_year = floor(THETIME / 1000000)
	local the_month = mod(floor(THETIME / 10000), 100)
	local the_date = mod(floor(THETIME / 100), 100)
	local the_hour = mod(THETIME,100)
	return	the_month, the_date, the_hour
end

