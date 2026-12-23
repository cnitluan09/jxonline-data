Include("\\script\\item\\techan_zijingao.lua")
Include("\\script\\item\\techan_dahuandan.lua")

----烽火英雄令活动 入口
function enter_heroling()
	local nCount = GetTask(TASKID_HEROLING_COUNT);
	local tbDescribe = {"<dec>Hoạt động Phong Hỏa Anh Hùng Lệnh bắt đầu từ <color=yellow>01-12-2006<color> đến <color=yellow>24h00 01-01-2007<color>. Sử dụng Phong Hỏa Anh Hùng Lệnh để mua các vật phẩm và đổi Lệnh bài gọi Boss sẽ tiếp tục đến <color=yellow>08-01-2007<color>. Nội dung chi tiết xem trên trang chủ. <enter>Trước mắt số lượng anh hùng lệnh của ngươi là: <color=yellow>"..nCount.." cái<color>.<enter>Ngươi muốn tham gia hoạt động nào?", 
	"Đổi phong hỏa anh hùng lệnh/change_contribution_heroling", 
	"Đem Phong Hỏa Anh Hùng lệnh để mua vật phẩm/saleby_heroling", 
	"Đem Phong Hỏa Anh Hùng Lệnh đổi lấy Lệnh bài gọi Boss/change_heroling_bosscharm", 
	"Đem Mật thư đổi lấy Lệnh bài vinh dự/change_letter_honour",
	"Rời khỏi/tong_cancel"};
	
	CreateTaskSay(tbDescribe);
end;

-----以烽火英雄令购买特殊物品 Start
function saleby_heroling()
	local nCount = GetTask(TASKID_HEROLING_COUNT);
	CreateTaskSay({"<dec><color=yellow>Phong Hỏa Anh Hùng Lệnh<color> dùng để mua các vật phẩm đặc biệt. Vật phẩm đặc biệt vẫn phải tiêu hao <color=yellow>điểm cống hiến cá nhân<color> để đổi. Khi mua vật phẩm sẽ trừ vào số lượng lệnh bài và được ghi lại ở <color=yellow>số lượng lệnh bài của bang bị tiêu hao<color>. Số lượng tiêu hao này sẽ quyết định bang hội có thể nhận được bao nhiêu lệnh bài gọi Boss trong tuần, và bang hội có quyền tham gia hoạt động Mật thư hay không."
	.."<enter>Số lượng Phong Hỏa Anh Hùng Lệnh có thể sử dụng hiện tại là: <color=yellow>"..nCount.." cái<color>."
	.."<enter>Tổng điểm cống hiến hiện tại có thể sử dụng là: <color=yellow>"..GetContribution().." điểm<color>."
	.."<enter>Ngươi muốn mua vật phẩm gì?", 
	"Tử Kim Cào/saleby_heroling_enter",
	"Túi Thần kỳ/saleby_heroling_enter",
	"Mộc nhân/saleby_heroling_enter",
	"Vòng sáng ám ảnh/saleby_heroling_enter",
	"Vòng sáng Hương Tiêu/saleby_heroling_enter",
	"Vòng sáng Thương Ưng/saleby_heroling_enter",
	"Mặt nạ ngụy trang/saleby_heroling_enter",
	"Đại Hoàn Đơn/saleby_heroling_enter",
	"Trở về/enter_heroling",
	"Rời khỏi/tong_cancel"});
end;

function check_salebyheroling(nTongID, nPrice)
	if (nTongID == 0) then
		return 0;
	end;
	local nContribution = GetContribution();
	local nHeroling = GetTask(TASKID_HEROLING_COUNT);
	if (nHeroling < 1) then
		CreateTaskSay({"<dec>Điểm cống hiến không đủ, hãy cố gắng tìm điểm cống hiến trước đã.", "Kết thúc đối thoại/tong_cancel"});
	elseif (nContribution < nPrice) then
		CreateTaskSay({"<dec>Hiện tại không có Phong Hỏa Anh Hùng Lệnh, sau khi tích lũy đủ điểm cống hiến mới có thể đến nhận Phong Hỏa Anh Hùng Lệnh.", "Kết thúc đối thoại/tong_cancel"});
	else
		return 1
	end;
	return 0;
end;


-----**大还丹**
function sale_heroling_dahuandan(nCount, nPrice)
		local nRestH, nRestM = adddahuandan_main(10, nCount);	--1.6倍需要 10级作坊
		Msg2Player("<#>Bạn mua được 1 viên"..nCount.."Đại Hoàn Đơn, thời gian sử dụng Đại Hoàn đơn hiện tại là "..nRestH.."giờ "..nRestM.."phút.")
