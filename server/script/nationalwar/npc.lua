-- 内阁尚书：天子系统入口
-- By: wangbin(2009-5-24)

Include("\\script\\nationalwar\\head.lua")
Include( "\\script\\lib\\say.lua" )
Include("\\script\\item\\tianziyuxi.lua")
IncludeLib("ITEM")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")

function main()
	Say("Nội các thượng thư hầu chỉ",
		7,
		"Thiên Tử đăng cơ/nw_enthrone",
		"Thiên Tử ngự chỉ/nw_emperororder",
		"Quốc Vương chiếu thư/nw_kingorder",
		"lãnh thưỡng/nw_accept",
		"Lòng dân là cán cân chuẩn mực/nw_comment",
		"Thiết bút trực thư (sử ký)/nw_history",
		"Ta chỉ đến chơi/Cancel")
end

-- 天子登基
function nw_enthrone()
	if (NW_IsEmperor() == 1) then
		Say("Lễ đăng cơ đã diễn ra rồi, lẽ nào bệ hạ quên rồi?")
		return
	end
	local result = NW_GetTask(NW_TASKNO_WARRESULT)
	if (result == 0 and NW_GetEmperorName() == "") then
		Say("Vị anh hùng này có chí khí hơn người, nhưng hãy đợi thời cơ đã.")
	elseif (result == 1 or result == 2) then
		local master = ""
		local side = 0
		if (result == 1) then
			-- 宋赢
			_, master = GetCityOwner(CITYIDX_LINAN)
			side = 1
		else
			-- 金赢
			_, master = GetCityOwner(CITYIDX_BIANJING)
			side = 0
		end
		if (GetName() ~= master) then
			Say("Đương kim Thiên Tử không phải người bình thường đảm đương được")
		else
			NW_Enthrone(side)
			NW_SetTask(NW_TASKNO_WARRESULT, 100 + result)
		end
	else
		Say("Đương kim Thiên Tử anh minh, ngươi hãy chấp nhận sự thật đi.")
	end
end

-- 天子谕旨
function nw_emperororder()
	Say("Thiên Tử ngự chỉ",
		7,
		"Đặt quốc hiệu/nw_emperororder_setnationtitle",
		"Khắp chốn mừng vui/nw_emperororder_congratulate",
		"Đại xá thiên hạ/nw_emperororder_absolve",
		"Thiên Tử chiếu thư/nw_emperororder_message",
		"Quyên tiền/nw_emperororder_levy",
		"Cấm nói/nw_emperororder_forbidtalkdlg",
		"Ta chỉ đến chơi/Cancel")
end

-- 国王诏书
function nw_kingorder()
	Say("Người đứng đầu một nước, có quyền hạn cao nhất",
		3,
		"Phong đại thần/nw_kingorder_instate",
		"Điều chỉnh thuế suất/nw_kingorder_taxdlg",
		"Không làm gì./Cancel")
end

-- 领取
function nw_accept()
	Say("Tráng sỹ xuất trận, giết địch lập công",
		5,
		"Nhận lệnh bài quốc chiến/nw_accept_token",
		"Nhận phần thưởng Hoàng Đế/nw_accept_domainring",
		"Nhận phần thưởng Thiên Tử/nw_accept_empirering",
		"Nhận thiên tử ngọc tỷ/nw_accept_empireseal",
		"Ta chỉ ghé qua xem/Cancel")
end

-- 领取/国战令牌
function nw_accept_token()
	city = GetCityArea()
	if (city ~= CITYIDX_LINAN and city ~= CITYIDX_BIANJING) then
		Say("Nơi đây lẽ nào không thuộc khu vực tống kim?")
		return
	end
	tong, master = GetCityOwner(city)
	if (GetTong() ~= tong) then
		Say("Nhìn ngươi không giống như thần dân nước ta, lẽ nào ngươi là gian tế của địch?")
		return
	end
	if (master ~= GetName() and NW_GetDuty() == NWPOSITION_NONE) then
		Say("Người không liên quan không thể tham dự quốc gia đại sự!")
		return
	end
	local free = CalcFreeItemCellCount()
	if (free == 0) then
		Say("Hành trang không đủ chỗ trống, sắp xếp lại rồi đến nhận lại.")
		return
	end
	local count = 10
	if (free < count) then
		count = free
	end
	local token = TAB_TOKEN[city]
	for i = 1, count do
		local item = AddItem(token[1], token[2], token[3], 1, 0, 0)
		if (item ~= 0) then
			local timeout = GetLocalTime() + SECONDS_ONEDAY
			ITEM_SetExpiredTime2(item, timeout)
			SyncItem(item)
		end
	end
	Say(format("Đây là <color=red>%d<color> quốc chiến lệnh bài. Có thể nhận thêm nếu muốn.", count))
