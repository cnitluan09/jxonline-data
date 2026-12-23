IncludeLib("TONG")

Include("\\script\\tong\\tong_header.lua")
Include("\\script\\tong\\log.lua")
Include("\\script\\tong\\map\\map_management.lua")
Include("\\script\\global\\tonggetmasterpower.lua")
Include("\\script\\task\\system\\task_string.lua")
Include("\\script\\event\\fenghuo_hero\\hero_event.lua")

--帮会周目标领奖
function tong_award(nTongID)
	if (TONGM_CheckRight(nTongID, GetName(), RIGHTID_WEEKGOAL) ~= 1) then
		CreateTaskSay({"<dec><npc>Ngươi không có quyền hạn quản lý mục tiêu tuần, không thể lãnh thưởng!", "Ta biết rồi/tong_cancel"});
		return
	end
	if (TONG_GetLWeekGoalEvent(nTongID) == 0) then
		CreateTaskSay({"<dec><npc>Tuần trước không có mục tiêu tuần, không thể nhận thưởng!", "Ta biết rồi/tong_cancel"});
		return
	end
	if (TONG_GetTaskValue(nTongID, TONGTSK_WEEKGOAL_COMPLETE) ~= 1) then
		CreateTaskSay({"<dec><npc>Quí bang chưa hoàn thành mục tiêu tuần trước, không thể nhận thưởng!", "Ta biết rồi/tong_cancel"});
		return
	end
	local nWeek = TONG_GetWeek(nTongID);
	--必须加临时变量判断，否则会刷！因为帮会任务变量在服务端不是即时设上的！
	--由于领奖只能在自身帮会地图，因此基本不存在多个服务器同时领奖来刷的情况
	if (nWeek == TONG_GetTaskTemp(nTongID, TONG_TMPWEEKGOALPRICE) or 
		nWeek == TONG_GetTaskValue(nTongID, TONGTSK_WEEKGOAL_PRICE_WEEK)) then
		CreateTaskSay({"<dec><npc>Đã nhận phần thưởng rồi, còn muốn nhận nữa sao!", "Ta biết rồi/tong_cancel"});
		return
	end
	local nWeekGoalPriceTong = TONG_GetLWeekGoalPriceTong(nTongID)
	TONG_ApplyAddWarBuildFund(nTongID, nWeekGoalPriceTong);
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_WFADD, nWeekGoalPriceTong);
	--把领奖标志设为本周
	TONG_SetTaskTemp(nTongID, TONG_TMPWEEKGOALPRICE, nWeek);
	TONG_ApplySetTaskValue(nTongID, TONGTSK_WEEKGOAL_PRICE_WEEK, nWeek);
	TONG_ApplyAddEventRecord(nTongID, "Đã nhận thưởng mục tiêu tuần."..nWeekGoalPriceTong.." vạn ngân sách chiến bị");	-- 帮会事件记录
	Msg2Player(format("Nhận được phần thưởng mục tiêu tuần: Ngân sách chiến bị <color=gold>%d<color> vạn", nWeekGoalPriceTong))
end

--个人周目标领奖
function WeekGoalPrice(nTongID)
	if (TONG_GetLWeekGoalEvent(nTongID) == 0) then
		CreateTaskSay({"<dec><npc>Tuần trước quí bang không có mục tiêu tuần, không thể nhận thưởng!", "Ta biết rồi/tong_cancel"});
		return
	end
	if (TONG_GetTaskValue(nTongID, TONGTSK_WEEKGOAL_COMPLETE) ~= 1) then
		CreateTaskSay({"<dec><npc>Chưa hoàn thành mục tiêu tuần, không thể nhận thưởng!", "Ta biết rồi/tong_cancel"});
		return
	end
	local nTongWeek = TONG_GetWeek(nTongID)
	local nLWeekValue = TONGM_GetLWeekGoalOffer(nTongID, GetName())
	local nPlayerGoal = TONG_GetLWeekGoalPlayer(nTongID)
	--使用的是由服务端决定的成员变量
	local nState = GetTongMTask(TONGMTSK_WEEK_GOAL_PRICE)
	if (nState == nTongWeek) then --已领过奖，周数为本周
		CreateTaskSay({"<dec><npc>Đã nhận phần thưởng mục tiêu tuần trước rồi, cần tiếp tục cống hiến cho bang hội, tuần sau hãy đến nhé.", "Ta biết rồi/tong_cancel"});
		return
	end
	if (nLWeekValue == 0 or nPlayerGoal == 0) then
		CreateTaskSay({"<dec><npc>Tuần trước chưa làm việc gì cả, làm gì có chuyện không công được thưởng chứ?", "Ta biết rồi/tong_cancel"});
		return
	end
	if (nLWeekValue < nPlayerGoal) then
		CreateTaskSay({"<dec><npc>Chưa hoàn thành mục tiêu tuần trước, không thể nhận thưởng, cần tiếp tục cố gắng cho bang hội, sớm muộn gì cũng được đền đáp thôi.", "Ta biết rồi/tong_cancel"});
		return
	end	
	local nPrice = TONG_GetLWeekGoalPricePlayer(nTongID)
	AddContribution(nPrice)
	Msg2Player("<#>Đã hoàn thành mục tiêu tuần bang hội, nhận được phần thưởng điểm cống hiến:"..nPrice.."điểm")
	Msg2Player("<#>Đã hoàn thành mục tiêu tuần bang hội, nhận được phần thưởng điểm kinh nghiệm: "..(nPrice*10000).."điểm")
	AddOwnExp(nPrice*10000)
	SetTongMTask(TONGMTSK_WEEK_GOAL_PRICE, nTongWeek)
