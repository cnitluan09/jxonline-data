Include("\\script\\tong\\workshop\\workshop_head.lua")

HUODONG_TASKID = {{1015, 1016}, {1017, 1018}, {1019, 1020}};

TK_GUANGHUAN = 2349;--记录玩家帮会光环的编号
TK_SHIJIAN = 2350;--记录玩家帮会光环的有效时间
TK_ISCANCEL = 1757;--记录是否已经取消了光环

aLevelCoef = {}
aLevelLingPaiPrice = {}
aLevelDiziCoef = {}
aLevelDiziDouble = {}
aLevelNianshouCoef = {}
aLevelNianshouDouble = {}
aLevelAuraPrice = {}

SEC_OF_DAY = 86400;


function LoadLevelData()
	local b1 = TabFile_Load("\\settings\\tong\\workshop\\huodong_level_data.txt", "huodongLevelData")
	if b1~=1 then
		print("Đọc tệp config hoạt động tác phường thất bại!")
		return
	end
	local nRowCount = TabFile_GetRowCount("huodongLevelData")
	for y = 2, nRowCount do
		local nLevel = tonumber(TabFile_GetCell("huodongLevelData", y, "LEVEL"))
		aLevelCoef[nLevel] = tonumber(TabFile_GetCell("huodongLevelData", y, "OUTPUT_COEF"))
		aLevelLingPaiPrice[nLevel] = tonumber(TabFile_GetCell("huodongLevelData", y, "LINGPAI_PRICE"))
		aLevelDiziCoef[nLevel] = tonumber(TabFile_GetCell("huodongLevelData", y, "COUNT_DZLIM"))
		aLevelDiziDouble[nLevel] = tonumber(TabFile_GetCell("huodongLevelData", y, "PRISE_DZDOU"))
		aLevelNianshouCoef[nLevel] = tonumber(TabFile_GetCell("huodongLevelData", y, "COUNT_NSLIM"))
		aLevelNianshouDouble[nLevel] = tonumber(TabFile_GetCell("huodongLevelData", y, "PRISE_NSDOU"))
		aLevelAuraPrice[nLevel] = tonumber(TabFile_GetCell("huodongLevelData", y, "PRISE_AURA"))
	end
	--TabFile_UnLoad("huodongLevelData")
end
LoadLevelData()

if MODEL_GAMESERVER == 1 or MODEL_RELAY == 1 then
--------------------如果非客户端---------------------------

function ws_main(nTongID, nWorkshopID)
	-- TODO: liaozhishan 
	-- 11/7 此处流程需要修改，现在Relay只能处理CallBoss令牌，导致活动报名会产生扣建设基金的异常现象。需要改为能处理多种情况。
	if SVR_CheckUse(nTongID, nWorkshopID, "Tổng quản Hoạt động phường") ~= 1 then
		return 0
	end
	local aryszContent = {
			"Bang vật/#use_g_4_ok("..nTongID..","..nWorkshopID..")", 
			"Hoạt động chiêu mộ đệ tử/#use_g_2_ok("..nTongID..","..nWorkshopID..")", 
			"Hoạt động đánh niên thú/#use_g_3_ok("..nTongID..","..nWorkshopID..")", 
			--"帮会收集物品活动/#use_g_5_ok("..nTongID..","..nWorkshopID..")", 	
			};
			
	if (GetProductRegion() == "cn") then
		tinsert(aryszContent, "Nhận lệnh bài gọi Boss/#use_g_1_ok("..nTongID..","..nWorkshopID..")");
	end;
	
	tinsert(aryszContent, "Không cần đâu/cancel");
	
	Say("<#>Tổng quản Hoạt động phường: Ta phụ trách các hoạt động chung của toàn thể bang, làm hưng phấn không khí bang hội và tinh thần bang chúng, mọi người hãy cùng nhau tham gia hoạt động!",
		getn(aryszContent),
		aryszContent);
	return 1;
end

----------------------------------------------------------------------------------------------------
function MAINTAIN_R(nTongID, nWorkshopID) --日常活动
	if nWorkshopID <= 0 then
		return 0
	end	
	local eType = TWS_GetType(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	local nTotal = floor(aLevelCoef[nLevel]*(TONG_GetMemberCount(nTongID)) * 100)
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, nTotal) --初始化可领取任务数
	return 1
