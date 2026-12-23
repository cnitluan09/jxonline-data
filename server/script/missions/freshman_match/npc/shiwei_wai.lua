--武林大会侍卫

Include("\\script\\missions\\freshman_match\\tryout\\head.lua")
function main()
	Say( "Thị vệ hội trường: Từ 1 tháng 6 năm 2005 đến 10 tháng 6 năm 2005, mỗi ngày 20:00 đến 23:00 sẽ tổ chức <color=yellow>liên đấu Võ lâm kiệt xuất<color>. Cuộc thi này nhằm mục đích tạo cơ hội cho các Tân Thủ giang hồ (cấp 50 đến cấp 89) giao lưu học hỏi kinh nghiệm với các đồng môn, nâng cao kỹ năng của Tân Thủ, mau đến tham gia đi!", 1, "Đồng ý!/want_enrol_option")
end

function want_enrol_option()
	if (validateDate(CP_UPTO_TRYOUT, CP_END_TRYOUT)) then
		local optiontab = {
				"Tham gia thi đấu môn phái kiệt xuất Võ lâm/want_enrol",
				"Kiểm tra thành tích thi đấu kiệt xuất!/look_sort",
				"Hỗ trợ thi đấu Võ lâm kiệt xuất/help_freshmanmatch",
				"Ta sẽ quay lại sau!/OnCancel"
				}
		Say("Muốn tham gia thi đấu Võ lâm kiệt xuất môn phái ư?", getn(optiontab), optiontab)
	elseif(tonumber(date("%y%m%d%H")) >= CP_END_TRYOUT) then
		Say("Thi đấu Võ lâm kiệt xuất môn phái đã kết thúc, 5 người đứng đầu của các môn phái có thể đến Lâm An gặp Sứ giả kiệt xuất (203, 202) nhận danh hiệu.", 0)
	else
		nHour = mod(CP_UPTO_TRYOUT, 100)
		nDay = floor(mod(CP_UPTO_TRYOUT, 10000) / 100)
		nMonth = floor(mod(CP_UPTO_TRYOUT, 1000000) / 10000)
		Say( "Võ lâm môn phái kiệt xuất sẽ bắt đầu từ "..date( "%Y" ).."năm"..nMonth.."nguyệt "..nDay.."nhật "..nHour.."chính thức bắt đầu xin tiếp tục chú ý theo dõi!", 0 )
	end
end

function want_enrol()
	if ( nt_gettask( CP_TASKID_REGIST ) ~= CP_UPTO_TRYOUT ) then
	
		if (GetLevel() >= 90  ) then
			Say("Đẳng cấp từ 90 trở lên không được tham gia thi đấu.", 0)
			return
		end
		
		if ( GetLevel() < 50 ) then
			Say( "Đẳng cấp của bạn chưa đạt yêu cầu (cấp 50) không được báo danh tham gia!", 0 )
			return
		end
		
	end
	local nHour = mod( CP_UPTO_TRYOUT, 100 )
	local opentime = TRYOUT_TIMER_2 / 60 / 60 / FRAME2TIME
	if (GetMissionV( MS_STATE ) == 0) then
		local talkstr = "Thi đấu kiện xuất mỗi ngày từ "..nHour..":00 giờ "..opentime..", bây giờ là "..date( "%H:%M" )..", hãy quay lại sau!"
		Say(talkstr, 0)
		return
	elseif (GetMissionV(MS_STATE) == 2) then
		local talkstr = "Vòng thi đấu kiệt xuất đang được tiến hành, xin chờ hiệp sau!"
		Say(talkstr, 0)
		return
	end
		
	Say("Thi đấu kiện xuất mỗi ngày từ "..nHour..":00 giờ "..opentime..", thời gian báo danh là 5 phút, thời gian thi đấu là 15 phút, mọi người đều có thể tham gia."..CP_MAXROUND.."vòng thi đấu. Sau khi báo danh vào khu vực chuẩn bị thi đấu, bạn có thể rời khỏi hoặc chờ đến lúc thi đấu.", 2, "Ta muốn tham gia thi đấu kiệt xuất!/sure_enrol_1", "Để ta xem lại/OnCancel")
end

function sure_enrol_1()
	Say("Theo hiệu lệnh của Võ lâm Minh chủ, trong thi đấu Võ lâm kiệt xuất nghiêm cấm sử dụng thuốc PK, bạn phải xem trên người có thứ thuốc ấy trước khi tham gia, nếu không sẽ bị đình chỉ thi đấu. Ta sẽ xóa đi trạng thái dị thường PK của ngươi. <color=red>Lúc vào trường đấu, ngươi phải xem độ hao mòn của trang bị. Sau khi vào trường đấu, nghiêm cấm di chuyển vật phẩm. Ngươi hãy kiểm tra lại vật phẩm trong hành trang đã đầy chưa?",2, "Ta đã sẵn sàng!/sure_enrol_2", "Ta sẽ quay lại sau!/OnCancel")
