Include("\\script\\tong\\workshop\\workshop_head.lua")

IncludeLib("SETTING")
Include("\\script\\lib\\log.lua")

TASKID_GET_TIME = 2347
aLevelTime = {}
aLevelOutputCoef = {}
aLevelCost= {}
function LoadLevelData()
	local b1 = TabFile_Load("\\settings\\tong\\workshop\\shilian_level_data.txt", "shilianLevelData")
	if b1~=1 then
		print("Đọc tệp config thí luyện phường thất bại!")
		return
	end
	local nRowCount = TabFile_GetRowCount("shilianLevelData")
	for y = 2, nRowCount do
		local nLevel = tonumber(TabFile_GetCell("shilianLevelData", y, "LEVEL"))
		aLevelTime[nLevel] = tonumber(TabFile_GetCell("shilianLevelData", y, "TIME"))
		aLevelOutputCoef[nLevel] = tonumber(TabFile_GetCell("shilianLevelData", y, "OUTPUT_COEF"))	
		aLevelCost[nLevel] = tonumber(TabFile_GetCell("shilianLevelData", y, "COST"))
	end
	--TabFile_UnLoad("shilianLevelData")
end
LoadLevelData()

if MODEL_GAMESERVER == 1 or MODEL_RELAY == 1 then
--------------------如果非客户端---------------------------
	if MODEL_GAMESERVER == 1 then		--只有GAMESERVER 才有的
		Include("\\script\\item\\techan_dahuandan.lua");
	end;

function ws_main(nTongID, nWorkshopID)
	if SVR_CheckUse(nTongID, nWorkshopID, "Tổng quản Thí luyện phường") ~= 1 then
		return 0
	end
	local aryszContent = {
		"Ta muốn nhận Tu thân hoàn/#use_g_1_ok".."("..nTongID..","..nWorkshopID..")",
		"Nhận được Mộc nhân/#use_xiulianmuren("..nTongID..","..nWorkshopID..")",
	}
	-- 越南版取消大还丹
	if (GetProductRegion() == "cn") then
		tinsert(aryszContent,"Nhận được Đại hoàn đơn/#use_dahuandan("..nTongID..","..nWorkshopID..")");
	end;
	
	tinsert(aryszContent,"Lần sau vậy/cancel");
	
	Say("<#>Tổng quản Thí luyện phường: Muốn trở thành một đại hiệp oai trấn võ lâm, cần phải kiên tâm bền chí, không ngại nguy hiểm xông pha trận mạc, mới có thể đạt được thành tựu hơn người!", getn(aryszContent), aryszContent)
	return 1;
end

function use_g_1_ok(nTongID, nWorkshopID)
	if (GetTask(TASKID_GET_TIME) == TONG_GetDay(nTongID))then
		Say("<#>Tổng quản Thí luyện phường: Hôm nay ngươi đã nhận rồi, ngày mai hãy đến!", 0)
		return 0;		
	end
	_dbgMsg("Số lần nhận còn lại * 100: "..TWS_GetDayOutput(nTongID, nWorkshopID))
	if (TWS_GetDayOutput(nTongID, nWorkshopID) < 100) then
		Say("<#>Tổng quản Thí luyện phường: Hôm nay Tu thân hoàn đã luyện thành rồi, ngày mai hãy đến tìm ta!", 0)
		return 0;
	end
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	Say("<#>Tổng quản Lễ phẩm phường: Cần sử dụng <color=yellow>"..aLevelCost[nLevel].."<color> điểm cống hiến, Tu Luyện Hoàn có thể giúp nhân đôi kinh nghiệm trong 30 phút.", 2, 
		"Được. /#use_g_1_ok2".."("..nTongID..","..nWorkshopID..")", "Không muốn/cancel");
--	if (GetNpcExpRate() > 100) then
--		Say("<#>试炼坊总管：对不起，双倍经验期间不能使用试炼坊。", 0)
--		return
--	end
end