end

function USE_R(nTongID, nWorkshopID)
	local nLinPaiLeft = TWS_GetDayOutput(nTongID, nWorkshopID)
	if (TWS_IsOpen(nTongID, nWorkshopID) ~= 1 or nLinPaiLeft < 100) then
		return 0
	end
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if nLevel < 1 then
		return 0
	end
	if (TONG_GetBuildFund(nTongID) < aLevelLingPaiPrice[nLevel]) then
		return 0
	end
	if (TONG_ApplyAddBuildFund(nTongID, -aLevelLingPaiPrice[nLevel]) == 1) then
		TWS_ApplyAddDayOutput(nTongID, nWorkshopID,  -100)
		TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_WSCONSUME, 2688)
		TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_BFCONSUME, aLevelLingPaiPrice[nLevel])	
		return 1
	end
	return 0	
end

function USE_G_1(nTongID, nWorkshopID)
	ws_main(nTongID, nWorkshopID)
end

function use_g_1_ok(nTongID, nWorkshopID)
	local nTongLevel = TONG_GetBuildLevel(nTongID)
	if (nTongLevel < 2)then
		Say("<#>Tổng quản Hoạt động phường: Lệnh bài gọi Boss đòi hỏi đẳng cấp kiến thiết phải đạt cấp <color=red>2<color> mới có thể chế tạo, trước mắt cần phải ra sức xây dựng bang đã!", 0)
		return
	end
	if (TONGM_CheckRight(nTongID, GetName(), RIGHTID_WORKSHOP) ~= 1) then
		Say("<#>Tổng quản Hoạt động phường: Ngươi không có quyền hạn quản lý tác phường, không thể nhận Lệnh bài gọi Boss!", 0)
		return
	end
	_dbgMsg("Số lần nhận còn lại * 100: "..TWS_GetDayOutput(nTongID, nWorkshopID))
	if (TWS_GetDayOutput(nTongID, nWorkshopID) < 100) then
		Say("<#>Tổng quản Hoạt động phường: Hôm nay lệnh bài gọi Boss đã phân phát hết rồi, ngày mai hãy đến nhé!", 0)
		return 0;
	end
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	Say("<#>Tổng quản Hoạt động phường: Phải tiêu tốn <color=water>"..aLevelLingPaiPrice[nLevel].."<color> vạn ngân sách kiến thiết bang để nhận 1 lệnh bài gọi Boss, ngươi đồng ý không?", 2,
		"Tiếp nhận/#use_g_1_ok2".."("..nTongID..","..nWorkshopID..")", "Hủy bỏ /cancel")
end