end;
-----**大还丹 end


-----**伪装面具**
function sale_heroling_weizhuang(nCount, nPrice)
	for i = 1, nCount do
		AddItem(0,11,366,1,0,0);
	end;
		Msg2Player("Bạn đạt được "..nCount.." 24 giờ, mặt nạ ngụy trang có thể sử dụng 10 lần")
end;
-----**伪装面具 end


-----**苍鹰光环**
function sale_heroling_cangying(nCount, nPrice)
	delguanghuan()
	AddSkillState(728, 1, 1, 10886400 * nCount, 1);--7天
	Msg2Player("Nhận được 1 vòng danh hiệu Thương Ưng, thời gian còn lại là "..(7*nCount).."Ngày");
end;
-----**苍鹰光环 end


-----**香蕉光环**
function sale_heroling_xiangjiao(nCount, nPrice)	
	delguanghuan()
	AddSkillState(727, 1, 1, 10886400 * nCount,1);--7天
	Msg2Player("Nhận được 1 vòng danh hiệu Hương Tiêu, thời gian còn lại là "..(7*nCount).."Ngày");
end;
-----**香蕉光环 end


-----**暗影光环**
function sale_heroling_anying(nCount, nPrice)
	delguanghuan()
	AddSkillState(730, 1, 1, 10886400 * nCount, 1);--7天
	Msg2Player("Nhận được 1 vòng danh hiệu Âm ảnh, thời gian còn lại là "..(7*nCount).."Ngày");
end;
-----**暗影光环 end

function delguanghuan()
	for i = 726, 731 do
		AddSkillState(i, 1, 1, 0);
	end;
end;

-----**修炼木人**
function sale_heroling_xiulianmuren(nCount, nPrice)
	for i = 1, nCount do
		local nItemIndex = AddItem(6,1,1085,1,1,0)
		SetSpecItemParam(nItemIndex, 1, nTongID)
		SetSpecItemParam(nItemIndex, 2, 10)
		SyncItem(nItemIndex)
	end;
	Msg2Player("Nhận được "..nCount.." một Mộc Nhân.")
end;
-----**修炼木人 end

-----**修理包**
function sale_heroling_xiulibao(nCount, nPrice)
	for i =1, nCount do
		local nItemIndex = AddItem(6,1,1084,1,1,0)
		SetSpecItemParam(nItemIndex, 2, GetLocalDate("%y%m%d"))
		SyncItem(nItemIndex)
	end;
		Msg2Player("Nhận được "..nCount.." túi đồ nghề, thời gian còn lại là 7 ngày.")
end;
-----**修理包 end

-----**紫金镐**
function sale_heroling_zijingao(nCount, nPrice)
		local nRestH, nRestM = addzijingao_main(nCount);
		Msg2Player("Nhận được 1 Tử Kim Cào, thời gian còn lại là "..nRestH.." giờ, "..nRestM.."phút")
end;
-----**紫金镐 end