end

function main()
	local nSubWorldId = SubWorldIdx2ID(SubWorld);
	if (GetProductRegion() == "cn_ib") then
		-- 帮会地图模板中的祭酒则直接进入地图管理
		if (aDynMapCopyName[nSubWorldId] ~= nil) then
			tongmap_management();
			return
		end
	end;
	local _Name, nTongID = GetTongName();
	-- 玩家没有帮会则不出现功能列表
	if (nTongID == 0) then
		CreateTaskSay({"<dec><npc>Muốn tìm hiểu thông tin về hệ thống bang hội mới!", "Trợ giúp bang hội/#tong_help()", "Hủy bỏ /tong_cancel"});
		return
	end
	local param = "("..nTongID..")";
	local nSubWorldId = SubWorldIdx2ID(SubWorld);
	if (nSubWorldId > DYNMAP_ID_BASE and nSubWorldId ~= TONG_GetTongMap(nTongID)) then
		Say("Đây không phải là lãnh địa của quý bang, muốn đến tham quan sao?", 2, "Trợ giúp bang hội/#tong_help()", "Nhân tiện ghé qua thôi/tong_cancel");
		return
	end
	local figure = TONGM_GetFigure(nTongID, GetName());
	local aryDescribe = 
	{
				"<dec><npc>Ngươi tìm ta có việc gì?",
				"Phần thưởng mục tiêu tuần cá nhân/#WeekGoalPrice"..param,
				"Nhận phần thưởng điểm cống hiến mỗi ngày/#GetDayPrice"..param,
--				"建设等级提升奖励/LUP_HelpInfo",
				-- 越南帮会不出
--				"仿制安邦套装/enter_anbang",
				"Tự tiến cử chức bang chủ/#tong_mastercompetition"..param,
--				"帮会帮助信息/#tong_help()",
	};
	--如果是长老和帮主
	if (figure == TONG_MASTER or figure == TONG_ELDER) then
		tinsert(aryDescribe, "Thiết lập độ khó mục tiêu tuần/#tong_levelchoose"..param);
		tinsert(aryDescribe, "Phần thưởng mục tiêu tuần bang hội/#tong_award"..param);
	end
	tinsert(aryDescribe, "Trợ giúp bang hội/#tong_help()");
	tinsert(aryDescribe, "Hủy bỏ /tong_cancel");
	CreateTaskSay(aryDescribe);
end

function tong_help()
	OpenHelp(80)
end

function GetDayPrice(nTongID)
	local figure = TONGM_GetFigure(nTongID, GetName())
	if (figure == TONG_RETIRE) then
		Say("Đang ở trạng thái thoái ẩn, không thể nhận thưởng", 0);	
		return
	end	
	if (TONGM_GetJoinDay(nTongID, GetName() ) == TONG_GetDay(nTongID)) then
		Say("<#>Phải vào bang trên một ngày mới được nhận!", 0)
		return
	end

	if (TONG_GetBuildLevel(nTongID) <= 0) then
		Say("<#>Bang hội đạt cấp 1 mới được nhận điểm cống hiến", 0)
		return
	end
	--祭坛奖励不累加到周累积贡献度
	if (TONG_GetPauseState(nTongID) ~= 0) then
		Say("<#>Bang hội đang ở trạng thái tạm ngừng hoạt động, không thể nhận  ", 0)
		return
	end
	local nTongDay = TONG_GetDay(nTongID)
	if (GetTongMTask(TONGMTSK_DAILY_PRICE) == nTongDay) then
		Say("<#>Đã nhận phần thưởng hôm nay", 0)
		return
	end
	local nPrice = DAILY_PRICE
	if (nPrice > 0)then
		AddContribution(nPrice)
		Msg2Player("Nhận được <color=gold>"..nPrice.."<color> điểm cống hiến")
	end
	SetTongMTask(TONGMTSK_DAILY_PRICE, nTongDay)