function use_g_1_ok2(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if (TONG_GetBuildFund(nTongID) < aLevelLingPaiPrice[nLevel]) then
		Say("<#>Tổng quản Hoạt động phường: Không được rồi, ngân sách kiến thiết bang không đủ!", 0)
		return
	end
	TWS_ApplyUse(nTongID, nWorkshopID, 1)
end

function use_g_2_ok(nTongID, nWorkshopID)
	USE_G_2(nTongID, nWorkshopID, 2)
end

function use_g_3_ok(nTongID, nWorkshopID)
	USE_G_2(nTongID, nWorkshopID, 3)
end

function use_g_4_ok(nTongID, nWorkshopID)
	USE_G_2(nTongID, nWorkshopID, 4)
end

function use_g_5_ok(nTongID, nWorkshopID)
	USE_G_2(nTongID, nWorkshopID, 5)
end

function USE_G_2(nTongID, nWorkshopID, nUse)
	if (nUse == 1)then
		local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
		local szMsg = GetName().." tiêu tốn "..aLevelLingPaiPrice[nLevel].." vạn ngân sách kiến thiết bang để đổi lấy 1 lệnh bài gọi Boss cấp "..nLevel.."!"
		Msg2Tong(nTongID, szMsg)
		TONG_ApplyAddEventRecord(nTongID, szMsg)
		AddItem(6, 1, 1022, nLevel, 0, 0, 0);
	elseif (nUse == 2)then	
		Sel_ZhaoDizhi(nTongID, nWorkshopID)	--招募弟子
	elseif (nUse == 3)then
		Sel_DaNianShou(nTongID, nWorkshopID)	--打年兽
	elseif (nUse == 4)then
		Sel_techan(nTongID, nWorkshopID)		--特产
	elseif (nUse == 5) then
		Sel_shoujiwupin(nTongID, nWorkshopID);	--收集物品
	end	
end

function cancel()
end

--光环的表
tc_detail = {[5] = {"Vòng sáng Thương Dăng", "Tổng quản Hoạt động phường: Muốn trải nghiệm cảm giác đàn ruồi quây quanh không? Trước đây chỉ có đệ tử Cái Bang mới hiểu được cảm giác này. Nhận vòng Thương Dăng cần bỏ ra <color=yellow>50<color> điểm cống hiến, thời gian sử dụng là 1 tuần."},
			[6] = {"Vòng sáng Hương Tiêu", "Tổng quản Hoạt động phường: Đây là vòng danh hiệu mang sắc thái phương Nam. Nhận vòng Hương Tiêu cần bỏ ra <color=yellow>65<color> điểm cống hiến, thời gian sử dụng là 1 tuần."},
			[7] = {"Vòng sáng Thương Ưng", "Tổng quản Hoạt động phường: Ngươi thích bay lượn không? vòng danh hiệu này mang lại cảm giác một con chim Ưng bay ở phía sau. Muốn nhận vòng danh hiệu này cần bỏ ra <color=yellow>80<color> điểm cống hiến, thời gian sử dụng là 1 tuần."},
			[8] = {"Vòng sáng Hỏa Diệm", "Tổng quản Hoạt động phường: Nghe đồn có một số cao nhân võ lâm khi vận công thì toàn thân sẽ tỏa ra làn khói trắng. vòng danh hiệu này sẽ giúp ngươi thể nghiệm được cảm giác mà các cao nhân đã trải qua. Muốn nhận vòng danh hiệu này cần bỏ ra <color=yellow>100<color> điểm cống hiến, thời gian sử dụng là 1 tuần."},
			[9] = {"Vòng sáng ám ảnh", "Tổng quản Hoạt động phường: Vòng danh hiệu này sẽ cho ngươi một cảm giác thâm sâu huyền ảo. Muốn nhận vòng danh hiệu này cần bỏ ra <color=yellow>115<color> điểm cống hiến, thời gian sử dụng là 1 tuần."},
			[10] = {"Vòng sáng Thất Kiếm", "Tổng quản Hoạt động phường: Vòng danh hiệu này là biểu trưng của những bang hội danh tiếng. Muốn nhận vòng danh hiệu này cần bỏ ra <color=yellow>130<color> điểm cống hiến, thời gian sử dụng là 1 tuần."}
};

function Sel_techan(nTongID, nWorkshopID)--帮会特产功能
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID);
	
	Say("Ngươi muốn tìm hiểu <color=yellow>Vòng danh hiệu bang hội<color> độc nhất vô nhị này hay không?", 2,
	"Vòng danh hiệu bang hội/#enter_guanghuan("..nLevel..")",
	"Kết thúc đối thoại/oncancel");
end;


function enter_guanghuan(nLevel)
	if (nLevel < 5) then
		Say("Hoạt động phường vẫn chưa đạt đến cấp <color=yellow>5<color>, khi đạt đến cấp 5 hãy quay lại nhé.", 0);
		return
	end;
	local tab_gh_content = {};
	tinsert(tab_gh_content, "Tìm hiểu Vòng danh hiệu/tong_gh_about");
	tinsert(tab_gh_content, "Nhận vòng danh hiệu đã có/#tong_gh_getagain(0, 1)");
	for i = 5, nLevel do
		tinsert(tab_gh_content, "Ta muốn mua "..tc_detail[i][1].."/#tong_gh_get("..i..")");
	end;
	tinsert(tab_gh_content, "Hủy bỏ vòng danh hiệu/#delguanghuan( 1 )");
	tinsert(tab_gh_content, "Ta biết rồi!/oncancel");
	Say("Hoạt động phường đang phân phát các loại vòng danh hiệu, ngươi muốn làm gì?", getn(tab_gh_content), tab_gh_content);