end

-- 领取/领取帝皇奖励
function nw_accept_domainring()
		
	local nWeek = tonumber(GetLocalDate("%w"));	 
	local nTime = tonumber(GetLocalDate("%H%M%S"));
	local nHour = tonumber(GetLocalDate("%H"));	
	
	local nWiner = mod(NW_GetTask(NW_TASKNO_WARRESULT), 100);
	local city   = GetCityArea()

	if (city ~= CITYIDX_LINAN and city ~= CITYIDX_BIANJING) then
		Say("Nơi đây lẽ nào không thuộc khu vực tống kim?")
		return
	end
	
	if nWiner ~= 1 and nWiner ~= 2 then
		Say("Vẫn chưa định đoạt được ai là thiên tử")
		return
	end

	if nWiner == 1 and city ~= CITYIDX_BIANJING then
		Say("Phần thưởng dành cho người có hùng tâm tráng chí dành lại giang sơn, xin hãy đến thành thị của mình để lĩnh thưởng!")
		return
	end
	
	if nWiner == 2 and city ~= CITYIDX_LINAN then
		Say("Phần thưởng dành cho người có hùng tâm tráng chí dành lại giang sơn, xin hãy đến thành thị của mình để lĩnh thưởng!")
		return
	end
	
	tong, master = GetCityOwner(city)
	if (NW_IsEmperor() == 1) then
		Say("Thiên Tử đáng nhận <color=red>phần thưởng Thiên Tử<color>.")
	elseif (GetTong() ~= tong) then
		Say("Nhìn bộ dạng lập lờ của người, hẳn là là gian tế của địch?")
	elseif (master ~= GetName()) then
		Say("Người không liên quan không thể tham dự quốc gia đại sự!")
	elseif (NW_GetTask(NW_TASKNO_GETDOMAINRING) ~= 0) then
		Say("Quốc chủ đã nhận thưởng rồi.")
	elseif (nWeek == 1 and nTime >= 120000 and nTime <= 223000) then
		Say("Chiến sự cấp báo, xin mời bệ hạ nghênh chiến.")
	else
		local free = FindFreeRoomByWH(2, 3)
		if (free ~= 1) then
			Say("Hành trang không đủ chỗ trống, sắp xếp lại rồi đến nhận lại.")
			return
		end
		
		local item = AddItem(0,10,7,1,0,0)
		if (item == 0) then
			WriteLog(format("[NW]Failed to give king-ring[AddItem(0,10,7,1,0,0)] to %s", GetName()))
			Say("Có điều gì đó không ổn, bảo vật tạm thời không thể giao cho ngươi được.")
		else
			
			if nWeek == 0 then	nWeek = 7;	end
			if nWeek == 1 and	nHour < 21	then	nWeek = 8;	end
			local nExpiredDate = FormatTime2Date((8 - nWeek) * 24 * 60 *60 + GetCurServerTime());
		
			ITEM_SetExpiredTime(item, nExpiredDate, 120000)
			SyncItem(item)
			
			NW_SetTask(NW_TASKNO_GETDOMAINRING, 1)
			WriteLog(format("[NW]Give king-ring[AddItem(0,10,7,1,0,0)] to %s", GetName()))
			Say("Phần thưởng là <color=red>Phiên Vũ<color>, xin mời quốc chủ nhận lấy.")
		end
		
		
	end
end