function saleby_heroling_enter(nSel)
	nSel = nSel + 1
	local nCount = GetTask(TASKID_HEROLING_COUNT);
	if (nCount < 1) then
		CreateTaskSay({"<dec>Không có Phong Hỏa Anh Hùng Lệnh thì không thể mua vật phẩm.", "Kết thúc đối thoại/tong_cancel"});
		return 0
	end;
	local arySalebyHeroling = {
						{"<dec>Có thể sử dụng <color=yellow>Tử Kim Cào<color> để đào khoáng trên Đào Hoa Đảo, Lưu ý là không thể dùng Tử Kim Cào chung với các công cụ đào khoáng thường khác. Nếu dùng chung thì trước tiên sẽ trừ thời gian sử dụng Tử Kim Cào, sau đó là đến công cụ kia. <enter>Để nhận Tử Kim Cào cần tiêu phí: <color=yellow>200 điểm<color> ", "Muốn nhận 1 cái/#saleby_heroling_confirm(1,200,'sale_heroling_zijingao')", "Muốn nhận 2 cái/#saleby_heroling_confirm(2,400,'sale_heroling_zijingao')", "Trở về/enter_heroling", "Rời khỏi/tong_cancel"},
						{"<dec><color=yellow>Túi đồ nghề<color> là đạo cụ có thể đặt vào hành trang, giúp sửa chữa trang bị mà không cần quay về thành, và đương nhiên là phải trả chi phí tương đương. Túi đồ nghề có thời hạn sử dụng là 1 tuần.<enter>Để nhận 1 túi đồ nghề cần tiêu phí điểm cống hiến là: <color=yellow>50 điểm<color>", "Đổi 1 túi đồ nghề/#saleby_heroling_confirm(50,'sale_heroling_xiulibao')", "Trở về/enter_heroling", "Rời khỏi/tong_cancel"},
						{"<dec>Nhấp chuột phải sử dụng để gọi ra 1 Mộc Nhân. Sau khi đánh bại mộc nhân sẽ nhận được điểm kinh nghiệm.<enter>Để nhận 1 Mộc nhân cần tiêu phí điểm cống hiến: <color=yellow>100 điểm<color>", "Đổi 1 mộc nhân/#saleby_heroling_confirm(100,'sale_heroling_xiulianmuren')", "Trở về/enter_heroling", "Rời khỏi/tong_cancel"},
						{"<dec>Vòng danh hiệu này sẽ cho ngươi một cảm giác thâm sâu huyền ảo, có thời hạn sử dụng là 1 tuần.<enter>Để đổi lấy vòng danh hiệu cần sử dụng điểm cống hiến: <color=yellow>30 điểm<color>", "Nhận 1 vòng danh hiệu Âm ảnh/#saleby_heroling_confirm(30,'sale_heroling_anying')", "Trở về/enter_heroling", "Rời khỏi/tong_cancel"},
						{"<dec>Đây là vòng danh hiệu mang sắc thái phương Nam. Nhận vòng Hương Tiêu cần sử dụng điểm cống hiến là <color=yellow>30 điểm<color>. điểm cống hiến, thời gian sử dụng là 1 tuần.", "Nhận 1 vòng danh hiệu Hương Tiêu/#saleby_heroling_confirm(30,'sale_heroling_xiangjiao')", "Trở về/enter_heroling", "Rời khỏi/tong_cancel"},
						{"<dec>Ngươi thích bay lượn không? vòng danh hiệu này mang lại cảm giác một con chim Ưng bay ở phía sau, có thời gian sử dụng là 1 tuần.<enter>Muốn nhận vòng danh hiệu này cần sử dụng điểm cống hiến là: <color=yellow>30 điểm<color>", "Nhận 1 vòng danh hiệu Thương Ưng/#saleby_heroling_confirm(30,'sale_heroling_cangying')", "Trở về/enter_heroling", "Rời khỏi/tong_cancel"},
						{"<dec>Mặt nạ ngụy trang là loại mặt nạ hạn chế thời gian 24 giờ và số lần sử dụng kỹ năng ngụy trang là 10 lần. Khi dùng hết 10 lần thì không thể sử dụng kỹ năng ngụy trang được nữa.<enter>Điểm cống hiế cần để đổi mặt nạ ngụy trang là: <color=yellow>300 điểm<color>", "Đổi 1 mặt nạ ngụy trang/#saleby_heroling_confirm(300,'sale_heroling_weizhuang')", "Trở về/enter_heroling", "Rời khỏi/tong_cancel"},
						{"<dec>Loại đơn dược thần kỳ này có thể giúp tăng 1.6 lần kinh nghiệm khi ủy thác rời mạng, mỗi viên có thể sử dụng trong 6 giờ.<enter>Điểm cống hiến để đổi lấy 1 viên Đại Hoàn Đơn: <color=yellow>30 điểm<color>", "Đổi 1 viên Đại Hoàn Đơn/#saleby_heroling_confirm(1,30,'sale_heroling_dahuandan')", "Đổi 2 viên Đại Hoàn Đơn/#saleby_heroling_confirm(2,60,'sale_heroling_dahuandan')", "Đổi 5 viên Đại Hoàn Đơn/#saleby_heroling_confirm(5,150,'sale_heroling_dahuandan')", "Đổi 10 viên Đại Hoàn Đơn/#saleby_heroling_confirm(10,300,'sale_heroling_dahuandan')", "Trở về/enter_heroling", "Rời khỏi/tong_cancel"},
																	};
	if (arySalebyHeroling[nSel]) then
		if (nSel == 8) then
			nRestH, nRestM = GetMinAndSec(GetTask(TASKID_TECHAN_HUANDAN_TIME));
			arySalebyHeroling[nSel][1] = arySalebyHeroling[nSel][1].."<enter>Thời gian sử dụng Đại Hoàn Đơn còn lại là: <color=yellow>"..nRestH.."giờ "..nRestM.." phút<color>"
		end;
		arySalebyHeroling[nSel][1] = arySalebyHeroling[nSel][1].."<enter>Số lượng Phong Hỏa Anh Hùng Lệnh có thể sử dụng hiện tại là: <color=yellow>"..nCount.." cái<color><enter>Tổng điểm cống hiến hiện tại có thể sử dụng là: <color=yellow>"..GetContribution().." điểm<color><enter>Ngươi đồng ý đổi không?"
		CreateTaskSay(arySalebyHeroling[nSel]);
	end;