end;

function delguanghuan(IsWantCancel)--去掉光环效果
	if (IsWantCancel == 1) then	--如果想取消光环，如果想取消光环则设上取消的任务变量
		SetTask(TK_ISCANCEL, 1);
	end;
	
	for i = 726, 731 do
		AddSkillState(i, 1, 0, 0);
	end;
end;

function tong_gh_getagain(bExchangeIn, bPlayer)	--得到原有的光环；
	local nRemainSec = getremaintime();
	if (nRemainSec == 0) then
		if (bPlayer == 1 and bExchangeIn ~= 1) then	--是否要提示
			Say("Chưa sở hữu vòng danh hiệu nào.", 0);
			Msg2Player("Chưa sở hữu vòng danh hiệu nào.");
		end;
		return
	end;
	
	if (bPlayer == 1 or GetTask(TK_ISCANCEL) ~= 1) then
		local nSkillID = GetTask(TK_GUANGHUAN);
		AddSkillState(nSkillID, 1, 0, nRemainSec * 18);
		SetTask(TK_ISCANCEL, 0);
	end;
end;


tab_Level = {[5] = 5, [6] = 6, [7] = 7, [8] = 8, [9] = 9, [10] = 10}
function tong_gh_get(nLevel)
	Say(tc_detail[nLevel][2], 2, "Ta muốn mua /#tong_gh_buy("..tab_Level[nLevel]..")", "Rời khỏi/oncancel");
end;

function tong_gh_buy(nLevel)
	local nPrice = aLevelAuraPrice[nLevel];
	if (GetContribution() < nPrice) then
		Say("Điểm cống hiến không đủ <color=yellow>"..nPrice.."<color> điểm, không thể đổi lấy vòng danh hiệu.");
		Msg2Player("Điểm cống hiến của bạn không đủ.");
		return
	end;
	SetTask(TK_ISCANCEL, 0);
	AddContribution(-1 * nPrice);--减少贡献度。
	Msg2Player(format("Bạn dùng <color=yellow>%d<color> điểm cống hiến đổi lấy 1 <color=yellow>%s<color>.", nPrice, tc_detail[nLevel][1]));

	local nSkillID = nLevel + 726 - 5;
	SetTask(TK_GUANGHUAN, nSkillID);
	local nLimitDate = GetCurrentTime() + SEC_OF_DAY * 7;--光环时间为7天
	SetTask(TK_SHIJIAN, nLimitDate)

	delguanghuan();
	AddSkillState(726 + nLevel - 5, 1, 0, SEC_OF_DAY * 7 * 18);
end;

function getremaintime()	--得到光环还剩多少时间,返回还有多少个小时
	local nRemainTime = GetTask(TK_SHIJIAN) - GetCurrentTime();
	if (nRemainTime < 0) then
		nRemainTime = 0;
	end;
	return nRemainTime;
end;

function tong_gh_about()
	Say("<#>Tổng quản Hoạt động phường: Kể từ cấp 5 trở đi, Hoạt động phường sẽ cung cấp các loại vòng danh hiệu (<color=green>cấp 5: vòng thương dăng, cấp 6: vòng hương tiêu, cấp 7: vòng thương ưng, cấp 8: vòng hỏa diệm, cấp 9: vòng âm ảnh, cấp 10: vòng thất kiếm.<color>). Vòng danh hiệu có thời hạn sử dụng là 1 tuần, trong vòng 1 tuần, nếu vòng danh hiệu bị mất thì có thể để để nhận lại bất cứ lúc nào.", 0);
end;

if (MODEL_GAMESERVER == 1) then --如果是GameServer
---------------一下由小山加------------------------
Include([[\script\missions\tong\tong_disciple\head.lua]]);
Include([[\script\missions\tong\tong_disciple\dis_gmscript.lua]]);
Include([[\script\missions\tong\tong_disciple\award.lua]]);
Include([[\script\missions\tong\tong_springfestival\head.lua]]);
Include([[\script\missions\tong\tong_springfestival\sf_gmscript.lua]]);
Include([[\script\missions\tong\tong_springfestival\award.lua]]);

Include([[\script\missions\tong\collectgoods\head.lua]]);
Include([[\script\missions\tong\collectgoods\collg_gmscript.lua]]);
Include([[\script\missions\tong\collectgoods\award.lua]]);
end