function use_g_1_ok2(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if (GetContribution() < aLevelCost[nLevel]) then
		Say("<#>Tổng quản Thí luyện phường: Không được rồi, điểm cống hiến của ngươi không đủ!", 0)
		return
	end
	if (GetTaskTemp(196) ~= 0)then
		Say("<#>Tổng quản Thí luyện phường: Vật phẩm ngươi cần vẫn chưa có, hãy tiếp tục chờ đợi!", 0)
		return
	end
	
	if CalcFreeItemCellCount() < floor(aLevelTime[nLevel] * 2) then
		Talk(1, "", format("Để bảo đảm an toàn tài sản, xin mời để trống %d ô.", floor(aLevelTime[nLevel] * 2)));
		return 
	end
	
	SetTaskTemp(196, 1)
	TWS_ApplyUse(nTongID, nWorkshopID);	
end

--------------------------------------------------
--/////////////////////////
--修炼木人
--
--/////////////////////////
VALUE_MUREN_CONTRIBUTION = 100
function use_xiulianmuren(nTongID, nWorkshopID)
	local nTime = tonumber(GetLocalDate("%H%M"))
	if (nTime >= 1230 and nTime <= 2200) then
			Say("<#>Tổng quản Thí luyện phường: Cách luyện công nhanh chóng nhất dĩ nhiên là thực chiến, nhưng tìm một người để cùng nhau luyện tập thật không phải dễ dàng, vì thế ta đã sáng tạo ra một loại mộc nhân, có thể giúp ngươi luyện công bất cứ khi nào, chỉ cần nhấp chuột phải sử dụng thì sẽ gọi ra một mộc nhân để giúp ngươi luyện công, đánh bại nó thì sẽ nhận được rất nhiều điểm kinh nghiệm, mộc nhân cấp càng cao thì điểm kinh nghiệm sẽ càng nhiều. Ngươi có thể sử dụng <color=yellow>"..VALUE_MUREN_CONTRIBUTION.."<color> điểm cống hiến để đổi, có đồng ý không?", 3,
			"Đổi 1 mộc nhân/#sl_sure2muren("..nTongID..","..nWorkshopID..")",
			"Mộc nhân là gì?/sl_helpmuren",
			"Không cần đâu/cancel")
	else
			Talk(1,"","Thời gian nhận vật phẩm là từ 12h30 đến 22h hằng ngày !")
			return
	end
	
end

function sl_helpmuren()
	Say("<#>Tổng quản Thí luyện phường: Sử dụng mộc nhân sẽ gọi ra một NPC Mộc Nhân, đánh bại nó ngươi sẽ nhận được 1 triệu điểm kinh nghiệm. Đẳng cấp Thí luyện phường càng cao thì sẽ gọi ra Mộc Nhân cấp càng cao, và điểm kinh nghiệm nhận được sẽ càng nhiều (cấp 6: 105 vạn; cấp 7: 110 vạn; cấp 8: 115 vạn; cấp 9: 120 vạn; cấp 10: 130 vạn). Cần lưu ý là bản thân đánh bại nó mới có thể nhận được kinh nghiệm, người khác đánh bại thì không được gì.", 0)
end

function sl_sure2muren(nTongID, nWorkshopID)
	local bPause = TONG_GetPauseState(nTongID)
	if (bPause == 1) then
		Say("<#>Tổng quản Thí luyện phường: Thật đáng tiếc, Thí luyện phường đang tạm ngừng hoạt động. Bang hội cần phải nạp tiền vào ngân sách chiến bị cho đủ số bảo trì hàng tuần, và sau 12h đêm thì Tác phường mới có thể hoạt động trở lại.", 0)
		Msg2Player("Tác phường đang tạm ngừng hoạt động.")
		return
	end
	
	local szTongName , nTongID = GetTongName()
	if (nTongID == 0) then
		Say("<#>Tổng quản Thí luyện phường: Ngươi chưa gia nhập bang, tìm đến ta có việc gì?", 0)
		return 
	end
	local nUseLevel = TWS_GetUseLevel(nTongID, nWorkshopID)	--获得使用等级
	if (nUseLevel < 5) then
		Say("<#>Tổng quản Thí luyện phường: Thật đáng tiếc, đẳng cấp sử dụng của Thí luyện phường chưa đạt cấp 5, không thể nhận bang vật.", 0)
		Msg2Player("Đẳng cấp sử dụng tác phường chưa đủ cấp 5, không thể sử dụng chức năng này.")
		return
	end
	
	if (TWS_GetDayOutput(nTongID, nWorkshopID) < (VALUE_MUREN_CONTRIBUTION )) then
		Say("<#>Tổng quản Thí luyện phường: Hôm nay Mộc Nhân đã phân phát hết rồi, ngày mai hãy đến vậy!", 0)
		return
	end
	
	if (GetContribution() < VALUE_MUREN_CONTRIBUTION or AddContribution(-VALUE_MUREN_CONTRIBUTION) ~= 1)then
		Say("<#>Tổng quản Thí luyện phường: Không được rồi, điểm cống hiến không đủ <color=yellow>"..VALUE_MUREN_CONTRIBUTION.."<color> điểm, không thể đổi lấy bang vật.", 0)
		Msg2Player("Điểm cống hiến cá nhân không đủ, không thể sử dụng chức năng này.")
		return 
	end
	
	if CalcFreeItemCellCount() < 2 then
		Talk(1, "", "Hành trang phải có hai ô trống.");
		return 
	end
	
	
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, -(VALUE_MUREN_CONTRIBUTION ))
	
	local nItemIndex = AddItem(6,1,1085,1,1,0)
	SetSpecItemParam(nItemIndex, 1, nTongID)
	SetSpecItemParam(nItemIndex, 2, nUseLevel)
	SyncItem(nItemIndex)
	Msg2Player("Đổi thành công 1 Mộc Nhân.")
	Say("<#>Tổng quản Thí luyện phường: Ngươi đã đổi được 1 Mộc nhân.", 0)
	tbLog:PlayerActionLog("TinhNangKey","NhanLenhBaiMocNhan")