-- 领取/领取天子奖励
function nw_accept_empirering()
	local day = tonumber(date("%w"))		
	local nWeek = tonumber(GetLocalDate("%w"));	 
	local nTime = tonumber(GetLocalDate("%H%M%S"));
	local nHour = tonumber(GetLocalDate("%H"));		
	if (GetTask(5735) ~= nWeek) then
		SetTask(5735, nWeek)
		SetTask(NW_TASKNO_GETEMPIRERING, 0)
	end
	city = GetCityArea()
	if (city ~= CITYIDX_LINAN and city ~= CITYIDX_BIANJING) then
		Say("Nơi đây lẽ nào không thuộc khu vực tống kim?")
	elseif (NW_IsEmperor() ~= 1) then
		Say("<color=red>Phần thưởng của thiên tử<color> chỉ có thể Thiên Tử mới nhận được, ngươi là ai mà dám mạo danh Thiên Tử!")
	elseif (GetTask(NW_TASKNO_GETEMPIRERING) ~= 0) then
		Say("Bệ hạ đã nhận thưởng rồi.")
	--elseif (nWeek == 1 and nTime >= 120000 and nTime <= 223000) then
	--	Say("Chiến sự cấp báo, xin mời bệ hạ chuẩn bị nghênh chiến.")
	elseif day == 0 or day == 1 or day == 3 or day == 4 or day == 5 or day == 6 then 
		Say("Chỉ có thể nhận thưởng vào thứ 3 hằng tuần.")
	else
		local free = FindFreeRoomByWH(2, 4)
		if (free ~= 1) then
			Say("Hành trang không đủ chỗ trống, sắp xếp lại rồi đến nhận lại.")
			return
		end
		
		if nWeek == 0 then	nWeek = 7;	end
		if nWeek == 1 and	nHour < 21	then	nWeek = 8;	end
		local nExpiredDate = FormatTime2Date((8 - nWeek) * 24 * 60 *60 + GetCurServerTime());

		tbAwardTemplet:GiveAwardByList({tbProp = {0,10,6,1,0,0},nExpiredTime=10080,nCount=2}, "test", 1);
		SetTask(NW_TASKNO_GETEMPIRERING, 1) 
		--local itemBeijin = AddGoldItem(0,142)
		--if (itemBeijin == 0) then
		--	WriteLog(format("[NW]Failed to give emperor-ring[AddGoldItem(0,142)] to %s", GetName()))
		--	Say("Có điều gì đó không ổn, bảo vật tạm thời không thể giao cho ngươi được.")
		--	return
		--end
		--WriteLog(format("[NW]Give king-ring[AddGoldItem(0,142)] to %s", GetName()))
		--ITEM_SetExpiredTime(itemBeijin, nExpiredDate, 120000)
		--SyncItem(itemBeijin)
		
		local itemYaDian = AddStackItem(100,4,417,1,1,0,0,0)
		if (itemYaDian == 0) then
			WriteLog(format("[NW]Failed to give emperor-ring[AddStackItem(100,4,417,1,1,0,0,0)] to %s", GetName()))
			Say("Có điều gì đó không ổn, bảo vật tạm thời không thể giao cho ngươi được.")
			return
		end
		WriteLog(format("[NW]Give king-ring[AddStackItem(100,4,417,1,1,0,0,0)] to %s", GetName()))
		--ITEM_SetExpiredTime(itemYaDian, nExpiredDate, 120000)
		--SyncItem(itemYaDian)
		
		Say("Phần thưởng của bệ hạ là <color=red>100 tiền đồng và bôn tiêu<color>.")
	end
end

-- 领取/领取天子玉玺
function nw_accept_empireseal()
	
	local nWeek = tonumber(GetLocalDate("%w"));	 
	local nTime = tonumber(GetLocalDate("%H%M%S"));
	
	city = GetCityArea()
	if (city ~= CITYIDX_LINAN and city ~= CITYIDX_BIANJING) then
		Say("Nơi đây lẽ nào không thuộc khu vực tống kim?")
	elseif (NW_IsEmperor() ~= 1) then
		Say("Chỉ có Thiên Tử mới thể mang được Thiên Tử ngọc tỷ, ngươi thật to gan dám giả mạo Thiên Tử!")
	elseif (NW_GetTask(NW_TASKNO_GETEMPIRESEAL) ~= 0) then
		Say("Bệ hạ đã nhận <color=red>Thiên Tử ngọc tỷ<color> rồi.")
	elseif (nWeek == 1 and nTime >= 120000 and nTime <= 223000) then
		Say("Chiến sự cấp báo, xin mời bệ hạ chuẩn bị nghênh chiến.")
	else
		local free = CalcFreeItemCellCount()
		if (free == 0) then
			Say("Hành trang không đủ chỗ trống, sắp xếp lại rồi đến nhận lại.")
			return
		end
		local itemidx = AddItem(6, 1, 2059, 1, 0, 0)
		if (itemidx == 0) then
			WriteLog(format("[NW]Failed to give emperor-seal[Item(6,1,2059,1,0,0)] to %s", GetName()))
			Say("Có điều gì đó không ổn, bảo vật tạm thời không thể giao cho ngươi được.")
		else
			WriteLog(format("[NW]Give emperor-seal[Item(6,1,2059,1,0,0)] to %s", GetName()))
			tbItemTianZiYuXi:GiveCallBack(itemidx)
			NW_SetTask(NW_TASKNO_GETEMPIRESEAL, 1)
			Say("Đây là Thiên Tử ngọc tỷ, xin mời bệ hạ nhận lấy.")
		end
	end