end

function unchain_pause_state(nTongID)
	local nConsume = TONG_GetMaintainFund(nTongID)	
	local nCurFund = TONG_GetWarBuildFund(nTongID)
	if (nCurFund < nConsume*7) then
		Say("<#>Ngân sách chiến bị thấp hơn mức ngân sách chiến bị bảo trì cho phép, không thể khởi động tác phường!", 0)
	else	
		TONG_ApplySetPauseState(nTongID, 0)
		Msg2Tong(nTongID, "Tác Phường bang hội khôi phục hoạt động!")
	end
end

function tong_levelchoose(nTongID)
	if nTongID == 0 then return end;
	local nLevel = TONG_GetCurWeekGoalLevel(nTongID)
	Say("<#>Mức độ khó mục tiêu tuần của bang hội là cấp <color=yellow>"..nLevel.."<color>,\n\n Thiết lập độ khó mục tiêu tuần hiện tại sẽ có tác dụng vào tuần sau, muốn thiết lập lại độ khó của mục tiêu tuần không?", 3, "Độ khó cấp 1/#select_level(1)", "Độ khó cấp 2/#select_level(2)", "Không cần đâu/tong_cancel")
end

function select_level(nLevel)
	local _Name, nTongID = GetTongName()
	if nTongID == 0 then return end;
	if (TONGM_CheckRight(nTongID, GetName(), RIGHTID_WEEKGOAL) ~= 1) then
		Say("<#>Ngươi không có quyền hạn quản lý mục tiêu tuần, hãy mời bang chủ đến đây!", 0)
		return
	end
	TONG_ApplySetCurWeekGoalLevel(nTongID, nLevel)
	Say("<#>Độ khó mục tiêu tuần hiện tại là: <color=yellow>"..nLevel.."cấp", 0)
end

-- 用户点击帮主自荐
function tong_mastercompetition() 
	local _Name, nTongID = GetTongName();
	local nMemberID = GetTongMemberID();
	local dwCurrDateTime = GetCurServerTime();
	
	if (TONG_GetTaskValue(nTongID, TONGTSK_OPEN_DATE) == 0) then
		local nMasterID = TONG_GetFirstMember(nTongID, 0);
		local nMasterLastOnlineDate = 0;
		if (nMasterID ~= 0) then --如果帮主存在
			nMasterLastOnlineDate = TONGM_GetLastOnlineDate(nTongID, nMasterID);
		end
		
		if (TONGM_GetOnline(nTongID, nMasterID) == 1 or
			(floor(dwCurrDateTime/(24*3600)) - nMasterLastOnlineDate) <= MASTER_ASIDE_TIME) then --帮主离开少于30天,而且现在不在线
				Say("Bang chủ chưa rời khỏi 30 ngày, chưa thể tổ chức tự tiến cử vào chức vị bang chủ", 1, "Xác nhận/tong_cancel");
			return
		end
	end
	
	local param = "("..nTongID..")";
	
	-- 执行到此处表明帮主离开30天了
	if (CheckTongMasterPower() ~= 1) then --不符合当帮主的资格
		Say("Điểm thống soái và danh vọng không đủ để đảm nhiệm chức vị bang chủ", 1, "Xác nhận/tong_cancel")
		return
	end

	--执行到这里表明开启帮主的条件达到，根据是否开启竞选来开启或参与
	if (TONG_GetTaskValue(nTongID, TONGTSK_OPEN_DATE) == 0) then --若没有开启
		Say("Bang chủ đã rời khỏi 30 ngày, ngươi có thể tự tiến cử vào chức vị bang chủ, 2 tuần sau có thể tham gia cuộc bình chọn bang chủ.",
			2, "Bắt đầu/#_tong_startup_compete"..param, "Hủy bỏ /tong_cancel");
	elseif (TONGM_GetTaskValue(nTongID, nMemberID, TONGMTSK_MASTERCANDIDATE) == 0) then --还没有进行2240任务,不是帮主候选人
		Say("Muốn tranh đua chức bang chủ cần phải đóng góp nhiều cho bang hội trong vòng 2 tuần tới: tham gia các hoạt động và đạt được 2240 điểm cống hiến cá nhân (điểm cống hiến dự trữ thưởng từ bang hội, điểm cống hiến từ Tế Đàn, điểm cống hiến cá nhân từ mục tiêu tuần sẽ không được tính)", 2, "Tham gia/_foretask", "Hủy bỏ /tong_cancel");
	else  --已经是候选人了，即参加了2240任务
		local nIniContribution = TONGM_GetTaskValue(nTongID, nMemberID, TONGMTSK_INICONTRIBUTIVENESS);--获得刚参与2240任务时的贡献度
		local nEarnContributiveness =  GetCumulateOffer() - nIniContribution;--相减得到增加的手工贡献度
		if(nEarnContributiveness < FORETASKVALUE ) then --贡献点还不够2240
			Say("Đã có "..tostring(nEarnContributiveness).." điểm cống hiến"..", còn thiếu "..tostring(FORETASKVALUE - nEarnContributiveness).." điểm cống hiến.", 0);
			return
		end
		local nLastContributiveness = TONGM_GetTaskValue(nTongID, nMemberID, TONGMTSK_CONTRIBUTIVENESS);
		if (nLastContributiveness == 0) then
			Say("Xin chúc mừng! Ngươi đã tìm được tối thiếu là 2240 điểm cống hiến nên có thể tham gia tranh đua cương vị bang chủ, hãy nhập vào con số để thi thố, con số cao nhất sẽ gấp 20 lần điểm cống hiến cá nhân của ngươi, và cũng lưu ý là mỗi lần chọn lọc sẽ trừ 5% phí thủ tục.", 2, "Xác nhận/inputcontributiveness", "Hủy bỏ /tong_cancel");
		else
			Say("Số điểm thi đua là "..tostring(nLastContributiveness)..", ngươi muốn tăng thêm sao?", 2, "+/inputcontributiveness", "Hủy bỏ /tong_cancel");
		end
	end