end

--////////////////////
--大还丹
--
--////////////////////

VALUE_HUANDAN_CONTRIBUTION = 30
tbHUANDAN_ADDEXP = {
[4] = 1.25,
[5] = 1.3,
[6] = 1.35,
[7] = 1.4,
[8] = 1.45,
[9] = 1.5,
[10] = 1.6,
}
TASKID_TECHAN_HUANDAN_EXP = 1741	--大还丹每次给与经验值
TASKID_TECHAN_HUANDAN_TIME = 1742	--大还丹剩余使用时间
function use_dahuandan(nTongID, nWorkshopID)
	local nResttime = GetTask(TASKID_TECHAN_HUANDAN_TIME)
	local nExtpre = GetTask(TASKID_TECHAN_HUANDAN_EXP)
	if (nResttime == 0 and nExtpre ~= 0) then
		SetTask(TASKID_TECHAN_HUANDAN_EXP, 0)
	end
	local szMsg = ""
	if (nResttime ~= 0) then
		local nRestH, nRestM = GetMinAndSec(nResttime)
		szMsg = "Đại hoàn đơn của ngươi hiện tại còn có thể sử dụng trong <color=yellow>"..nRestH.."<color> giờ <color=yellow>"..nRestM.."<color> phút."
	end
	Say("<#>Tổng quản Thí luyện phường: Loại đơn dược hiếm có này có thể giúp ngươi ủy thác rời mạng nhận được kinh nghiệm nhiều hơn. Đổi 1 viên Đại hoàn đơn sẽ tiêu hao 30 điểm cống hiến, có thể sử dụng trong 6 giờ."..szMsg, 3,
	"<#>Mua 1 viên Đại hoàn đơn/#sl_sure2dahuandan("..nTongID..","..nWorkshopID..")",
	"<#>Đại hoàn đơn là gì/sl_helpdahuandan",
	"<#>Ta không dùng đến/cancel")
end

function sl_helpdahuandan()
	Say("Tổng quản Thí luyện phường: Đại hoàn đơn có thể giúp ngươi ủy thác rời mạng nhận được nhiều điểm kinh nghiệm hơn, nhưng cũng không tăng được thời gian ủy thác, đồng thời chỉ sử dụng với ủy thác rời mạng. Đẳng cấp của Thí luyện phường càng cao thì sẽ mua được loại Đại hoàn đơn tăng kinh nghiệm càng nhiều (cấp 4: 1.25 lần; cấp 5: 1.3 lần; cấp 6: 1.35 lần; cấp 7: 1.4 lần; cấp 8: 1.45 lần; cấp 9: 1.6 lần; cấp 10: 1.6 lần).", 0)
end