--招蓦弟子
function Sel_ZhaoDizhi(nTongID, nWorkshopID)
	Describe("<#>Tổng quản Hoạt động phường: Hoạt động chiêu mộ đệ tử bắt đầu vào mỗi 0h, 3h, 6h21h và bắt đầu cho báo danh vào phút thứ 15, 30, 45. Cũng đến lúc bang hội chúng ta phải chiêu mộ thêm nhân tài rồi.", 
		4, 
		"Tham gia hoạt động chiêu mộ đệ tử/#wantjoin_disciple("..nTongID..","..nWorkshopID..")",
--		 "开启帮会招募弟子活动/#tong_opendisciple(821)", 
		"Nhận phần thưởng/#disciple_aword("..nTongID..","..nWorkshopID..")",
		"Tìm hiểu hoạt động chiêu mộ đệ tử/disciple_about", "Nhân tiện ghé qua thôi/festival06_Cancal");
end;

function wantjoin_disciple(nTongID, nWorkshopID)
	Describe("Tổng quản Hoạt động phường:  Tham gia hoạt động chiêu mô đệ tử tiêu hao <color=yellow>800<color> điểm cống hiến bang hội, ngươi muốn tham gia không?", 2, 
	"Tham gia hoạt động chiêu mộ đệ tử/#joindisciple("..nTongID..","..nWorkshopID..")",
	"Để ta suy nghĩ kỹ lại xem/festival06_Cancal");
end;

function disciple_about()
	Describe("Tổng quản Hoạt động phường: Một đợt hoạt động chiêu mộ đệ tử sẽ mất <color=yellow>15<color> phút, trong đó bao gồm <color=yellow>5<color> phút để chuẩn bị, "..
		"sau khi báo danh ngươi sẽ được đưa đến khu vực chuẩn bị, khi hoạt động bắt đầu sẽ tiếp tục được chuyển đến nơi các đệ tử tụ tập. "..
			"Trong thời gian này, nếu trông thấy <color=yellow>đệ tử<color> nào nói chuyện chỉ cần nhấp trái chuột<color=yellow>"..
			" <color>vào người đệ tử ấy là được, dĩ nhiên ngươi cũng sẽ bị những người chơi khác ngăn cản. "..
			"Lúc này ngươi có thể dùng đạo cụ để chống trả, chỉ cần tìm thấy đủ số <color=yellow>"..
			"đệ tử<color> thì sẽ nhận được những lễ vật xứng đáng.", 1,
			"Ta muốn thử một chuyến./oncancel");
end;

--打年兽
function Sel_DaNianShou(nTongID, nWorkshopID)
	Describe("<#>Tổng quản Hoạt động phường: Hoạt động đánh niên thú sẽ diễn ra lúc 1h, 4h, 7h22h và bắt đầu cho báo danh vào phút thứ 14, 30 và 45. Năm nay quả thật là năm niên thú xuất hiện nhiễu hại dân lành.", 4, 
		"Hoạt động đánh niên thú/#wantjoin_springfestival("..nTongID.. ","..nWorkshopID..")",
--		"开启帮会打年兽活动/#tong_openspringfestival(823)", 
		"Nhận phần thưởng/#springfestival_aword("..nTongID..","..nWorkshopID..")", 
		"Tìm hiểu hoạt động đánh niên thú/springfestival_about", "Nhân tiện ghé qua thôi/festival06_Cancal");
end;

function wantjoin_springfestival(nTongID, nWorkshopID)
	Describe("Tháng giêng cũng đã qua đi, niên thú gây hại đã bị bắt nhốt tại nha môn, những người bị hại đã dần khôi phục tinh thần và sức khỏe. Thế nhưng, những tà niệm mà niên thú để lại trên người họ vẫn còn tiềm ẩn. Một ngày kia, một thiếu phụ từng bị niên thú bám vào người đã đến nơi niên thú xuất hiện để mặc niệm người chồng và anh em trong cuộc chiến kinh hoàng đó...Vào thời khắc đau buồn này, bà đã phát hiện những dấu chân niên thú đan xen thành những hình thù kỳ lạ, trông như là tà ", 2, "sau đó thì sao /#wantjoin_springfestival_next("..nTongID..","..nWorkshopID..")",
	"không muốn nhắc lại chuyện xưa/festival06_Cancal");