end 

--启动帮主自荐
function _tong_startup_compete(nTongID)
	local _Name, nCurTongID = GetTongName();
	local nMemberID = GetTongMemberID();
	local dwCurrDateTime = GetCurServerTime();
	
	if (nCurTongID == 0 or nTongID ~= nCurTongID) then
		return
	end
	
	if (TONG_GetTaskValue(nTongID, TONGTSK_OPEN_DATE) == 0) then
		local nMasterID = TONG_GetFirstMember(nTongID, 0);
		local nMasterLastOnlineDate = 0;
		if (nMasterID ~= 0) then --如果帮主存在
			nMasterLastOnlineDate = TONGM_GetLastOnlineDate(nTongID, nMasterID);
		end
		
		if (TONGM_GetOnline(nTongID, nMasterID) == 1 or
			(floor(dwCurrDateTime/(24*3600)) - nMasterLastOnlineDate) <= MASTER_ASIDE_TIME) then --帮主离开少于30天,而且现在不在线
			return
		end
	end
	
	
	TONG_ApplySetTaskValue(nTongID, TONGTSK_OPEN_DATE, dwCurrDateTime); --竞选开始日期
	--帮聊，帮会事件中记录
	Msg2Tong(nTongID, "Hoạt động tự tiến cửa bang chủ đã bắt đầu");
	TONG_ApplyAddEventRecord(nTongID, "Hoạt động tự tiến cửa bang chủ đã bắt đầu");
	--遍历清空
	local tbMsg = {
		startmemberid	 = GetTongMemberID(),
		startupdate      = FormatTime2String(dwCurrDateTime)
		}
		cTongLog:WriteInfTB("TONG", "master_compete_date", nTongID, tbMsg)

		Say("Đã bắt đầu tự tiến cử vào chức bang chủ, muốn tranh đua chức bang chủ cần phải ra sức cống hiến cho bang hội trong vòng 2 tuần sắp tới: tham gia các hoạt động võ lâm để tìm 2240 điểm cống hiến cá nhân (điểm cống hiến từ phần thưởng của bang hội, điểm cống hiến nhận ở Tế Đàn, điểm cống hiến cá nhân từ phần thưởng mục tiêu tuần đều không tính vào điểm cống hiến tham gia hoạt động)", 2, "Tham gia/_foretask", "Hủy bỏ /tong_cancel");
end

--设置为候选人,并安排先决任务,为帮会贡献2240点贡献度
function _foretask()
	local _Name, nTongID = GetTongName();
	local nMemberID = GetTongMemberID();
	
	TONGM_ApplySetTaskValue(nTongID, nMemberID, TONGMTSK_MASTERCANDIDATE, 1);--设为帮主候选人
	Say("Xin chúc mừng, ngươi đã trở thành người được đề cử, hãy mau chóng nhận lại 2240 điểm cống hiến.", 1, "Xác nhận/tong_cancel");
	local tbMsg = {
		mastercandidat	 = GetTongMemberID()
		};
	cTongLog:WriteInfTB("TONG", "master_candidat", nTongID, tbMsg);
	TONGM_ApplySetTaskValue(nTongID, nMemberID, TONGMTSK_INICONTRIBUTIVENESS, GetCumulateOffer()); --记录当前手工贡献度,作为2240任务的起始标志
end