end;

function saleby_heroling_confirm(nCount, nPrice, szfunc)
	if (not szfunc) then
		szfunc = nPrice;
		nPrice = nCount;
		nCount = 1;
	end;
	local _, nTongID = GetTongName();
	if (check_salebyheroling(nTongID, nPrice) == 1) then
		local nHeroling = GetTask(TASKID_HEROLING_COUNT);
		SetTask(TASKID_HEROLING_COUNT, nHeroling - 1);
		AddContribution(-nPrice);
		heroling_applyaddtask(nTongID, 1);	--增加帮会累积烽火英雄令的总数
		dostring(szfunc.."("..nCount..","..nPrice..")");
	end;
end;
-----以烽火英雄令购买特殊物品 End

-----兑换烽火英雄令 Start
function change_contribution_heroling()
	if (tonumber(GetLocalDate("%Y%m%d")) > 20070101) then
		CreateTaskSay({"<dec>Hoạt động Phong Hỏa Anh Hùng Lệnh sẽ kết thúc vào 01-01-2007. Trước 08-01-2007, người chơi có thể tiếp tục dùng Phong Hỏa Anh Hùng Lệnh để đổi phần thưởng.", "Kết thúc đối thoại/tong_cancel"});
		return 0;
	end;
	local nWeekOffer = GetWeeklyOffer();--获得周累积贡献度
	local nUsedOffer = GetTask(TASKID_CONTRIBUTE_USED);
	local nMyCount = GetTask(TASKID_LASTHERO_TAKED);
	local nLastTime = GetTask(TASKID_LASTHERO_DATE);
	local nLastDate = mod(nLastTime , 1000);
	local nLastWeek = floor(nLastTime / 1000);
	local nDate = tonumber(GetLocalDate("%j"));
	local nWeek = tonumber(GetLocalDate("%W"));
	
	if (nWeek ~= nLastWeek) then
		nLastWeek = nWeek;
		SetTask(TASKID_CONTRIBUTE_USED, 0);
		nUsedOffer = 0;
	end;
	if (nDate ~= nLastDate) then
		nLastDate = nDate;
		SetTask(TASKID_LASTHERO_TAKED, 0);
		nMyCount = 0;
	end;
	
	SetTask(TASKID_LASTHERO_DATE, nLastWeek * 1000 + nLastDate);
	local nHeroCount = floor((nWeekOffer - nUsedOffer)/100);
	
	if (nHeroCount > 3 - nMyCount) then
		nHeroCount = 3 - nMyCount;
	end;
	if (nHeroCount > 0) then
		CreateTaskSay({"<dec>Điểm cống hiến có thể kiếm từ các hoạt động. Điểm cống hiến này sẽ được hệ thống tự động ghi nhận tích lũy, mỗi khi tích lũy được <color=yellow>100 điểm cống hiến<color> thì bang chúng có thể đến Tế Đàn bang hội để nhận 1 Phong Hỏa Anh Hùng Lệnh, số lượng nhận được mỗi ngày không thể hơn <color=yellow>3 tấm<color>, mỗi tuần sẽ tính lại từ đầu."
	.."<enter>Điểm cống hiến tích lũy tuần này là: <color=yellow>"..nWeekOffer.." điểm<color>."
	.."<enter>Phong Hỏa Anh Hùng Lệnh có thể đổi hiện tại là: <color=yellow>"..nHeroCount.." cái<color>.",
	"Ta muốn đổi Phong Hỏa Anh Hùng Lệnh/#sure_contribution_heroling("..nHeroCount..")", "Trở về/enter_heroling", "Rời khỏi/tong_cancel"});
	else
		CreateTaskSay({"<dec>Điểm cống hiến có thể kiếm từ các hoạt động. Điểm cống hiến này sẽ được hệ thống tự động ghi nhận tích lũy, mỗi khi tích lũy được <color=yellow>100 điểm cống hiến<color> thì bang chúng có thể đến Tế Đàn bang hội để nhận 1 Phong Hỏa Anh Hùng Lệnh, số lượng nhận được mỗi ngày không thể hơn <color=yellow>3 tấm<color>, mỗi tuần sẽ tính lại từ đầu."
	.."<enter>Điểm cống hiến tích lũy tuần này là: <color=yellow>"..nWeekOffer.." điểm<color>."
	.."<enter>Phong Hỏa Anh Hùng Lệnh có thể đổi hiện tại là: <color=yellow>"..nHeroCount.." cái<color>.",
	"Trở về/enter_heroling", "Rời khỏi/tong_cancel"});
	end;
