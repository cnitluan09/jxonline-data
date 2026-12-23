Include("\\script\\tong\\workshop\\workshop_head.lua");

if (MODEL_GAMESERVER == 1) then --如果是GameServer
-- 读入随机任务头文件
Include("\\script\\task\\system\\task_main.lua");
Include([[\script\tong\workshop\tongcolltask.lua]]);
end

aLevelCoef = {}

aLevelRenWuPrice = {}
function LoadLevelData()
	local b1 = TabFile_Load("\\settings\\tong\\workshop\\tianyi_level_data.txt", "tianyiLevelData")
	if b1~=1 then
		print("Đọc tệp config Thiên ý phường thất bại!")
		return
	end
	local nRowCount = TabFile_GetRowCount("tianyiLevelData")
	for y = 2, nRowCount do
		local nLevel = tonumber(TabFile_GetCell("tianyiLevelData", y, "LEVEL"))
		aLevelCoef[nLevel] = tonumber(TabFile_GetCell("tianyiLevelData", y, "OUTPUT_COEF"))
		aLevelRenWuPrice[nLevel] = tonumber(TabFile_GetCell("tianyiLevelData", y, "PRICE"))
	end
	--TabFile_UnLoad("tianyiLevelData")
end
LoadLevelData()

if MODEL_GAMESERVER == 1 or MODEL_RELAY == 1 then
--------------------如果非客户端---------------------------
function ws_main(nTongID, nWorkshopID)
	if SVR_CheckUse(nTongID, nWorkshopID, "Tổng quản Thiên ý phường") ~= 1 then
		return 0
	end
	Say("<#>Tổng Quản Thiên ý Phường:  Tế ngộ di thiên ý, Mệnh đồ tự bả ác, thế ký , thế ký!", 3, 
		"Nhận nhiệm vụ ngẫu nhiên/#use_g_1_ok".."("..nTongID..","..nWorkshopID..")",
		"Lệnh bài nhiệm vụ đặc biệt/#use_g_1_ok22".."("..nTongID..","..nWorkshopID..")",
		"Không cần đâu/cancel");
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
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if nLevel < 1 then
		return 0
	end
	local nHongbaoLeft = TWS_GetDayOutput(nTongID, nWorkshopID);
	if (TWS_IsOpen(nTongID, nWorkshopID) ~= 1 or nHongbaoLeft < 100) then
		return 0
	end
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, -100);
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_WSCONSUME, aLevelRenWuPrice[1])
	return 1;
end

function USE_G_1(nTongID, nWorkshopID)
	ws_main(nTongID, nWorkshopID)
end

function use_g_1_ok(nTongID, nWorkshopID)
	local nTime = tonumber(GetLocalDate("%H%M"))
	if (nTime >= 1230 and nTime <= 2200) then
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	_dbgMsg("Số lần nhận còn lại * 100: "..TWS_GetDayOutput(nTongID, nWorkshopID))
	if (TWS_GetDayOutput(nTongID, nWorkshopID) < 100) then
		Say("<#>Tổng Quản Thiên ý Phường:  Nhiệm vụ ngẫu nhiên hôm nãy đã kết thúc, hôm sau lại đến vậy!", 0)
		return 0;
			end
			Say("<#>Sử dụng <color=yellow>"..aLevelRenWuPrice[nLevel].."<color> điểm cống hiến đổi lấy 1 lệnh bài ngẫu nhiên, ngươi đồng ý không?", 2,
			"ta muốn đổi/#use_g_1_ok21".."("..nTongID..","..nWorkshopID..")",
			"Hủy bỏ /cancel")
	else
		Talk(1,"","Thời gian nhận vật phẩm là từ 12h30 đến 22h hằng ngày !")
			return
	end
	Say("<#>Ngươi phải tốn phí <color=yellow>"..aLevelRenWuPrice[nLevel].."<color>Nhấn điểm cống hiến nhận được nhiệm vu lệnh bài ngẫu nhiên, đồng ý không?", 2,
		"ta muốn đổi/#use_g_1_ok21".."("..nTongID..","..nWorkshopID..")",
		"Hủy bỏ /cancel")
end