--让用户输入要投的钱数
function inputcontributiveness()
	AskClientForNumber("tong_masterbidding", 1, 500000000, "Hãy nhập vào con số: ");
end

-- 竞投，注意保存每个人的竞投日期,已便并列的时候进行排列
function tong_masterbidding(nContributiveness )
	local _Name, nTongID = GetTongName();
	local nMemberID = GetTongMemberID();
	local dwCurrsecond = GetCurServerTime();

	--计算将要扣除贡献度
	local nLastContributiveness = TONGM_GetTaskValue(nTongID, nMemberID, TONGMTSK_CONTRIBUTIVENESS);--上次投过的
	local nCurrTotalOffer = nLastContributiveness + nContributiveness; --总共投过的
	local nDeductContributiveness = ceil((nContributiveness/ 20));--要扣除的贡献度
	local nNewcontrvalue = GetContribution() - nDeductContributiveness;
	
	if (nNewcontrvalue < 0) then
		Say("Điểm cống hiến thấp hơn 5% con số đã nhập vào, không thể tham gia.", 0);
		return
	end
	
	TONGM_ApplySetTaskValue(nTongID, nMemberID, TONGMTSK_CONTRIBUTIVENESS, nCurrTotalOffer)
	TONGM_ApplySetTaskValue(nTongID, nMemberID, TONGMTSK_SELFCOMMEND_TIME, dwCurrsecond)--记录竞投时间,当贡献度相同的时候，先来者优先
	
	Say("Số điểm tranh đua là: "..tostring(nCurrTotalOffer), 0);
	AddContribution((-nDeductContributiveness));

	local tbMsg = {
		contribution     = nCurrTotalOffer,
		selfcommend_time = FormatTime2String(dwCurrsecond)
		}
	cTongLog:WriteInfTB("TONG", "master_bidding", nTongID, tbMsg)
end

---仿制定国安绑---------------------------------------------------------------------------
--仿制定国安绑的表
ab_detail = {
			[1] = {"An Bang Điền Hoàng thạch ngọc bội", "Tổng quản Hoạt động phường: Mua <color=yellow>[Phỏng chế] An Bang Điền Hoàng Thạch Ngọc Bội<color> cần <color=yellow>200<color> điểm cống hiến, ngươi đồng ý không?", 200, 218},
			[2] = {"An Bang Cúc hoa Thạch chỉ hoàn", "Tổng quản Hoạt động phường: Mua <color=yellow>[Phỏng chế] An Bang Cúc Hoa Thạch Chỉ Hoàn <color> cần <color=yellow>500<color> điểm cống hiến, ngươi đồng ý không?", 500, 217},
			[3] = {"An Bang Kê Huyết Thạch Giới Chỉ", "Tổng quản Hoạt động phường: Mua <color=yellow>[Phỏng chế] An Bang Kê Huyết Thạch Giới Chỉ<color> cần <color=yellow>500<color> điểm cống hiến, ngươi đồng ý không?", 500, 219},
			[4] = {"An Bang Băng Tinh Thạch Hạng Liên", "Tổng quản Hoạt động phường: Mua <color=yellow>[Phỏng chế] An Bang Băng Tinh Thạch Hạng Liên<color> cần <color=yellow>1000<color> điểm cống hiến, ngươi đồng ý không?", 1000, 216}
};
function enter_anbang()
	--安邦的选项
	local tab_ab_content = {};
	local nLoop = 4;

	tinsert(tab_ab_content, "Tìm hiểu về bộ An bang phỏng chế/tong_ab_about");
	for i = 1, nLoop do
		tinsert(tab_ab_content, "Ta muốn mua "..ab_detail[i][1].." ("..ab_detail[i][3].." điểm cống hiến) /#tong_ab_get("..i..")");
	end;
	tinsert(tab_ab_content, "Rời khỏi/tong_cancel");
	Say("Tế Đàn:  Ha ha hagần đây, bang hội đã phỏng chế được bộ trang bị an bang, tuy chỉ là mô phỏng, nhưng hiệu quả của nó cũng không thua gì bộ an bang thật, ngoài ra, khi dùng chung với bộ an bang thật vẫn có thể kích hoạt được như thường. Ngươi có muốn mua không?",
	getn(tab_ab_content), tab_ab_content);
end;

function tong_ab_about()
	Say("Tế Đàn:  Đây là bộ an bang phỏng chế, tuy thuộc tính có khác với bộ an bang gốc, nhưng nguyên liệu chế tạo thì rẻ hơn nhiều. Ngươi có thể mua <color=yellow>[Phỏng chế] An Bang Cúc Hoa Thạch Chỉ Hoàn<color>, <color=yellow>[Phỏng chế] An Bang Kê Huyết Thạch Giới Chỉ<color>, <color=yellow>[Phỏng chế] An Bang Điền Hoàng Thạch Ngọc Bội<color>, <color=yellow>[Phỏng chế] An Bang Băng Tinh Thạch Hạng Liên<color>.", 0);