end

-- 民心是杆秤
function nw_comment()
	Say("Tuy rằng quyền thế của Thiên Tử cao nhưng cũng không thể xem thường lòng dân được.",
		3,
		"Nhận xét đương kim Thiên Tử/nw_comment_commit",
		"Xem kết quả nhận xét/nw_comment_query",
		"Không có việc gì/Cancel")
end

-- 铁笔直书
function nw_history()
	Say("Hào kiệt tuy nhiều, nhưng trong lịch sử chỉ lưu danh, từ cổ chí kim có mấy người?",
		4,
		"Lịch sử thiên tử/nw_history_emperor",
		"Tống quốc sử ký/nw_history_song",
		"Kim quốc sử ký/nw_history_jin",
		"Ta chỉ đến tưởng niệm một lúc./Cancel")
end

-- 天子谕旨/设立国号
function nw_emperororder_setnationtitle()
	if (NW_IsEmperor() ~= 1) then
		Say("Quốc hiệu chỉ có đương kim Thiên Tử mới lập được.")
	else
--		local year, mon, day, hour, min, sec, wday = MakeDateTime(7)
--		if (wday == 0 or wday > 2) then

		if 	NW_GetTask(NW_TASKNO_NATIONALTITLE) ~= 0 then
			Say("Bẩm bệ hạ, quốc hiệu đã loan khắp bốn bể rồi, không thể sửa được nữa.")
		else
			nw_emperororder_inputtitle()
		end
	end
end

-- 天子谕旨/设立国号：弹出输入框
function nw_emperororder_inputtitle()
--	AskClientForString(
--		"nw_oninputnationtitle",
--		"",
--		1,
--		NW_MAXLEN_NATIONTITLE,
--		"请陛下输入国号：")

	Say(
		"Xin mời bệ hạ chọn quốc hiệu",
		5,
		format("%s/#nw_oninputnationtitle(\"%s\")", "KimLong", "KimLong"),
		format("%s/#nw_oninputnationtitle(\"%s\")", "ThanhLong", "ThanhLong"),
		format("%s/#nw_oninputnationtitle(\"%s\")", "BạchLong", "BạchLong"),
		format("%s/#nw_oninputnationtitle(\"%s\")", "HỏaLong", "HỏaLong"),
		format("%s/#nw_oninputnationtitle(\"%s\")", "HắcLong", "HắcLong")
		)
end

-- 天子谕旨/设立国号：回调函数
function nw_oninputnationtitle(title)
	if (NW_IsEmperor() ~= 1) then
		Say("Các hạ dám giả mạo đương kim Thiên Tử!")
		return
	end
	local len = strlen(title)
	if (len == 0) then
		nw_emperororder_inputtitle()
	elseif (len > NW_MAXLEN_NATIONTITLE) then
		Say("Bẩm bệ hạ! Quốc hiệu này quá dài rồi, bách tính không thể nhớ được đâu.",
			2,
			"Xin mời nhập lại/nw_emperororder_inputtitle",
			"Để ta suy nghĩ thêm/Cancel")
	elseif (NW_CheckText(title) ~= 1) then
		Say("Quốc hiệu này phải truyền miệng về sau, uy danh thiên hạ,tứ hải quy phục",
			2,
			"Xin mời nhập lại/nw_emperororder_inputtitle",
			"Để ta suy nghĩ thêm/Cancel")
	else
		local emperor = NW_GetEmperorName()
		AddGlobalCountNews(format("[Thay đổi chiêu thị] Thiên Tử <color=red>%s<color> thay đổi quốc hiệu thành \"<color=red>%s<color>\".", emperor, title), 5)
		NW_SetNationTitle(title)
		NW_SetTask(NW_TASKNO_NATIONALTITLE, 1)
		Say("Thần lĩnh chỉ.")
	end
end

--天子谕旨/普天同庆
function nw_emperororder_congratulate()
	if (NW_IsEmperor() ~= 1) then
		Say("Lễ nghi đón tiếp phải do Thiên Tử chủ trì!")
		return
	end
	local time = GetCurServerTime()
	if (time <= NW_GetTask(NW_TASKNO_CONGRATULATION) + SECONDS_ONEWEEK) then
		Say("Bệ hạ, lễ nghi quá nhiều sẽ rất hao tài tốn của mà không hợp lý.")
	else
		Say("Bây giờ là giờ tốt, bệ hạ muốn cử hành lễ nghi?",
			2,
			"Tuân lệnh!/nw_emperororder_congratulate_inputwords",
			"Không /Cancel")
	end