function sl_sure2dahuandan(nTongID, nWorkshopID)
	local bPause = TONG_GetPauseState(nTongID)
	if (bPause == 1) then
		Say("<#>Tổng quản Thí luyện phường: Thật đáng tiếc, Thí luyện phường đang tạm ngừng hoạt động. Bang hội cần phải nạp tiền vào ngân sách chiến bị cho đủ số bảo trì hàng tuần, và sau 12h đêm thì Tác phường mới có thể hoạt động trở lại.", 0)
		Msg2Player("Tác phường đang tạm ngừng hoạt động.")
		return
	end
	local szTongName , nTongID = GetTongName()
	if (nTongID == 0) then
		Say("<#>Tổng quản Thí luyện phường: Ngươi chưa gia nhập bang, tìm đến ta có việc gì?", 0)
		return 
	end
	local nUseLevel = TWS_GetUseLevel(nTongID, nWorkshopID)	--获得使用等级
	if (nUseLevel < 4) then
		Say("<#>Tổng quản Thí luyện phường: Thật đáng tiếc, đẳng cấp sử dụng của Thí luyện phường không đủ cấp 4, không thể tiếp nhận bang vật.", 0)
		Msg2Player("Đẳng cấp sử dụng tác phường chưa đủ cấp 4, không thể sử dụng chức năng này.không thể sử dụng chức năng này")
		return
	end
	
	if (TWS_GetDayOutput(nTongID, nWorkshopID) < (VALUE_HUANDAN_CONTRIBUTION )) then
		Say("<#>Tổng quản Thí luyện phường: Hôm nay Đại hoàn đơn đã phân phát hết rồi, ngày mai hãy đến nhé!", 0)
		return
	end
	
	if (GetContribution() < VALUE_HUANDAN_CONTRIBUTION or AddContribution(-VALUE_HUANDAN_CONTRIBUTION) ~= 1)then
		Say("<#>Tổng quản Thí luyện phường: Không được rồi, điểm cống hiến không đủ <color=yellow>"..VALUE_HUANDAN_CONTRIBUTION.."<color> điểm, không thể đổi lấy bang vật.", 0)
		Msg2Player("Điểm cống hiến cá nhân không đủ, không thể sử dụng chức năng này.")
		return 
	end
	
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, -(VALUE_HUANDAN_CONTRIBUTION ))

	local nRestH, nRestM = adddahuandan_main(nUseLevel)
	Msg2Player("<#>Nhận được 1 viên Đại hoàn đơn, thời gian sử dụng là: "..nRestH.."giờ "..nRestM.."phút.")
	Say("<#>Tổng quản Thí luyện phường: Ngươi đã nhận được 1 viên Đại hoàn đơn trong 6 giờ điểm kinh nghiệm tăng "..tbHUANDAN_ADDEXP[nUseLevel].." lần, thời gian còn lại là "..nRestH.."giờ "..nRestM.."phút.", 0)
end


----------------------------------------------------------------------------------------------------
function MAINTAIN_R(nTongID, nWorkshopID) --日常活动
	if nWorkshopID <= 0 then
		return 0
	end	
	local eType = TWS_GetType(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	local nTotal = floor(aLevelOutputCoef[nLevel]*(TONG_GetMemberCount(nTongID)) * 100)
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, nTotal)--初始化可领取双倍
	return 1
end

function USE_R(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if nLevel < 1 then
		return 0
	end
	local nLeft = TWS_GetDayOutput(nTongID, nWorkshopID);
	if (TWS_IsOpen(nTongID, nWorkshopID) ~= 1 or nLeft < 100) then
		return 0
	end
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, -100)
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_WSCONSUME, aLevelTime[nLevel] * 50)
	return 1;
end

function USE_G_1(nTongID, nWorkshopID)
	ws_main(nTongID, nWorkshopID)
end