end;

function tong_ab_get(nIndex)
	if (nIndex < 1 or nIndex > 4) then
		return
	end;
	if (GetTaskTemp(193) == 1) then
		return
	end;
	SetTaskTemp(193, 1);
	
	if (GetContribution() < ab_detail[nIndex][3]) then
		Say("Tế Đàn:  Điểm cống hiến cá nhân không đủ <color=yellow>"..ab_detail[nIndex][3].."<color> điểm, không thể mua bang vật này, hãy cố gắng tìm điểm cống hiến trước đã.", 0);
		Msg2Player("Điểm cống hiến cá nhân không đủ, không thể sử dụng chức năng này.");
		SetTaskTemp(193, 0);
		return
	end;
	
	AddGoldItem(0, ab_detail[nIndex][4]);
	AddContribution(-ab_detail[nIndex][3]);
	Msg2Player("Sử dụng <color=yellow>"..ab_detail[nIndex][3].." điểm cống hiến<color> để mua 1<color=yellow>"..ab_detail[nIndex][1].."<color>.")
	SetTaskTemp(193, 0);
end;

-------------------------------帮会升级奖励---------------------------------------
aTongLevelUpPrice = {
	[2] = {	--2级时：boss符，武神之印，高级辉煌之果
		{20, 100, 200},
		{10, 100, 50},
		{8, 100, 50},
		{6, 100, 50},
		{4, 100, 50},
		{2, 100, 50},
		{1, 100, 50},
	},
	[4] = {	--4级时：boss符，武神之印，高级辉煌之果
		{30, 200, 200},
		{20, 200, 100},
		{15, 200, 100},
		{10, 200, 100},
		{8, 200, 100},
		{6, 200, 100},
		{4, 200, 100},
	}									}

function LUP_HelpInfo()
	Say("Chỉ cần là 1 trong <color=red>7<color> bang hội đứng đầu có đẳng cấp kiến thiết thăng lên cấp <color=yellow>2<color> hoặc <color=yellow>4<color>, "..
	 	"sẽ do bang chủ đến chỗ ta nhận phần thưởng, phần thưởng có thể là Lệnh bài gọi Boss, Võ thần ấn và quả Huy Hoàng cao cấp, thứ hạng càng cao thì phần thưởng càng nhiều.",
	 	3, "Bang hội ta đạt đủ điều kiện, muốn nhận phần thưởng/LUP_GetPrice", "Ta muốn xem nội dung phần thưởng/#LUP_PriceInfo(nil)", "Biết rồi/tong_cancel")	
end

function LUP_PriceInfo(nLevel, nOrder)
	if (nLevel == nil) then		
		Say("Hãy lựa chọn", 4, "Phần thưởng khi đẳng cấp kiến thiết đạt cấp 2/#LUP_PriceInfo(2)", "Phần thưởng khi đẳng cấp kiến thiết đạt cấp 4/#LUP_PriceInfo(4)",
			 "Quay lại/LUP_HelpInfo", "Rời khỏi/tong_cancel")
	elseif nOrder == nil then
		local S = {i = 0, l = nLevel}
		function S:GenParam()
			self.i = self.i+1
			return "hạng thứ "..self.i.."phần thưởng/#LUP_PriceInfo("..self.l..","..self.i..")"
		end
		Say("Hãy lựa chọn", 9, S:GenParam(), S:GenParam(), S:GenParam(), S:GenParam(), S:GenParam(), S:GenParam(), S:GenParam(),
			"Quay lại/#LUP_PriceInfo(nil)", "Rời khỏi/tong_cancel")
	else
		Say("Bang hội có thể nhận được <color=yellow>Lệnh bài gọi Boss cấp 10<color><color=green> "..aTongLevelUpPrice[nLevel][nOrder][1].." <color>cái, <color=yellow>Võ Thần ấn<color>(Sau khi sử dụng, trong 2 giờ điểm cống hiến nhận được sẽ nhân đôi)<color=green> "..aTongLevelUpPrice[nLevel][nOrder][2].." <color> cái, <color=yellow>quả Huy Hoàng cao cấp<color><color=green> "..aTongLevelUpPrice[nLevel][nOrder][3].." <color> quả.",2,
			"Quay lại/#LUP_PriceInfo("..nLevel..",nil)", "Rời khỏi/tong_cancel")
	end
end