function use_g_1_ok22(nTongID, nWorkshopID)--领取特殊任务令牌
	nLevel = TWS_GetUseLevel(nTongID, nWorkshopID);
	if (nLevel < 4) then
		Say("Tổng quản Thiên ý phường: Đẳng cấp Thiên ý phường đạt cấp <color=yellow>4<color> mới có thể chế tạo lệnh bài nhiệm vụ đặc biệt. Ngươi muốn làm gì?", 2, "Tìm hiểu lệnh bài nhiệm vụ đặc biệt/tong_tylp_aobut", "Rời khỏi/cancel");
		return
	end;
	Say("Tổng quản Thiên ý phường: Gần đây ta có một số nhiệm vụ đặc biệt cần giải quyết, không những giúp ngươi nâng cao kinh nghiệm, mà còn giảm được PK, ngươi muốn thử xem không?", 7, 
	"Tìm hiểu Lệnh bài nhiệm vụ đặc biệt/tong_tylp_aobut", 
	"Đổi lệnh bài nhiệm vụ đặc biệt/#tong_tylp_tobuy("..nLevel..")",
	"Xem tiến độ nhiệm vụ lệnh bài/tong_tylp_knowabout",
	"Ta muốn đổi nhiệm vụ/tong_tylp_turn",
	"Ta nhận được đủ Thư tiến cử rồi/tong_tylp_award",
	"Hủy bỏ nhiệm vụ/tong_tylp_giveup",
	"Ta muốn rời khỏi!/cancel");
end;

function tong_tylp_turn()
	local nLPLvl = get_lp_lvl();
	if (0 == nLPLvl) then
		Say("Ngươi chưa nhận nhiệm vụ lệnh bài.", 0);
		return
	end;
	
	local nLevel, nWorkshopIdx, nCount, nContri, nConLimit, nMax;
	nContri = GetContribution();
	nConLimit = tab_buyLingPai_gxd[nLPLvl] / 10;
	if (nContri < nConLimit) then
		Say("Đổi 1 Lệnh bài nhiệm vụ <color=yellow>cấp "..nLPLvl.."<color> cần <color=yellow> "..nConLimit.." điểm <color>cống hiến (giá lệnh bài chỉ bằng 10% giá ban đầu), điểm cống hiến của ngươi không đủ.", 0);
		return
	end;
	rwlp_cleartask()	--清除任务变量；
	for i = 1, 10 do
		nLevel = 1;
		nWorkshopIdx = random(1, 7); -- 随机一个作坊
		
		if (nLPLvl == 1) then
			nLevel = random(1, 3);
		elseif (nLPLvl == 2) then
			nLevel = random(4, 6);
		elseif (nLPLvl == 3) then
			nLevel = random(7, 8);
		end;
		
		nCount = random(1, 9);
		nMax = get_workshop_count(nWorkshopIdx, nLevel);
		if (nCount > nMax) then
			nCount = nMax;
		end;
		if (nCount > 0) then
			break
		end;
	end;
	AddContribution(-1 * nConLimit);
	Msg2Player("Sử dụng <color=yellow>"..nConLimit.." điểm <color> cống hiến đổi lấy 1 lệnh bài nhiệm vụ cấp <color=yellow>"..nLPLvl..".");
	nt_SetTask(TASK_LP_ZONGGUANIDX, nWorkshopIdx);
	nt_SetTask(TASK_LP_ZONGGUANLEVEL, nLevel);
	nt_SetTask(TASK_LP_COUNT, nCount);
	Say("Sử dụng <color=yellow>"..nConLimit.." điểm <color> cống hiến đổi lấy 1 lệnh bài nhiệm vụ cấp <color=yellow>"..nLPLvl.."cấp-<color>Nhiệm vụ lệnh bài. <color=yellow>"..tab_Workshop[nWorkshopIdx].."Phường tổng quản<color> dạo này tinh thần không được tốt, muốn lên kinh ứng thí nhưng cần phải thu thập đủ Thư tiến cử của các danh sỹ nơi đây. Phiền ngươi đi tìm giúp <color=yellow>"..nCount.." vị Phường tổng quản cấp "..nLevel.."<color>Cấp trở lên không cùng bang hội <color=yellow>"..tab_Workshop[nWorkshopIdx].."<color>,để nhận thư tiến cử của họ.", 1, "Được, ta sẽ cố gắng./cancel")