function USE_G_2(nTongID, nWorkshopID)
	SetTaskTemp(196, 0)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	local nCost = aLevelCost[nLevel]
	if (GetContribution() < nCost) then
		return
	end
	SetTask(TASKID_GET_TIME, TONG_GetDay(nTongID))
	local nCount = floor(aLevelTime[nLevel] * 2)
	AddContribution(-nCost)
	Msg2Player("Bạn tiêu tốn "..nCost.." điểm cống hiến!")
	for i = 1, nCount do 
		AddItem(6,1,1076,1,0,0)
	end
	--AddSkillState(440, 1, 1, aLevelTime[nLevel] * 3600 * 18)
	Msg2Player("Bạn đạt được"..nCount.." Tu thân hoàn!")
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
	local nPrice  --当前领取双倍经验的贡献度
	local dDoubleExpCount	--当前每日领取双倍经验人数上限提高
	local nTime	--当前双倍经验时间
	if (nWorkshopID ~= 0)then
		bOpen = TWS_IsOpen(nTongID, nWorkshopID) 
		bPause = TONG_GetPauseState(nTongID) 
		nCurLevel = TWS_GetLevel(nTongID, nWorkshopID) 
		nUseLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
		nOpenFund = wsGetOpenCost(nTongID, nType, nUseLevel) 
		nMaintainFund = wsGetMaintainCost(nTongID, nType, nUseLevel, bOpen)  
		if(nUseLevel > 0)then
			nPrice = aLevelCost[nUseLevel]
			dDoubleExpCount = format("%.2f", aLevelOutputCoef[nUseLevel] / aLevelOutputCoef[1])
			nTime = aLevelTime[nUseLevel]
		else
			nPrice = "--"
			dDoubleExpCount = "--"
			nTime = "--"
		end
	else	--作坊未建立时只显示下一级信息
		nCurLevel = 0
		bOpen = 1
		nUseLevel = 0
	end
	--下级信息
	local nUpgradeCostFund, nNextMaintainFund, nNextPrice, nNextOpenFund, dNextDoubleExpCount,nNextTime
	if (nCurLevel < wsGetMaxLevel(nTongID, nType))then
		nUpgradeCostFund = wsGetUpgradeCostFund(nTongID, nType, nCurLevel)  --升级消耗
	else
		nUpgradeCostFund = "--"
	end
	if (nUseLevel < wsGetMaxLevel(nTongID, nType))then
		nNextMaintainFund = wsGetMaintainCost(nTongID, nType, nUseLevel+1, bOpen)  --下级维护消耗
		nNextOpenFund = wsGetOpenCost(nTongID, nType, nUseLevel+1) 	--下级开启消耗
		nNextPrice = aLevelCost[nUseLevel + 1] --下级领取双倍经验的贡献度
		dNextDoubleExpCount = format("%.2f", aLevelOutputCoef[nUseLevel + 1] / aLevelOutputCoef[1]) --下级每日领取双倍经验人数上限提高
		nNextTime = aLevelTime[nUseLevel + 1] --下级双倍经验时间
	else
		nNextMaintainFund = "--"
		nNextOpenFund = "--"
		nNextPrice = "--"
		dNextDoubleExpCount = "--"
		nNextTime = "--"
	end	
	if (nWorkshopID ~= 0)then
		local state 
		if bPause == 1 then state="<color=yellow>Tạm ngừng" elseif bOpen == 1 then state="<color=green>Khai mở" else state="<color=red>Đóng cửa" end
		local szMsg = "Trạng thái tác phường: "..state.."<color>\n"..
			"Đẳng cấp tác phường: <color=gold>"..nCurLevel.."<color>\n"..
			"Đẳng cấp sử dụng hiện tại: <color=gold>"..nUseLevel.."<color>\n"..
			"Giới hạn mỗi ngày số người nhận được nhân đôi kinh nghiệm tăng lên:  <color=gold>"..dDoubleExpCount.."<color> lần\n"..	
			"Thời gian nhân đôi kinh nghiệm: <color=gold>"..nTime.."<color> giờ\n"..
			"Điểm cống hiến tiêu hao để nhận nhân đôi kinh nghiệm: <color=gold>"..nPrice.."<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=gold>"..nMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=gold>"..nOpenFund.." vạn<color>\n"..
			"Ngân sách kiến thiết để nâng cấp: <color=gold>"..nUpgradeCostFund.." vạn<color>\n"..
			"<color=green>Đẳng cấp sử dụng kế tiếp <color>\n"..
			"<color=water>Giới hạn số lượng người nhận nhân đôi kinh nghiệm tăng lên: <color=Violet>"..dNextDoubleExpCount.."<color> lần\n"..
			"Thời gian nhân đôi kinh nghiệm: <color=Violet>"..nNextTime.."<color> giờ\n"..
			"Điểm cống hiến tiêu hao để nhận nhân đôi kinh nghiệm: <color=Violet>"..nNextPrice.."<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=Violet>"..nNextMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=Violet>"..nNextOpenFund.." vạn<color>\n"
		return szMsg
	else
		local szMsg = "Trạng thái tác phường: <color=water>Chưa thành lập<color>\n"..
			"Ngân sách kiến thết cần để xây dựng: <color=gold>"..nUpgradeCostFund.." vạn<color>\n"..
			"<color=green>Đẳng cấp kế tiếp <color>\n"..
			"<color=water>Giới hạn số lượng người nhận nhân đôi kinh nghiệm tăng lên: <color=Violet>"..dNextDoubleExpCount.."<color> lần\n"..	
			"Thời gian nhân đôi kinh nghiệm: <color=Violet>"..nNextTime.."<color> giờ\n"..
			"Điểm cống hiến tiêu hao để nhận nhân đôi kinh nghiệm: <color=Violet>"..nNextPrice.."<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=Violet>"..nNextMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=Violet>"..nNextOpenFund.." vạn<color>\n"
		return szMsg
	end
end

end