function LUP_PriceInfo2()
	Say("", 4, "Phần thưởng khi đẳng cấp kiến thiết đạt cấp 2/LUP_PriceInfo2", "Phần thưởng khi đẳng cấp kiến thiết đạt cấp 2/LUP_PriceInfo4",
		 "Quay lại/LUP_HelpInfo", "Rời khỏi/tong_cancel")
end

function LUP_GetPrice()
	local _,nTongID = GetTongName();
	local figure = TONGM_GetFigure(nTongID, GetName())
	--如果不是帮主
	if (figure ~= TONG_MASTER) then
		Say("Thật đáng tiếc, chỉ có bang chủ mới có thể nhận phần thưởng.", 0)
		return
	end
	local nLevel = TONG_GetBuildLevel(nTongID)
	local nOrder = TONG_GetTaskValue(nTongID, TONGTSK_LUP_ORDER)
	if (nLevel >= 4)then
		nLevel = 4
	else
		nLevel = 2
	end
	if nOrder <=0 or nOrder > 7 then
		Say("Không được rồi, bang hội không là 1 trong <color=red>7<color> bang đầu tiên thăng đến cấp "..nLevel..", không thể nhận thưởng.", 0)
		return
	end
	local nPrice = TONG_GetTaskValue(nTongID, TONGTSK_LUP_PRICE)
	local nBossFu, nContributionPie, nFruit
	local szOrder = "Quí bang là bang hội thứ <color=red>"..nOrder.."<color> thăng đến cấp <color=yellow>"..nLevel.."<color>."
	if (nPrice == 0)then
		Say(szOrder..", phần thưởng đã nhận hết rồi.", 0)
		return
	elseif (nPrice < 0) then --没领过奖
		nBossFu = aTongLevelUpPrice[nLevel][nOrder][1]
		nContributionPie = aTongLevelUpPrice[nLevel][nOrder][2]
		nFruit = aTongLevelUpPrice[nLevel][nOrder][3]
	else
		nBossFu = floor(mod(nPrice, 1000))
		nPrice = floor(nPrice/1000)
		nContributionPie = mod(nPrice, 1000)
		nPrice = floor(nPrice/1000)
		nFruit = nPrice
	end
	local tbSel = {}
	if (nBossFu > 0)then
		tinsert(tbSel, "Nhận trước "..nBossFu.." cái lệnh bài gọi Boss cấp 10/#LUP_GivePrice(1,"..nBossFu..")")
	end
	if (nContributionPie >= 1 and nContributionPie < 20)then
		tinsert(tbSel, "lãnh"..nContributionPie.." cái Võ Thần ấn/#LUP_GivePrice(2,"..nContributionPie..")")
	elseif (nContributionPie >= 20)then
		tinsert(tbSel, "Nhận trước 20 cái Võ Thần ấn/#LUP_GivePrice(2, 20)")
		if (nContributionPie >= 40)then
			tinsert(tbSel, "Nhận trước 40 cái Võ Thần ấn/#LUP_GivePrice(2, 40)")
			if (nContributionPie >= 60)then
				tinsert(tbSel, "Nhận trước 60 cái Võ Thần ấn/#LUP_GivePrice(2, 60)")
			end	
		end
	end
	if (nFruit >= 1 and nFruit < 20)then
		tinsert(tbSel, "lãnh"..nFruit.." quả Huy Hoàng cao cấp/#LUP_GivePrice(3,"..nFruit..")")
	elseif (nFruit >= 20)then
		tinsert(tbSel, "Nhận trước 20 quả Huy Hoàng cao cấp/#LUP_GivePrice(3, 20)")
		if (nFruit >= 40)then
			tinsert(tbSel, "Nhận trước 40 quả Huy Hoàng cao cấp/#LUP_GivePrice(3, 40)")
			if (nFruit >= 60)then
				tinsert(tbSel, "Nhận trước 60 quả Huy Hoàng cao cấp/#LUP_GivePrice(3, 60)")
			end	
		end
	end	
	tinsert(tbSel, "Tạm thời chưa lấy/tong_cancel")
	Say(szOrder..", hiện tại có <color=yellow>"..nBossFu.."<color> cái <color=yellow>Lệnh bài gọi Boss cấp 10<color>, <color=yellow>"..nContributionPie.."<color> cái <color=yellow>Võ Thần ấn<color> và <color=yellow> "..nFruit.."<color> <color=yellow>quả Huy Hoàng cao cấp<color> có thể nhận, hãy quyết định xem lần này muốn nhận gì và số lượng bao nhiêu", 
		getn(tbSel), tbSel)
end