end;

function get_lp_lvl()
	if (GetTask(TASK_LP_COUNT) == 0) then	--如果没有帮会特殊令牌任务
		return 0;
	end;
	local nLPLvl = ceil(GetTask(TASK_LP_ZONGGUANLEVEL) / 3);
	if (nLPLvl > 3) then
		nLPLvl = 3;
	elseif (nLPLvl < 1) then
		nLPLvl = 1;
	end;
	return nLPLvl;
end;

function tong_tylp_giveup()	--取消任务
	if (GetTask(TASK_LP_COUNT) == 0) then
		Say("Tổng quản Thiên ý phường: Ngươi không có nhiệm vụ gì thì sao mà hủy bỏ được chứ?", 0)
		return
	end;
	nt_SetTask(TASK_LP_COUNT, 0);
	rwlp_cleartask()	--清除任务变量；
	Msg2Player("Tổng quản Thiên ý phường: Ngươi đã hủy bỏ nhiệm vụ <color=yellow>Lệnh bài nhiệm vụ<color>.")
end;

function tong_tylp_tobuy(nLevel)--购买任务令牌
	if (1 == TONG_GetPauseState(nTongID, nWorkshopID)) then
		Say("Tổng quản Thiên ý phường: Thật đáng tiếc, Tác phường đang tạm ngưng hoạt động. Bang hội cần phải nạp tiền vào ngân sách chiến bị cho đủ số bảo trì hàng tuần, và sau 12h đêm thì Tác phường mới có thể hoạt động trở lại.", 0);
		Msg2Player("Tác phường đã tạm ngừng hoạt động, không thể nhận bang vật.");
		return
	end;
	
	local tab_selete = {};
	--Điều chỉnh nhiệm vụ rữa pk - Modified by DinhHQ - 20110810
--	tinsert(tab_selete, "Đổi lệnh bài cấp 1/#tong_tylp_buy( 1 )");
--	if (nLevel >= 7) then
--		tinsert(tab_selete, "Đổi lệnh bài cấp 2/#tong_tylp_buy( 2 )")
--	end
	if (nLevel >= 9) then
		tinsert(tab_selete, "Đổi lệnh bài cấp 3/#tong_tylp_buy( 3 )")
	end
	
	tinsert(tab_selete, "Ta muốn rời khỏi!/cancel");
	Say("Tổng quản Thiên ý phường: Lệnh bài chia thành các mức độ từ 1 đến 3, lệnh bài cấp 1 cần 100 điểm cống hiến, sau khi hoàn thành sẽ nhận được 30 vạn điểm kinh nghiệm và giảm đi 2 PK; Lệnh bài cấp 2 cần 150 điểm cống hiến, sau khi hoàn thành sẽ nhận được 40 vạn điểm kinh nghiệm và giảm đi 5 PK; Lệnh bài cấp 3 cần 200 điểm cống hiến, sau khi hoàn thành sẽ nhận được 60 vạn điểm kinh nghiệm và giảm đi 10 PK. Ngươi đồng ý đổi không?", getn(tab_selete), tab_selete);
end;

function tong_tylp_knowabout()
	if (GetTask(TASK_LP_COUNT) == 0) then	--如果没有帮会特殊令牌任务
		Say("Ngươi chưa nhận nhiệm vụ lệnh bài.", 0);
		return
	end;
	local nNeedCount = GetTask(TASK_LP_COUNT);
	local nGetCount = rwlp_getjuanshucount();
	if (nGetCount >= nNeedCount and nGetCount > 0) then
		Say("Thư tiến cử đã nhận đủ rồi, hãy mau đi tìm Tổng quản Thiên ý phường đi.", 0);
	end;
	Say("Hãy đến gặp các Phường tổng quản khác nhau <color=yellow>"..tab_Workshop[GetTask(TASK_LP_ZONGGUANIDX)].."<color> để thu thập đủ <color=yellow>"..nNeedCount.." bức <color>Thư tiến cử, ngươi chỉ có<color=yellow> "..nGetCount.." bức<color> mà thôi, hãy nỗ lực hơn!", 0);
