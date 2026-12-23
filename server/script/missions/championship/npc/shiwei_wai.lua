--武林大会侍卫
Include("\\script\\missions\\championship\\head.lua")
Include("\\script\\missions\\championship\\tryout\\head.lua")
function main()
	Say("Quan viên đấu trường: Trận đấu lần này sẽ chọn trong anh hùng thiên hạ, các võ lâm hào kiệt chọn ra 90 Võ lâm cao thủ làm đại biểu tham gia Đại hội Võ lâm toàn khu vực! Mời bạn đến tham gia đại hội võ lâm sôi nổi, hào hứng!", 1, "Đồng ý!/want_enrol_option")
end

function want_enrol_option()
	cp_syntaskround()
	if (validateDate(CP_UPTO_TRYOUT, CP_END_TRYOUT)) then
		local optiontab = {
				"Tham gia trận dự tuyển môn phái/want_enrol",
				"Tra xem thành tích dự tuyển hiện tại của ta /look_sort",
				"Hỗ trợ thi đấu dự tuyển Môn phái/help_tryout",
				"Ta sẽ quay lại sau!/OnCancel"
				}
		Say("Muốn vào Đại hội Võ lâm?", getn(optiontab), optiontab)
	elseif(tonumber(date("%y%m%d%H")) > CP_END_TRYOUT) then
		Say("Thi đấu dự tuyển đại hội võ lâm đã kết thúc, bạn có thể đến Lâm An gặp Viên quan đại hội Võ Lâm xem danh sách trúng tuyển.", 0)		
	else
		nHour = mod(CP_UPTO_TRYOUT, 100)
		nDay = floor(mod(CP_UPTO_TRYOUT, 10000) / 100)
		nMonth = floor(mod(CP_UPTO_TRYOUT, 1000000) / 10000)
		Say("Thi đấu dự tuyển Đại hội Võ lâm sẽ tổ chức vào"..date("%Y").."năm"..nMonth.."nguyệt "..nDay.."nhật "..nHour.."chính thức bắt đầu xin tiếp tục chú ý theo dõi!",0)
	end
end

function want_enrol()
	--if 本账号的其他角色已报名 then
	--	Say("本帐号在本服已有角色参加门派预选赛，则其他角色在本服不能参赛。请在放弃参赛角色资格后，再用本角色报名参赛！", 0)
	--	return 
	--end
	if (nt_gettask(CP_TASKID_REGIST) == 9) then	--已经取消了报名资格
		Say("Bạn đã bỏ tư cách tham gia thi đấu dự tuyển môn phái, không thể tiếp tục báo danh tham gi thi đấu.", 0)
		return
	end
	if (nt_gettask(CP_TASKID_TITLE) == 9) then		--已经取得决赛圈资格
		Say("Bạn đã nhận được tư cách tuyển thủ, đừng đến đây giành ngôi nữa!", 0)
		return
	end
	local nHour = mod(CP_UPTO_TRYOUT, 100)
	local opentime = TRYOUT_TIMER_2 / 60 / 60 / FRAME2TIME
	if (GetMissionV(MS_STATE) == 0) then
		local talkstr = "Thi đấu dự tuyển môn phái mỗi ngày từ "..nHour..":00 giờ "..opentime..", bây giờ là "..date("%H:%M")..", hãy quay lại sau!"
		Say(talkstr, 0)
		return
	elseif (GetMissionV(MS_STATE) == 2) then
		local talkstr = "Vòng thi đấu này đang tiến hành thi đấu, xin đợi trận sau hãy vào!"
		Say(talkstr, 0)
		return
	end
		
	Say("Thi đấu dự tuyển Môn phái mỗi ngày vào lúc"..nHour..":00 giờ "..opentime.." giờ, thời gian báo danh là 5 phút, thời gian thi đấu là 10 phút, mỗi người chỉ có thể tham gia"..CP_MAXROUND.."vòng thi đấu. Sau khi báo danh vào khu vực chuẩn bị, bạn có thể chọn rời khỏi hoặc chờ đến lúc thi đấu. Căn cứ vào thành tích thi đấu chọn ra 5 người đại diện Môn phái tham gia thi đấu vòng chung kết khu vực", 2, "Ta muốn tham gia dự tuyển!/sure_enrol_1", "Để ta xem lại/OnCancel")
end

function sure_enrol_1()
	Say("Theo hiệu lệnh của Minh chủ, trong võ lâm thi đấu kiệt xuất nghiêm cấm sử dụng <color=red>dược phẩm PK<color>, bạn phải xem trên người có thứ thuốc ấy trước khi tham gia, nếu không sẽ bị đình chỉ thi đấu. Ta sẽ xóa đi trạng thái dị thường PK của ngươi. <color=red>Lúc vào trường đấu, ngươi phải xem độ hao mòn của trang bị. Sau khi vào trường đấu, nghiêm cấm di chuyển vật phẩm. Ngươi hãy kiểm tra lại vật phẩm trong thanh công cụ đã đầy hay chưa?",2, "Ta đã sẵn sàng!/sure_enrol_2", "Ta sẽ quay lại sau!/OnCancel")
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
		Say("Bảng công cụ của bạn không có để dược phẩm, hay là bạn hãy bỏ dược phẩm vào bảng công cụ! <color=red> Sau khi vào trường đấu cấm di chuyển vật phẩm, xin xác nhận vật phẩm bảng công cụ đã đầy hay chưa?<color>", 0)
		return 
	end
	
	if (nt_gettask(CP_TASKID_REGIST) ~= CP_UPTO_TRYOUT) then
		local talkstr = "Ngươi lần đầu tham gia dự tuyển cần phải nộp 10 vạn lượng báo danh."
		Say(talkstr, 2, "Đây là 10 vạn lượng./pay_enrol_money", "Để ta xem lại/OnCancel")
		return
	end
	
	join_tryout()
	Msg2Player("Sau khi vào khu vực thi đấu, không thể di chuyển vật phẩm trong hành trang nhưng vẫn có thể sử dụng vật phẩm trong hành trang và thanh công cụ.");
end

function pay_enrol_money()
	if (GetCash() >= CP_CASH) then
		Pay(CP_CASH)
		
		nt_settask(CP_TASKID_REGIST, CP_UPTO_TRYOUT)
		for i = 1084 , 1092 do
			nt_settask(i, 0)
		end

		join_tryout()
		return
	end
	Say("Bạn không có đủ phí báo danh, đủ 10 vạn hãy quay lại!", 0)
end

function look_sort()
	if (nt_gettask(CP_TASKID_ROUND) == 0) then
		Say("Hiện Bạn vẫn chưa thi đấu trận nào!", 0)
	else
		Say("Thi đấu dự tuyển Đại hội Võ lâm môn phái cho phép mỗi người tham gia nhiều nhất"..CP_MAXROUND.."lần. Hiện tại bạn đã tham gia <color=yellow>"..nt_gettask(CP_TASKID_ROUND).."<color> vòng thi đấu, tổng điểm thưởng là:"..nt_gettask(CP_TASKID_POINT)..", thắng"..nt_gettask(CP_TASKID_WIN).."trận, thua"..nt_gettask(CP_TASKID_LOSE).."trận, hòa"..nt_gettask(CP_TASKID_TIE).."trận.", 0)
	end
end