function LUP_GivePrice(nWhich, num)
	local aName = {"Lệnh bài gọi Boss cấp 10", "Võ Thần ấn", "Quả Huy Hoàng (cao) "}
	Say("Đã nhận trước <color=yellow>"..num.."<color> <color=yellow>"..aName[nWhich].."<color>, hãy bảo đảm hành trang đủ chỗ trống, nếu có rớt ra đất bị người khác nhặt được cũng đừng trách ta không nhắc nhở.", 
		2, "Ta biết rồi!/#LUP_GivePrice_OK("..nWhich..","..num..")", "Hãy đợi ta xếp lại hành trang đã./tong_cancel")
end

function LUP_GivePrice_OK(nWhich, num)
	local _,nTongID = GetTongName();	
	local nLevel = TONG_GetBuildLevel(nTongID)
	local nOrder = TONG_GetTaskValue(nTongID, TONGTSK_LUP_ORDER)
	if (nLevel >= 4)then
		nLevel = 4
	else
		nLevel = 2
	end
	if nOrder <=0 or nOrder > 7 then
		Say("Thật đáng tiếc, quí bang không thuộc 1 trong 7 bang đứng đầu đạt cấp "..nLevel..", không thể nhận thưởng.", 0)
		return
	end
	local nPrice = TONG_GetTaskValue(nTongID, TONGTSK_LUP_PRICE)
	local nBossFu, nContributionPie, nFruit
	local szOrder = "Quí bang là bang hội thứ <color=red>"..nOrder.."<color> thăng đến cấp <color=yellow>"..nLevel.."<color>."
	if (nPrice == 0)then
		Say(szOrder..", phần thưởng đã nhận hết rồi.", 0)
		return
	elseif (nPrice < 0) then --没领过奖
		nBossFu = aTongLevelUpPrice[nLevel][nOrder][1]
		nContributionPie = aTongLevelUpPrice[nLevel][nOrder][2]
		nFruit = aTongLevelUpPrice[nLevel][nOrder][3]
	else
		nBossFu = floor(mod(nPrice, 1000))
		nPrice = floor(nPrice/1000)
		nContributionPie = mod(nPrice, 1000)
		nPrice = floor(nPrice/1000)
		nFruit = nPrice
	end
	if nWhich == 1 then
		if (nBossFu < num)then
			return
		end
		nBossFu = nBossFu - num
		--奖励召唤符
		for i = 1,num do
			AddItem(6,1,1022,10,0,0,0)
		end
		local szMsg = GetName().."Nhận phần thưởng thăng cấp bang hội: Lệnh bài gọi Boss cấp 10"..num.."cái"
		Msg2Tong(nTongID, szMsg)
		TONG_ApplyAddEventRecord(nTongID, szMsg)
	elseif nWhich == 2 then
		if (nContributionPie < num)then
			return
		end
		nContributionPie = nContributionPie - num
		--奖励武神之印(一个月有效)
		local ntime = GetCurServerTime() + 7 * 24 * 3600;
		local nTimeParam = tonumber(FormatTime2String("%y%m%d",ntime))	
		for i = 1,num do
			local idx = NewItemEx(4,0,0,6,1,1264,1,1,1)
			SetSpecItemParam(idx, 1, ntime);
			SetSpecItemParam(nItemIdx, 2, tonumber(FormatTime2String("%y",ntime)));
			SetSpecItemParam(nItemIdx, 3, tonumber(FormatTime2String("%m",ntime)));
			SetSpecItemParam(nItemIdx, 4, tonumber(FormatTime2String("%d",ntime)));
			if AddItemByIndex(idx) <= 0 then
				print("Can Not AddItem To Player: jitan.lua\n", idx)
				RemoveItemByIndex(idx)
			end
		end
		local szMsg = GetName().."Nhận phần thưởng thăng cấp bang hội: Võ Thần ấn"..num.."cái"
		Msg2Tong(nTongID, szMsg)
		TONG_ApplyAddEventRecord(nTongID, szMsg)		
	elseif nWhich == 3 then
		if nFruit < num then
			return
		end
		nFruit = nFruit - num
		local ntime = tonumber(date("%y%m%d"));
		--奖励高级辉煌之果
		for i = 1,num do
			local idx = NewItemEx(4,0,0,6,1,906,1,1,1)
			SetSpecItemParam(idx, 1, ntime);
			if AddItemByIndex(idx) <= 0 then
				print("Can Not AddItem To Player: jitan.lua\n", idx)
				RemoveItemByIndex(idx)
			end
		end
		local szMsg = GetName().."Nhận phần thưởng thăng cấp bang hội: quả Huy Hoàng cao cấp"..num.."cái"
		Msg2Tong(nTongID, szMsg)
		TONG_ApplyAddEventRecord(nTongID, szMsg)
	end	
	TONG_ApplySetTaskValue(nTongID, TONGTSK_LUP_PRICE, 1000 * 1000 * nFruit + 1000 * nContributionPie + nBossFu)
end

function tong_cancel()
end