end;

tab_buyLingPai_gxd = {100, 150, 200};
function tong_tylp_buy(nLPLvl1)--购买令牌实体
	local nLPLvl = tonumber(nLPLvl1);
	local nAttr = GetContribution();
	if (nAttr < tab_buyLingPai_gxd[nLPLvl]) then
		Say("Tổng quản Thiên ý phường: Thật đáng tiếc, điểm cống hiến không đủ <color=yellow>"..tab_buyLingPai_gxd[nLPLvl].."<color>,Không thể mua vật phẩm này, xin hãy nổ lực lấy điểm cống hiến.", 0);
		Msg2Player("Điểm cống hiến cá nhân không đủ, không thể đổi lấy bang vật.");
		return
	end;
	
	if CalcFreeItemCellCount() < 2 then
		Talk(1, "", "Hành trang phải có hai ô trống.");
		return 
	end
	
	AddContribution(-tab_buyLingPai_gxd[nLPLvl]);
	
	_, nTongID = GetTongName();
	local nWorkshopID = TWS_GetFirstWorkshop(nTongID, 5);
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, -(tab_buyLingPai_gxd[nLPLvl]));
	
	nGoodIdx = 1101 + nLPLvl;
	--AddItem();
	local nRandomItemIndex = AddItem(6, 1, nGoodIdx, 0, 1, 0, 0);	--物品的id待定
	SetSpecItemParam(nRandomItemIndex, 1, nLPLvl);	--将令牌等级记录
	SyncItem(nRandomItemIndex); -- 同步物品魔法属性
	
	Msg2Player("Bạn tiêu tốn "..tostring(tab_buyLingPai_gxd[nLPLvl]).." điểm cống hiến!");
	Msg2Player("<color=green>Bạn nhận được 1 lệnh bài cấp "..nLPLvl.."!<color>");
end;

tab_LPAward = {[1] = {300000, 2}, [2] = {400000, 5}, [3] = {600000, 10}}
function tong_tylp_award()
	if (GetTask(TASK_LP_COUNT) == 0) then	--如果没有帮会特殊令牌任务
		Say("Ngươi chưa nhận nhiệm vụ lệnh bài.", 0);
		return
	end;
	
	local nGetCount = rwlp_getjuanshucount();
	local nGoalCount = GetTask(TASK_LP_COUNT);
	local nLPLvl = get_lp_lvl();
	local nPK = GetPK();
	local nDate = GetLocalDate("%m%d");
	local nday, nmon = mod(nDate, 100), floor(nDate / 100);
	local nTsk_Times = GetTask(TASK_LP_TIMESLIMIT);
	local ncurday, ncurmon, ncuttimes = GetByte(nTsk_Times, 2), GetByte(nTsk_Times, 3), GetByte(nTsk_Times, 1);
	
	if (nPK == 0) then
		Say("Hiện tại bạn không có PK, không thể hoàn thành nhiệm vụ này được.", 0);
		return 0;
	end
	
	if (nday ~= ncurday or nmon ~= ncurmon) then
		ncurday = nday;
		ncurmon = nmon;
		ncuttimes = 0;
		nTsk_Times = SetByte(nTsk_Times, 2, ncurday);
		nTsk_Times = SetByte(nTsk_Times, 3, ncurmon);
		nTsk_Times = SetByte(nTsk_Times, 1, ncuttimes);
		SetTask(TASK_LP_TIMESLIMIT, nTsk_Times);
	end
	
	if (ncuttimes >= DAILY_MAX_TIMES) then
		Say(format("Hôm nay bạn thực hiện nhiệm vụ này %d lần rồi, ngày mai hãy quay lại nhé.", DAILY_MAX_TIMES), 0);
		return 0;
	end
	
	if (nGetCount >= nGoalCount and nGetCount > 0) then
		ncuttimes = ncuttimes + 1;
		nTsk_Times = SetByte(nTsk_Times, 1, ncuttimes);
		SetTask(TASK_LP_TIMESLIMIT, nTsk_Times);
		
		Say("Tổng quản Thiên ý phường: Ngươi hãy còn trẻ, để ta xem tình trạng PK của ngươi thế nào, ha ha!", 0);
		--清空任务变量
		AddOwnExp(tab_LPAward[nLPLvl][1]);
		Msg2Player("Bạn nhận được <color=yellow>"..tab_LPAward[nLPLvl][1].."<color> Phần thưởng điểm kinh nghiệm.");