end

function sure_enrol_2()
	Say("Quan viên hội trường:<color=red>Vào khu vực chuẩn bị và khu vực thi đấu, người chơi không thể di chuyển vật phẩm trong hành trang nhưng vẫn có thể sử dụng vật phẩm trong thanh công cụ và hành trang. Ngươi hãy kiểm tra lại vật phẩm trong thanh công cụ đã đầy hay chưa?",2,"Xác nhận/sure_enrol", "Ta chưa sẵn sàng!/OnCancel")
end

function sure_enrol()
	local forbiditem_con = 0
	local forbiditem_key = 0
	local keyitem = {}
	local keyitem_g = {}
	local keyitem_d = {}
	local keyitem_p = {}
	for i = 1, 3 do
		keyitem[i] = ITEM_GetImmediaItemIndex (i)
		if (keyitem[i] ~= 0) then
			keyitem_g[i], keyitem_d[i], keyitem_p[i] = GetItemProp(keyitem[i])
		else
			keyitem_g[i] = 0
			keyitem_d[i] = 0
			keyitem_p[i] = 0
		end
	end
	for i = 1, getn(CP_FORBID_ITEM) do
		forbiditem_con = CalcEquiproomItemCount( CP_FORBID_ITEM[i][2][1], CP_FORBID_ITEM[i][2][2], CP_FORBID_ITEM[i][2][3], CP_FORBID_ITEM[i][2][4] )
		if (forbiditem_con > 0) then
			break
		end
		for j = 1, 3 do 
			if (keyitem_g[j] == CP_FORBID_ITEM[i][2][1] and keyitem_d[j] == CP_FORBID_ITEM[i][2][2] and keyitem_p[j] == CP_FORBID_ITEM[i][2][3]) then
				forbiditem_key = 1
				break
			end
		end
	end
	if(forbiditem_con > 0 or forbiditem_key > 0) then
		Say("Ngươi thật to gan! Dám không tuân lệnh của Võ Lâm Minh Chủ, tự ý đem dược phẩm cấm vào, mau rời khỏi đây!", 0)
		return
	end
	
	if (keyitem[1] == 0 and keyitem[2] == 0 and keyitem[3] == 0) then
		Say("Bảng công cụ của bạn hiện giờ không có để dược phẩm vào, bạn hãy chọn dược phẩm đặt vào đúng vị trí mình dùng đi!<color=red> Sau khi đã vào trường đấu cấm di chuyển vật phẩm, xin hãy xác nhận vật phẩm trong bảng công cụ đã được sắp xếp xong!", 0)
		return 
	end
	
	if (nt_gettask(CP_TASKID_REGIST) ~= CP_UPTO_TRYOUT) then
		local talkstr = "Ngươi mới lần đầu tham gia Võ lâm kiệt xuất? Có muốn tham gia không?"
		Say(talkstr, 2, "Ta muốn tham gia!/pay_enrol_money", "Để ta xem lại/OnCancel")
		return
	end
	
	join_tryout()
	Msg2Player("Sau khi vào khu vực thi đấu, không thể di chuyển vật phẩm trong hành trang nhưng vẫn có thể sử dụng vật phẩm trong hành trang và thanh công cụ.");
end

function pay_enrol_money()

		nt_settask(CP_TASKID_REGIST, CP_UPTO_TRYOUT)
		for i = 1084 , 1092 do
			nt_settask(i, 0)
		end
		nt_settask( CP_TASKID_LOGOUT, 0)
		join_tryout()
end

function look_sort()
	if (nt_gettask(CP_TASKID_REGIST) ~= CP_UPTO_TRYOUT) then
		for i = 1096 , 1105 do
			nt_settask(i, 0)
		end
		nt_settask( CP_TASKID_LOGOUT, 0)
	end
	
	if (nt_gettask(CP_TASKID_ROUND) == 0) then
		Say("Hiện Bạn vẫn chưa thi đấu trận nào!", 0)
	else
		Say("Thi đấu Võ lâm kiệt xuất cho phép mỗi người tham gia nhiều nhất"..CP_MAXROUND.."lần. Hiện tại bạn đã tham gia <color=yellow>"..nt_gettask(CP_TASKID_ROUND).."<color> lần thi đấu, điểm thưởng là:"..nt_gettask(CP_TASKID_POINT)..", thắng"..nt_gettask(CP_TASKID_WIN).."trận, thua"..nt_gettask(CP_TASKID_LOSE).."trận, hòa"..nt_gettask(CP_TASKID_TIE).."trận.", 0)
	end
end