end

-- 天子谕旨/普天同庆：设定贺词
function nw_emperororder_congratulate_inputwords()
	AskClientForString(
		"nw_emperororder_congratulate_words",
		"",
		1,
		NW_MAXLEN_CONGRATULATIONWORDS,
		"Xin mời bệ hạ viết lời chúc mừng:")
end

-- 天子谕旨/普天同庆：设定贺词
function nw_emperororder_congratulate_words(words)
	if (NW_IsEmperor() ~= 1) then
		Say("Các hạ dám giả mạo đương kim Thiên Tử!")
		return
	end
	local len = strlen(words)
	if (len == 0) then
		Say("Tai thần không được tốt lắm, xin mời bệ hạ nói lại thêm một lần nữa.")
	elseif (len > NW_MAXLEN_CONGRATULATIONWORDS) then
		Say("Lời chúc dài quá sẽ làm bách tính rất khó nhớ.")
	elseif (NW_CheckText(words) ~= 1) then
		Say("Lời chúc có từ không hợp lý lắm, xin bệ hạ hãy suy xét lại.")
	else
		-- 持续30分钟
		NW_OpenCongratulation(words, 30)
		NW_SetTask(NW_TASKNO_CONGRATULATION, GetCurServerTime())
		AddGlobalCountNews(format("[Khắp chốn mừng vui] sẽ được phát tại kênh thế giới\"<color=red>%s<color>\" chúc mừng thiên tử đều sẽ được phong thưởng!", words), 10)
		Say("Thần lĩnh chỉ và sẽ đi thu xếp ngay lập tức.")
	end
end

-- 天子谕旨/大赦天下
function nw_emperororder_absolve()
	if (NW_IsEmperor() ~= 1) then
		if (NW_InEmperorTong() ~= 1 or NW_GetDuty() ~= NWPOSITION_MINISTER) then
			Say("Đại xá thiên hạ là quyền hạn của Thiên ử")
			return
		end
	end
	local time = GetCurServerTime()
	if (time <= NW_GetTask(NW_TASKNO_ABSOLVE) + SECONDS_ONEWEEK) then
		Say("Bệ hạ từ bi, khắp thế gian đều biết. Nhưng loại hình ngục này không thể lỏng lẻo được")
	else
		Say("Thần lĩnh chỉ, đã xá phạm nhân thiên hạ")
		NW_SetTask(NW_TASKNO_ABSOLVE, time)
		AddGlobalCountNews("[Đại xá thiên hạ] Tất cả phạm nhân nhất thảy miễn tội, đều có thể đối thoại với lao đầu để xin về nhà.", 3)
	end
end

-- 天子谕旨/募捐
function nw_emperororder_levy()
	if (NW_IsEmperor() ~= 1) then
		Say("Đây là quyền hạn thiên tử")
		return		
	end
	local time = GetCurServerTime()
	if (time <= NW_GetTask(NW_TASKNO_LEVY) + SECONDS_ONEWEEK) then
		Say("Bệ hạ đã quyên tiền một lần, quyên tiền thêm lần nữa sẽ gây ai oái cho dân")
	else
		NW_SetTask(NW_TASKNO_LEVY, time)
		NW_Levy(10000, 80)
		AddGlobalCountNews("[Thiên Tử quyên tiền] Thiên Tử có chỉ tất cả thần dân quyên tiền, không ai được phép kháng chỉ.", 3)
	end
end

-- 天子谕旨/天子诏书
function nw_emperororder_message()
	if (NW_IsEmperor() ~= 1) then
		if (NW_InEmperorTong() ~= 1 or NW_GetDuty() ~= NWPOSITION_MINISTER) then
			Say("Chiếu thư thiên hạ là quyền hạn của Thiên ử")
			return
		end
	end
	local currtime = GetCurServerTime()
	local tasktime = NW_GetTask(NW_TASKNO_MESSAGETIME)
	if (tasktime ~= 0 and currtime <= tasktime + SECONDS_ONEWEEK and
		NW_GetTask(NW_TASKNO_MESSAGECOUNT) >= NW_MAXCOUNT_MESSAGE) then
		Say("Bệ hạ phát quá nhiều chiếu thư, bách tính đều không muốn nghe.")
	else
		nw_emperororder_inputmessage()
	end
end

-- 天子谕旨/天子诏书：输入内容
function nw_emperororder_inputmessage()
	AskClientForString(
		"nw_emperororder_onmessage",
		"",
		NW_MINLEN_MESSAGE,
		NW_MAXLEN_MESSAGE,
		"Bệ hạ hạ chiếu thư:")