--		local nDecCount = tab_LPAward[nLPLvl][2];
		local nDecCount = PER_ASSIGNMENT_PK  
		if (nDecCount > nPK) then
			nDecCount = nPK;
		end;
		if (nDecCount > 0) then
			--Điều chỉnh nhiệm vụ rữa pk - Modified by DinhHQ - 20110810
			if (ncuttimes < 3) then
				SetPK(nPK - nDecCount);
				Msg2Player("PK đã giảm <color=yellow>"..nDecCount.."<color> điểm.");
			end			
		else
			Msg2Player("PK đã giảm xuống còn <color=yellow>0<color>.");
		end;
		rwlp_cleartask()	--清除任务变量；
	else
		Say("Tổng quản Thiên ý phường: Ngươi phải tìm được <color=yellow>"..nGoalCount.."<color>Bức thư tiến cử mới được, hiện tại đã tìm được <color=yellow>"..nGetCount.."<color>cái", 0);
	end;
end;

function tong_tylp_aobut()--关于特殊令牌
	Say("Tổng quản Thiên ý phường: Nhiệm vụ lệnh bài yêu cầu phải tìm được một số bang hội mà Tác Phường thỏa mãn điều kiện, nói chuyện với Phường tổng quản của họ, họ sẽ giao Thư tiến cử cho ngươi. Chỉ cần thu thập đủ số lượng thư yêu cầu đem về cho ta thì có thể hoàn thành nhiệm vụ.", 0);
end;

function use_g_1_ok21(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if (GetContribution() < aLevelRenWuPrice[nLevel]) then
		Say("<#>Tổng Quản Thiên ý Phường:  xin lượng thứ, điểm cống hiến của ngươi chưa đủ!", 0)
		return
	end
	if (GetTaskTemp(196) ~= 0)then
		Say("<#>Tổng Quản Thiên ý Phường: thứ mà ngươi cần vẫn chưa có, xin hãy đội một lát nhé!", 0)
		return
	end
	
	if CalcFreeItemCellCount() < 2 then
		Talk(1, "", "Hành trang phải có hai ô trống.");
		return 
	end
	
	SetTaskTemp(196, 1)
	TWS_ApplyUse(nTongID, nWorkshopID);
end

function USE_G_2(nTongID, nWorkshopID)
	SetTaskTemp(196, 0)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID);
	if (GetContribution() < aLevelRenWuPrice[nLevel]) then
		return
	end
	
	local nRandomTaskID = createRandomTask();
	local nRandomItemIndex = 0;
	
	if nRandomTaskID~=nil and nRandomTaskID~=0 then
		
		AddContribution(-aLevelRenWuPrice[nLevel]);
		
		Msg2Player("Bạn tiêu tốn "..tostring(aLevelRenWuPrice[nLevel]).." điểm cống hiến!");
		
		nRandomItemIndex = AddItem(6, 2, 1020, 0, 1, 0, 0);
		SetItemMagicLevel(nRandomItemIndex, 1, nRandomTaskID);
		
		-- 同步物品魔法属性
		SyncItem(nRandomItemIndex);		
				
		Msg2Player("<color=green>Ngươi đã nhận được 1 lệnh bài nhiệm vụ ngẫu nhiên! <color>");
	end;
end