end;

function sure_contribution_heroling(ncount)
	local _, nTongID = GetTongName();
	if (nTongID == 0) then
		return
	end;
	SetTask(TASKID_HEROLING_COUNT, GetTask(TASKID_HEROLING_COUNT) + ncount);	--增加烽火英雄令的总数
	SetTask(TASKID_CONTRIBUTE_USED, GetTask(TASKID_CONTRIBUTE_USED) + ncount * 100);	--增加兑换消耗的贡献度
	SetTask(TASKID_LASTHERO_TAKED, GetTask(TASKID_LASTHERO_TAKED) + ncount);		--增加本日领取的总数
	Msg2Player("Bạn đạt được "..ncount.." cái Phong Hỏa Anh Hùng Lệnh.");
end;

-----兑换烽火英雄令 End
-----将秒传换成分与秒，比如62s = 1m2s
function GetMinAndSec(nSec)
	nRestMin = floor(nSec / 60);
	nRestSec = mod(nSec,60)
	return nRestMin, nRestSec;
end;

-----兑换Boss召唤符
--AddItem(6, 1, 1022, 10, 0, 0, 0);
function change_heroling_bosscharm()
	local _, nTongID = GetTongName();
	if (nTongID == 0) then
		return
	end;
	local nTongHeroling = TONG_GetTaskValue(nTongID, TONGTSK_HEROLING);
	local nUseHeroling = TONG_GetTaskValue(nTongID, TONGTSK_USEHEROLING);
	CreateTaskSay({"<dec>Bang hội cần đem Phong Hỏa Anh Hùng Lệnh để đổi Lệnh bài gọi Boss. Phương thức tích lũy là: Khi bang chúng dùng Phong Hỏa Anh Hùng Lệnh để mua vật phẩm, thì nó sẽ được tích lũy vào số lệnh bài của bang hội. Khi đạt được <color=yellow>63 cái Phong Hỏa Anh Hùng Lệnh<color> thì bang chủ hoặc trưởng lão có thể đổi lấy 1 Lệnh bài gọi Boss.Phong Hỏa Anh Hùng Lệnh tích lũy tối đa hàng tuần là <color=yellow>900 cái<color>. Vào tuần mới thì Phong Hỏa Anh Hùng Lệnh sẽ tính lại từ đầu.<enter>Phong Hỏa Anh Hùng Lệnh tích lũy trong tuần của bang là: "..nTongHeroling.." cái.<enter>Số lượng Phong Hỏa Anh Hùng Lệnh bang hội có thể dùng để đổi Lệnh bài gọi Boss là:  "..(nTongHeroling-nUseHeroling).." cái<enter>, số lượng Lệnh bài gọi Boss có thể nhận được là: "..floor((nTongHeroling-nUseHeroling)/63).."cái", "Đổi lệnh bài gọi Boss/sure_heroling_bosscharm", "Trở về/enter_heroling", "Rời khỏi/tong_cancel"});
end;