end

-- 天子谕旨/天子诏书：内容检查
function nw_emperororder_onmessage(msg)
	local len = strlen(msg)
	if (len < NW_MINLEN_MESSAGE or len > NW_MAXLEN_MESSAGE) then
		Say("Chiếu thư là phát ngôn của Thiên Tử, ngắn quá hay dài quá thì không thể biểu đạt thánh ý.",
			2,
			"Xin mời nhập lại/nw_emperororder_inputmessage",
			"Để ta suy nghĩ lại/Cancel")
	elseif (NW_CheckText(msg) ~= 1) then
		Say("Chiếu thư có một số từ không ổn, xin bệ hạ hãy suy xét lại.",
			2,
			"Xin mời nhập lại/nw_emperororder_inputmessage",
			"Để ta suy nghĩ lại/Cancel")
	else
		local currtime = GetCurServerTime()
		local tasktime = NW_GetTask(NW_TASKNO_MESSAGETIME)
		local count = 1
		if (tasktime == 0 or currtime > tasktime + SECONDS_ONEWEEK) then
			NW_SetTask(NW_TASKNO_MESSAGETIME, currtime)
			NW_SetTask(NW_TASKNO_MESSAGECOUNT, count)
		else
			count = NW_GetTask(NW_TASKNO_MESSAGECOUNT) + 1
			NW_SetTask(NW_TASKNO_MESSAGECOUNT, count)
		end
		AddGlobalCountNews(format("[Thiên Tử chiếu thư] <color=red>%s<color>", msg), 3)
		Say(format("Thần đã nhớ rồi, tuần này bệ hạ còn có thể gửi thêm <color=red>%d<color> lần", NW_MAXCOUNT_MESSAGE - count))
	end
end

-- 天子谕旨/禁言
function nw_emperororder_forbidtalkdlg()
	if (NW_IsEmperor() ~= 1) then
		Say("Các hạ dám giả mạo đương kim Thiên Tử!")
		return
	end
	local tasktime = NW_GetTask(NW_TASKNO_FORBIDCHATTIME)
	local currtime = GetCurServerTime()
	if (tasktime ~= 0 and currtime < tasktime + SECONDS_ONEDAY) then
		Say("Bệ hạ vẫn còn đang giận, xin mời đợi mọi việc nguôi đi đã.")
	else
		Say("Mặc dù bệ hạ có thể cấm nói một người, nhưng lòng người có thể luận đoán. Xin bệ hạ hãy thận trọng khi hành sự",
			2,
			"Ta đã quyết định rồi/nw_emperororder_forbidtalk",
			"Để ta suy nghĩ lại/Cancel")
	end
end

-- 天子谕旨/禁言：弹出输入框
function nw_emperororder_forbidtalk()
	AskClientForString(
		"nw_emperororder_forbidtalk_input",
		"",
		1,
		32,
		"Xin mời nhập tên cần cấm nói:")
end

-- 天子谕旨/禁言：输入玩家名字
function nw_emperororder_forbidtalk_input(name)
	NW_ForbidChat(name, 30)
	local currtime = GetCurServerTime()
	NW_SetTask(NW_TASKNO_FORBIDCHATTIME, currtime)
	AddGlobalCountNews(format("[Chiếu thư thiên hạ]\"<color=red>%s<color>\"Chọc giân Thiên Tử, cấm nói nửa giờ thị uy.", name), 3)
	Say(format("Thần lĩnh chỉ: Cấm nói <color=red>%s<color> trong vòng nửa giờ.", name))
end

-- 民心是杆秤/评议当今天子
function nw_comment_commit()
	Say("Công đạo tự có tại mỗi người, Thiên Tử tuy quyền cao uy nghiêm nhưng cũng không thể tự lừa dối bản thân.",
		3,
		"Tán dương Thiên Tử/nw_comment_celebratedlg",
		"Tố cáo Thiên Tử/nw_comment_criticizedlg",
		"Không có việc gì/Cancel")
end

-- 民心是杆秤/查询评议结果
function nw_comment_query()
	local emperor = NW_GetEmperorName()
	if (emperor == "") then
		Say("Hiện tại vẫn chưa có thiên tử, bách tính rất chờ mong một minh quân thống nhất thiên hạ")
		return
	end
	local goodness, badness = NW_GetRemark()
	local value = floor(goodness - badness)
	local title = ""
	if (value > 3000) then
		title = "Thánh Quân"
	elseif (value >= 1001) then
		title = "Minh quân"
	elseif (value >= 101) then
		title = "Hữu vị"
	elseif (value >= -100) then
		title = "Thanh tịnh"
	elseif (value >= -1000) then
		title = "Vô vị"
	elseif (value >= -3000) then
		title = "Dung quân"
	else
		title = "Hôn quân"
	end
	Say(format("Đương kim Thiên Tử là <color=yellow>%s<color>, thiện ác là <color=yellow>%d<color>, về phía <color=yellow>%s<color>.", emperor, value, title))