end;

function wantjoin_springfestival_next(nTongID, nWorkshopID)
	Describe("chú. Theo câu niệm của thiếu phụ, bùa chú khiến cho tà niệm mà niên thú để lại trên người bà thoát ra...Tại nha môn, từ chỗ tổng quản đang ngủ, đột nhiên có một bàn tay ngọc thủ thò vào chiếc chìa khóa ngục giam cầm niên thú....Buổi chiều hôm sau, một số đứa trẻ ngoài thành bị mất tích không rõ nguyên do, chỉ chừa lại sợi dây vải và chiếc bông vụ nằm đó. Và một giấc mộng trẻ thơ...<enter>Tham gia hoạt động đánh niên thú cần tiêu phí <color=yellow>500<color> điểm cống hiến, ngươi muốn tham gia không?", 2, "Hoạt động đánh niên thú/#joinspringfestival("..nTongID..","..nWorkshopID..")",
	"Để ta suy nghĩ kỹ lại xem/festival06_Cancal");
end;

function springfestival_about()
	Describe("Tổng quản Hoạt động phường: Một đợt hoạt động đánh niên thú là <color=yellow>15<color>phút, trong đó bao gồm <color=yellow>5<color> phút để chuẩn bị. "..
		"Sau khi báo danh tham gia, ngươi sẽ được đưa đến khu vực chuẩn bị. Khi hoạt động bắt đầu sẽ tiếp tục được đưa đến nơi niên thú thường xuất hiện."..
		"color=yellow>15<color> giây sau khi hoạt động bắt đầu, trong số những người tham gia sẽ có 1 đến 2 người bị niên thú bám vào người "..
		"và biến thành niên thú. Họ sẽ đi quanh khu vực để bắt những '<color=yellow>đứa trẻ mất tích<color>'.", 2, 
		"Trang kế /festival06_next", "Kết thúc đối thoại./festival06_Cancal");
end;

function festival06_next()
    Describe("Tổng quản Hoạt động phường: Trong khi những người khác sẽ sử dụng '<color=yellow>pháo hoa<color>' để đánh đuổi niên thú, "..
    	"đồng thời ngăn cản niên thú bắt những đứa trẻ. Sau khi hoạt động kết thúc, '<color=yellow>Tổng quản Hoạt động phường<color>' "..
    	"sẽ dựa trên bảng xếp hạng số lần ném trúng <color=yellow>pháo hoa<color> vào niên thú để phát thưởng.", 1,  
    	"Ta đã biết rồi. /festival06_Cancal");
end

function Sel_shoujiwupin(nTongID, nWorkshopID)	--帮会收集物品活动
	local tab_gh_content = {
			"Tham gia hoạt động thu thập vật phẩm/#wantjoin_collection("..nTongID..","..nWorkshopID..")",
--			"开启帮会收集物品活动/#collg_opencellectgoods( 827 )", 
			"Nhận phần thưởng/#collg_aword("..nTongID..","..nWorkshopID..")",
			"Tìm hiểu hoạt động thu thập vật phẩm/collg_about",
			"Nhân tiện ghé qua thôi/festival06_Cancal"
	};

	Say("<#>Tổng quản Hoạt động phường:  Hoạt động thu thập vật phẩm bắt đầu lúc 2h, 5h, 8h22h và bắt đầu cho báo danh vào phút thứ 15, 30, 45. Mong mọi người hãy góp sức tham gia hoạt động.", getn(tab_gh_content), tab_gh_content);
end;

function wantjoin_collection(nTongID, nWorkshopID)
	Say("Tổng quản Hoạt động phường: Ngươi đồng ý giúp đỡ thật quá tốt rồi, có điều ta nghe những thương nhân còn sống sót nói là tại nơi cấm địa ấy có một cơ quan bí hiểm, trông như một viên pháo, chúng sẽ bám chặt vào thân người, trừ khi ngươi ném nó vào người khác thì thôi, không thì nó cứ bám vào người không dứt ra được, xin hãy hết sức cẩn thận.", 2, 
	"Ta sẽ cẩn thận, hãy mau đưa ta đến nơi ấy./#collg_joindisciple("..nTongID..","..nWorkshopID..")", 
	"Nếu đã như thế, ta cần có thời gian để chuẩn bị./OnCancel");