function cancel()
end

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
	local nPrice  --当前换取任务令牌的贡献度
	local dTokenCount	--当前每日任务令牌产出总量提高
	if (nWorkshopID ~= 0)then
		bOpen = TWS_IsOpen(nTongID, nWorkshopID) 
		bPause = TONG_GetPauseState(nTongID) 
		nCurLevel = TWS_GetLevel(nTongID, nWorkshopID) 
		nUseLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
		nOpenFund = wsGetOpenCost(nTongID, nType, nUseLevel) 
		nMaintainFund = wsGetMaintainCost(nTongID, nType, nUseLevel, bOpen)  
		if(nUseLevel > 0)then
			nPrice = aLevelRenWuPrice[nUseLevel]
			dTokenCount = format("%.2f", aLevelCoef[nUseLevel] / aLevelCoef[1])	
		else
			nPrice = "--"
			dTokenCount = "--"	
		end
	else	--作坊未建立时只显示下一级信息
		nCurLevel = 0
		bOpen = 1
		nUseLevel = 0
	end
	--下级信息
	local nUpgradeCostFund, nNextMaintainFund, nNextPrice, nNextOpenFund, dNextTokenCount
	if (nCurLevel < wsGetMaxLevel(nTongID, nType))then
		nUpgradeCostFund = wsGetUpgradeCostFund(nTongID, nType, nCurLevel)  --升级消耗
	else
		nUpgradeCostFund = "--"
	end	
	if (nUseLevel < wsGetMaxLevel(nTongID, nType))then
		nNextMaintainFund = wsGetMaintainCost(nTongID, nType, nUseLevel+1, bOpen)  --下级维护消耗
		nNextOpenFund = wsGetOpenCost(nTongID, nType, nUseLevel+1) 	--下级开启消耗
		nNextPrice = aLevelRenWuPrice[nUseLevel + 1] --下级换取任务令牌的贡献度
		dNextTokenCount = format("%.2f", aLevelCoef[nUseLevel + 1] / aLevelCoef[1]) --下级每日任务令牌产出总量提高
	else
		nNextMaintainFund = "--"
		nNextOpenFund = "--"
		nNextPrice = "--"
		dNextTokenCount = "--"
	end
	if (nWorkshopID ~= 0)then
		local state 
		if bPause == 1 then state="<color=yellow>Dừng" elseif bOpen == 1 then state="<color=green>mở " else state="<color=red>Đóng" end
		local szMsg = "Trạng thái tác phường: "..state.."<color>\n"..
			"Đẳng cấp tác phường: <color=gold>"..nCurLevel.."<color>Cấp\n"..
			"Đẳng cấp sử dụng hiện tại: <color=gold>"..nUseLevel.."<color>Cấp\n"..
			"Số lượng lệnh bài nhiệm vụ hàng ngày tăng lên: <color=gold>"..dTokenCount.."<color>Lần\n"..		
			"Điểm cống hiến cần để đổi lệnh bài nhiệm vụ: <color=gold>"..nPrice.."<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=gold>"..nMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=gold>"..nOpenFund.." vạn<color>\n"..
			"Ngân sách kiến thiết để nâng cấp: <color=gold>"..nUpgradeCostFund.." vạn<color>\n"..
			"<color=green>Sử dụng đẳng cấp tiếp theo <color>\n"..
			"<color=water>Nâng cao lệnh bài nhiệm vụ hằng ngày số lượng sinh ra đạt giới hạn: <color=Violet>"..dNextTokenCount.."<color>Lần\n"..	
			"Điểm cống hiến cần để đổi lệnh bài nhiệm vụ: <color=Violet>"..nNextPrice.."<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=Violet>"..nNextMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=Violet>"..nNextOpenFund.." vạn<color>\n"
		return szMsg
	else
		local szMsg = "Trạng thái tác phường: <color=water>Chưa thành lập<color>\n"..
			"Ngân sách kiến thết cần để xây dựng: <color=gold>"..nUpgradeCostFund.." vạn<color>\n"..
			"<color=green>Đẳng cấp tiếp theo<color>\n"..
			"<color=water>Nâng cao lệnh bài nhiệm vụ hằng ngày số lượng sinh ra đạt giới hạn: <color=Violet>"..dNextTokenCount.."<color>Lần\n"..	
			"Điểm cống hiến cần để đổi lệnh bài nhiệm vụ: <color=Violet>"..nNextPrice.."<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=Violet>"..nNextMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=Violet>"..nNextOpenFund.." vạn<color>\n"
		return szMsg
	end
end

end