end

-- 民心是杆秤/评议当今天子/颂扬天子：给予界面
function nw_comment_celebratedlg()
	local emperor = NW_GetEmperorName()
	if (emperor == "") then
		Say("Hiện tại vẫn chưa có thiên tử, bách tính rất chờ mong một minh quân thống nhất thiên hạ")
		return
	end
	GiveItemUI(
		"Tán dương Thiên Tử",
		"Đương kim Thiên Tử anh minh, thưởng thiện lệnh để tán dương",
		"nw_comment_celebrate",
		"Cancel")
end

-- 民心是杆秤/评议当今天子/颂扬天子
function nw_comment_celebrate(count)
	local total_count = 0
	for i = 1, count do
		local item = GetGiveItemUnit(i);
		local genre, detail, particular = GetItemProp(item)
		if (genre ~= 6 or detail ~= 1 or particular ~= 197) then
			Say("Chỉ có thể dùng thưởng thiện lệnh để tán dương Thiên Tử")
			return
		else
			total_count = total_count + GetItemStackCount(item)
		end
	end
	for i = 1, count do
		local item = GetGiveItemUnit(i);
		RemoveItemByIndex(item)
	end
	NW_RemarkEmperor(total_count)
	nw_comment_query()
end

-- 民心是杆秤/评议当今天子/弹劾天子：给予界面
function nw_comment_criticizedlg()
	local emperor = NW_GetEmperorName()
	if (emperor == "") then
		Say("Hiện tại vẫn chưa có thiên tử, bách tính rất chờ mong một minh quân thống nhất thiên hạ")
		return
	end
	GiveItemUI(
		"Tố cáo Thiên Tử",
		"Đương kim thiên tử vô đức, phạt ác lệnh để tố cáo",
		"nw_comment_criticize",
		"Cancel")
end

-- 民心是杆秤/评议当今天子/弹劾天子
function nw_comment_criticize(count)
	local total_count = 0
	for i = 1, count do
		local item = GetGiveItemUnit(i);
		local genre, detail, particular = GetItemProp(item)
		if (genre ~= 6 or detail ~= 1 or particular ~= 198) then
			Say("Chỉ có thể dùng phạt ác lệnh tố cáo Thiên Tử")
			return
		else
			total_count = total_count + GetItemStackCount(item)
		end
	end
	for i = 1, count do
		local item = GetGiveItemUnit(i);
		RemoveItemByIndex(item)
	end
	NW_RemarkEmperor(-total_count)
	nw_comment_query()
end

tbHistoryScoreTitle = 
{
    [1] = {nValue = -3000, strTitle = "Hôn quân"},
    [2] = {nValue = -1001, strTitle = "Dung quân"},
    [3] = {nValue = -101, strTitle = "Vô vị"},
    [4] = {nValue = 100, strTitle = "Thanh tịnh"},
    [5] = {nValue = 1000, strTitle = "Hữu vị"},
    [6] = {nValue = 3000, strTitle = "Minh quân"},
    [7] = {nValue = 3000, strTitle = "Thánh Quân"},
}

tbHistoryCapital = 
{
    [0] = "Biện Kinh",
    [1] = "Lâm An",
}