function sure_heroling_bosscharm()
	local _, nTongID = GetTongName();
	if (nTongID == 0) then
		return
	end;
	if (GetTongFigure() ~= TONG_MASTER and GetTongFigure() ~= TONG_ELDER) then
		CreateTaskSay({"<dec>Chỉ có bang chủ hoặc trưởng lão mới có thể sử dụng Phong Hỏa Anh Hùng Lệnh đổi Lệnh bài gọi Boss.", "Kết thúc đối thoại/tong_cancel"});
		return 0;
	end;
	local nTongHeroling = TONG_GetTaskValue(nTongID, TONGTSK_HEROLING);
	local nUseHeroling = TONG_GetTaskValue(nTongID, TONGTSK_USEHEROLING);
	local nCount = floor((nTongHeroling-nUseHeroling) / 63);
	if (nCount < 1) then
		CreateTaskSay({"<dec>Phong Hỏa Anh Hùng Lệnh mà bang hội có thể dùng để đổi 1 lệnh bài gọi Boss. Phong Hỏa Anh Hùng Lệnh tích lũy cần sự nỗ lực của tất cả mọi người.", "Kết thúc đối thoại/tong_cancel"});
		return 0;
	end;
	if (CalcFreeItemCellCount() < nCount * 2) then
		CreateTaskSay({"<dec>Hành trang không đủ chỗ trống. Có khả năng sẽ nhận "..nCount.." lệnh bài gọi Boss, hãy sắp xếp lại hành trang trước.", "Kết thúc đối thoại/tong_cancel"});
		return 0;
	end;
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_USEHEROLING, nCount*63);
	for i=1, nCount do
		AddItem(6, 1, 1022, 10, 0, 0, 0);
	end;
	Msg2Player("Bạn đạt được "..nCount.." Lệnh bài gọi Boss.");
end;
-----兑换Boss召唤符 end


-----兑换敌国密件
function change_letter_honour()
	CreateTaskSay({"<dec>Khi số lượng Phong Hỏa Anh Hùng Lệnh đạt <color=yellow>120 cái<color> thì vào thứ 6, thứ 7 hàng tuần có thể tham gia hoạt động <color=yellow>Truy tìm mật thư<color>. Vào thứ 6 và thứ 7, bên ngoài các Tân Thủ Thôn sẽ xuất hiện <color=yellow>Người rơm<color> mang theo các mật thư. Mọi người cần tìm các mật thư có trên người những người rơm này. Thời gian xuất hiện của người rơm là 7h30, 7h40, 7h50, thời gian có thể tìm mật thư là <color=yellow>7h35, 7h45, 7h55<color>. Thời gian nhận được mật thư là 1 phút. Ta sẽ nhận mật thư từ cấp lãnh đạo bang, sau đó sẽ đích thân ta giao cho triều đình. Triều đình sẽ tặng thưởng cho bang <color=yellow>25 tấm lệnh bài vinh dự Hắc thiết<color>. Tọa độ của người rơm là: <enter>"
	.."Ba Lăng Huyện: 220/200     Giang Tân Thôn: 438/396<enter>"
	.."Vĩnh Lạc Trấn: 197/188     Đạo Hương Thôn: 215/185<enter>"
	.."Long Môn Trấn: 233/287     Thạch Cổ Trấn: 214/205<enter>"
	.."Long Tuyền Thôn: 216/199",
	"Mật thư ta tìm được về đây!/sure_letter_honour", "Trở lại thao tác trước/enter_heroling", "Rời khỏi/tong_cancel"});
end;

function sure_letter_honour()
	local _, nTongID = GetTongName();
	
	local count = CalcEquiproomItemCount(4,1121,1,-1);
	if (GetTongFigure() ~= TONG_MASTER and GetTongFigure() ~= TONG_ELDER) then
		CreateTaskSay({"<dec>Tốt nhất sẽ do bang chủ hoặc trưởng lão giao cho ta.", "Ta biết rồi/tong_cancel"});
	elseif (count < 1) then
		CreateTaskSay({"<dec>Mật thư đâu sao ta không thấy?", "Kết thúc đối thoại/tong_cancel"});
	elseif (CalcFreeItemCellCount() < 25) then
		CreateTaskSay({"<dec>Hành trang không đủ chỗ trống, không thể giao Hắc thiết lệnh.", "Để ta xếp lại hành trang đã./tong_cancel"});
	else
		ConsumeEquiproomItem(1,4,1121,1,-1);
		for i = 1, 25 do
			AddItem(6,1,1257,1,1,1); 
		end;
		Msg2Player("Nhận được 25 cái lệnh bài vinh dự Hắc thiết");
	end;
end;

--增加帮会累积烽火英雄令
function heroling_applyaddtask(nTongID, nValue)
	local ntask = TONG_GetTaskValue(nTongID, TONGTSK_HEROLING);
	if (ntask < 900) then
		ntask = ntask + nValue;
		if (ntask + nValue > 900) then
			nValue = 900 - ntask;
		end;
		TONG_ApplyAddTaskValue(nTongID, TONGTSK_HEROLING, nValue);
	end;
end;