end;

else
-----------------如果是客户端---------------
function GET_DESC(nTongID, nWorkshopID, nType)
	if (nTongID == 0) then
		return "<color=water>Không có bang hội"	
	end
	local bOpen	--是否开启
	local bPause --是否暂停
	local nCurLevel --当前等级
	local nUseLevel --当前使用等级
	local nOpenFund --当前开启消耗
	local nMaintainFund --当前维护消耗
	local nPrice  --当前换取boss召唤符的建设基金
	local dTokenCount	--当前每日boss召唤符产出总量提高
	local nDoubleOdds  --当前召唤出2个黄金Boss的几率
	local dDiziCount	--当前每日参加招募弟子活动人次提高
	local nDiziDoubleOdds	--当前招募弟子活动给与双倍奖励的几率
	local dNianshouCount	--当前每日参加帮会打年兽活动人次提高
	local nNianshouDoubleOdds		--当前帮会打年兽活动给与双倍奖励的几率
	if (nWorkshopID ~= 0)then
		bOpen = TWS_IsOpen(nTongID, nWorkshopID) 
		bPause = TONG_GetPauseState(nTongID) 
		nCurLevel = TWS_GetLevel(nTongID, nWorkshopID) 
		nUseLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
		nOpenFund = wsGetOpenCost(nTongID, nType, nUseLevel) 
		nMaintainFund = wsGetMaintainCost(nTongID, nType, nUseLevel, bOpen)  
		if(nUseLevel > 0)then		
			nPrice = aLevelLingPaiPrice[nUseLevel]
			dTokenCount = format("%.2f", aLevelCoef[nUseLevel] / aLevelCoef[1])	
			nDoubleOdds = 160 - (nUseLevel - 1) * 10
			dDiziCount = format("%.2f", aLevelDiziCoef[nUseLevel] / aLevelDiziCoef[1])	
			nDiziDoubleOdds = floor(aLevelDiziDouble[nUseLevel] * 100)
			dNianshouCount = format("%.2f", aLevelNianshouCoef[nUseLevel] / aLevelNianshouCoef[1])	
			nNianshouDoubleOdds = floor(aLevelNianshouDouble[nUseLevel] * 100)
		else
			nPrice = "--"
			dTokenCount = "--"
			nDoubleOdds = "--"
			dDiziCount = "--"
			nDiziDoubleOdds = "--"
			dNianshouCount = "--"
			nNianshouDoubleOdds = "--"
		end
	else	--作坊未建立时只显示下一级信息
		nCurLevel = 0
		bOpen = 1
		nUseLevel = 0
	end
	--下级信息
	local nUpgradeCostFund, nNextMaintainFund, nNextPrice, nNextOpenFund, dNextTokenCount,nNextDoubleOdds,dNextDiziCount,nNextDiziDoubleOdds,dNextNianshouCount,nNextNianshouDoubleOdds
	if (nCurLevel < wsGetMaxLevel(nTongID, nType))then
		nUpgradeCostFund = wsGetUpgradeCostFund(nTongID, nType, nCurLevel)  --升级消耗
	else
		nUpgradeCostFund = "--"
	end
	if (nUseLevel < wsGetMaxLevel(nTongID, nType))then		
		nNextMaintainFund = wsGetMaintainCost(nTongID, nType, nUseLevel+1, bOpen)  --下级维护消耗
		nNextOpenFund = wsGetOpenCost(nTongID, nType, nUseLevel+1) 	--下级开启消耗
		nNextPrice = aLevelLingPaiPrice[nUseLevel + 1] --下级换取boss召唤符的建设基金
		dNextTokenCount = format("%.2f", aLevelCoef[nUseLevel + 1] / aLevelCoef[1]) --下级每日boss召唤符产出总量提高
		nNextDoubleOdds = 160 - nCurLevel * 10 --下级召唤出2个黄金Boss的几率
		dNextDiziCount = format("%.2f", aLevelDiziCoef[nUseLevel + 1] / aLevelDiziCoef[1])	
		nNextDiziDoubleOdds = format(aLevelDiziDouble[nUseLevel + 1] * 100)
		dNextNianshouCount = format("%.2f", aLevelNianshouCoef[nUseLevel + 1] / aLevelNianshouCoef[1])	
		nNextNianshouDoubleOdds = format(aLevelNianshouDouble[nUseLevel + 1] * 100)
	else		
		nNextMaintainFund = "--"
		nNextOpenFund = "--"
		nNextPrice = "--"
		dNextTokenCount = "--"
		nNextDoubleOdds = "--"
		dNextDiziCount = "--"
		nNextDiziDoubleOdds = "--"
		dNextNianshouCount = "--"
		nNextNianshouDoubleOdds = "--"
	end	
	if (nWorkshopID ~= 0)then
		local state 
		if bPause == 1 then state="<color=yellow>Tạm ngừng" elseif bOpen == 1 then state="<color=green>Khai mở" else state="<color=red>Đóng cửa" end
		local szMsg = "Trạng thái tác phường: "..state.."<color>\n"..
			"Đẳng cấp tác phường: <color=gold>"..nCurLevel.."<color>\n"..
			"Đẳng cấp sử dụng hiện tại: <color=gold>"..nUseLevel.."<color>\n"..
			--"Boss召唤符日产量上限提高：<color=gold>"..dTokenCount.."<color>倍\n"..	
			--"召唤符召出第2个Boss的几率：<color=gold>1/"..nDoubleOdds.."<color>\n"..		
			--"换取Boss召唤符所需建设基金：<color=gold>"..nPrice.."万<color>\n"..
			"Lượt người mỗi ngày có thể tham gia hoạt động tăng: <color=gold>"..dDiziCount.."<color> lần\n"..
			"Xác suất bang hội nhận được phần thưởng nhân đôi: <color=gold>"..nDiziDoubleOdds.."%<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=gold>"..nMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=gold>"..nOpenFund.." vạn<color>\n"..
			"Ngân sách kiến thiết để nâng cấp: <color=gold>"..nUpgradeCostFund.." vạn<color>\n"..
			"<color=green>Đẳng cấp sử dụng kế tiếp <color>\n"..
			--"<color=water>Boss召唤符日产量上限提高：<color=Violet>"..dNextTokenCount.."<color>倍\n"..
			--"召唤符召出第2个Boss的几率：<color=Violet>1/"..nNextDoubleOdds.."<color>\n"..	
			--"换取Boss召唤符所需建设基金：<color=Violet>"..nNextPrice.."万<color>\n"..
			"<color=water>Lượt người mỗi ngày có thể tham gia hoạt động tăng: <color=Violet>"..dNextDiziCount.."<color> lần\n"..
			"Xác suất hoạt động bang hội nhận được phần thưởng nhân đôi: <color=Violet>"..nNextDiziDoubleOdds.."%<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=Violet>"..nNextMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=Violet>"..nNextOpenFund.." vạn<color>\n"

		return szMsg
	else
		local szMsg = "Trạng thái tác phường: <color=water>Chưa thành lập<color>\n"..
			"Ngân sách kiến thết cần để xây dựng: <color=gold>"..nUpgradeCostFund.." vạn<color>\n"..
			"<color=green>Đẳng cấp kế tiếp <color>\n"..
			--"<color=water>Boss召唤符日产量上限提高：<color=Violet>"..dNextTokenCount.."<color>倍\n"..
			--"召唤符召出第2个Boss的几率：<color=Violet>1/"..nNextDoubleOdds.."<color>\n"..
			--"换取Boss召唤符所需建设基金：<color=Violet>"..nNextPrice.."万<color>\n"..
			"<color=water>Lượt người mỗi ngày có thể tham gia hoạt động tăng: <color=Violet>"..dNextDiziCount.."<color> lần\n"..
			"Xác suất hoạt động bang hội nhận được phần thưởng nhân đôi: <color=Violet>"..nNextDiziDoubleOdds.."%<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=Violet>"..nNextMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=Violet>"..nNextOpenFund.." vạn<color>\n"
		return szMsg
	end
end
----------------------------------------------
end