function history_page_gen(tb_pageinfo, str_parameter)
    local strContent;
    local tbOption = {"Rời khỏi/Cancel",};
    local tbContent = {};
    local tbTianzi = {}
	
	for i = tb_pageinfo.from, tb_pageinfo.to do
	    local strGeneration;
	    tbTianzi.szEmperor, _, tbTianzi.szTitle, tbTianzi.szTong, tbTianzi.nBeginTime, tbTianzi.nSide, tbTianzi.nScore, tbTianzi.nEndTime = NW_EmperorHistory(tb_pageinfo.total - i + 1, str_parameter);
	    local strEmperor;
	    local strBeginTime;
	    local strEndTime;
	    local strTitle;
	    local strTong;
	    local strScore;
	    local strCapital;
	    
	    if (tbTianzi.nEndTime == 0) then
	        strGeneration = "Đương kim thánh thượng";
	    else
	        strGeneration = format("Thiên Tử đời thứ <color=red>%d<color>", tb_pageinfo.total - i + 1);
	    end
	    
	    if(tbTianzi.szEmperor == nil or tbTianzi.szEmperor == "") then
            strEmperor = "Vô hệ ";
	        strTitle = "Vô hệ ";
	        strBeginTime = "<color=yellow>Vô<color>";
	        strEndTime = "<color=yellow>Vô<color>";
	        strTong = "Vô hệ ";
	        strScore = "Vô hệ "
	        strCapital = "Vô hệ "
	    else
	        strEmperor = tbTianzi.szEmperor;
	        strTitle = tbTianzi.szTitle;
	        strBeginTime = format("<color=green>%d<color> năm <color=green>%02d<color> tháng <color=green>%02d<color> ngày", floor(tbTianzi.nBeginTime/10000), floor(mod(tbTianzi.nBeginTime,10000)/100), mod(tbTianzi.nBeginTime,100));
	        if (tbTianzi.nEndTime == 0) then
	            strEndTime = "<color=yellow>Vô<color>";
	        else
	            strEndTime = format("<color=green>%d<color> năm <color=green>%02d<color> tháng <color=green>%02d<color> ngày", floor(tbTianzi.nEndTime/10000), floor(mod(tbTianzi.nEndTime,10000)/100), mod(tbTianzi.nEndTime,100));
	        end
	        
	        strTong = tbTianzi.szTong;
	        for j = 1, getn(tbHistoryScoreTitle) do
                if ((strScore == nil or strScore == "") and tbTianzi.nScore <= tbHistoryScoreTitle[j].nValue) then
                    strScore = tbHistoryScoreTitle[j].strTitle;
                end
            end
            if (strScore == nil or strScore == "") then
                strScore = tbHistoryScoreTitle[getn(tbHistoryScoreTitle)].strTitle;
            end
            strCapital = tbHistoryCapital[tbTianzi.nSide];
	    end
	    tbContent[getn(tbContent) + 1] = 
        {
            format("%s: <color=yellow>%s<color>", strGeneration, strEmperor),
        }
        tbContent[getn(tbContent) + 1] = 
        {
			format("Quốc hiệu: <color=yellow>%s<color>", strTitle),
        }
        tbContent[getn(tbContent) + 1] = 
        {
            format("Đăng quang: %s", strBeginTime),
        }   
        tbContent[getn(tbContent) + 1] = 
        {
			format("Bang hội: <color=yellow>%s<color>", strTong),
        }      
        tbContent[getn(tbContent) + 1] = 
        {
            format("Thoái vị: %s", strEndTime),
        }
        tbContent[getn(tbContent) + 1] = 
        {
            format("Hoàng thành: <color=yellow>%s<color>", strCapital),
        }
        tbContent[getn(tbContent) + 1] = 
        {
            format("Người đời đánh giá: <color=yellow>%s<color>", strScore),
        }
        tbContent[getn(tbContent) + 1] = 
        {
            "--------------------------------------------",
        }
	end
   
    local var_width = {50}
    local var_align = 1
	
	strContent = maketable(tbContent, var_width, var_align);
	
    return strContent, tbOption;
end
-- 铁笔直书/天子史记
function nw_history_emperor()
	saypage(NW_EmperorHistoryCount(), 3, "history_page_gen", -1);
end

-- 铁笔直书/宋国史记
function nw_history_song()
	saypage(NW_EmperorHistoryCount(1), 3, "history_page_gen", 1);
end

-- 铁笔直书/金国史记
function nw_history_jin()
	saypage(NW_EmperorHistoryCount(0), 3, "history_page_gen", 0);
end

-- 国王诏书/分封大臣
function nw_kingorder_instate()
	Say("Xin hãy bổ và miễn nhiệm đại thần tại giao diện bang hội")
end

-- 国王诏书/调整税率对话
function nw_kingorder_taxdlg()
	city = GetCityArea()
	tong, master = GetCityOwner(city)
	if ((city ~= CITYIDX_LINAN and city ~= CITYIDX_BIANJING) or master ~= GetName()) then
		Say("Đặt định thuế suất kinh thành là đặc quyền của quốc chủ.")
		return
	end
	Say("Bệ hạ có muốn đặt thuế suất mới không?",
		2,
		"Tuân lệnh!/nw_kingorder_tax",
		"Không /Cancel")
end

-- 国王诏书/调整税率对话
function nw_kingorder_tax()
	city = GetCityArea()
	OpenCityManageUI(city)
end
