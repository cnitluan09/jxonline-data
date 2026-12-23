Include("\\script\\tong\\workshop\\workshop_head.lua")

aLevelCoef = {}
aLevelScale = {}
aLevelStoneValue = {}
aLevelLingPaiPrice	=	{};		--Boss召唤符等级帮会资金需求
function LoadLevelData()
	local b1 = TabFile_Load("\\settings\\tong\\workshop\\bingjia_level_data.txt", "bingjiaLevelData")
	if b1~=1 then
		print("Đọc tệp config binh giáp phường thất bại!")
		return
	end
	local nRowCount = TabFile_GetRowCount("bingjiaLevelData")
	for y = 2, nRowCount do
		local nLevel = tonumber(TabFile_GetCell("bingjiaLevelData", y, "LEVEL"))
		aLevelCoef[nLevel] = tonumber(TabFile_GetCell("bingjiaLevelData", y, "OUTPUT_COEF"))
		aLevelScale[nLevel] = tonumber(TabFile_GetCell("bingjiaLevelData", y, "SCALE"))
		aLevelStoneValue[nLevel] = tonumber(TabFile_GetCell("bingjiaLevelData", y, "STONE_VALUE"))	
		aLevelLingPaiPrice[nLevel] = tonumber(TabFile_GetCell("bingjiaLevelData", y, "LINGPAI_PRICE"))
	end
	--TabFile_UnLoad("bingjiaLevelData")
end
LoadLevelData()

if MODEL_GAMESERVER == 1 or MODEL_RELAY == 1 then
--------------------如果非客户端---------------------------
	if MODEL_GAMESERVER == 1 then	--GAMESERVER 才有的
		Include("\\script\\item\\techan_zijingao.lua");
	end;

function ws_main(nTongID, nWorkshopID)
	if SVR_CheckUse(nTongID, nWorkshopID, "Tổng quản Binh giáp phường") ~= 1 then
		return 0
	end
	local aryszContent = {
		"Nhận Trấn bang chi thạch/#use_g_1".."("..nTongID..","..nWorkshopID..")",
		"Chế tạo trang bị/#use_g_2".."("..nTongID..","..nWorkshopID..")",
	}
	
	if (GetProductRegion() == "cn") then
		tinsert(aryszContent, "Nhận Tử kim cào/#use_zijingao("..nTongID..","..nWor);
	elseif(GetProductRegion() == "vn") then
		tinsert(aryszContent, "Nhận lệnh bài gọi Boss/#use_g_4_ok("..nTongID..","..nWorkshopID..")");
	end;
	
	tinsert(aryszContent, "Không cần đâu/cancel");
	
	Say("<#>Tổng quản Binh giáp phường: Muốn chế tạo thần binh lợi khí, ngoài việc phải có vật liệu cần thiết, còn phải trông chờ ở thiên cơ! Trấn bang chi thạch là vật hấp thụ được linh khí của đất trời, tinh hoa của nhật nguyệt, có thể nâng cao được xác suất thành công!", 
		getn(aryszContent), 
		aryszContent);
	return 1;
end

----------------------------------------------------------------------------------------------
--//////////////////
--紫金镐
--每次购买8小时(8*60)，时间记到TaskID1739
--当角色在桃花岛时，有程序给与挖出的物品，并扣除时间，同普通矿镐


function use_zijingao(nTongID, nWorkshopID)
	Say("<#>Tổng quản Binh giáp phường: 'Tử Kim Cào có thể giúp ngươi đào khoáng trên Đào hoa đảo, sử dụng nó có thể nhanh chóng tìm được huyền tinh khoáng thạch cấp 6 trở lên, thần bí khoáng thạch và các loại đá khó tìm khác. Tử Kim Cào có thời gian sử dụng là 8 giờ, để sở hữu 1 Tử Kim Cào cần sử dụng <color=yellow>"..VALUE_ZIJIGAO_CONTRIBUTION.."<color> điểm cống hiến, ngươi đồng ý không?", 4,
	"<#>Tiếp nhận 1 Tử Kim Cào/#bj_sure2zijingao("..nTongID..","..nWorkshopID..")",
	"<#>Tra xem thời gian còn lại của Tử Kim Cào/bj_checktime_zijin",
	"<#> Tìm hiểu Tử Kim Cào/bj_help_zijigao",
	"<#>Rời khỏi/cancel")
end

function bj_help_zijigao()
	Say("<#>Tổng quản Binh giáp phường: Ngươi có thể mang Tử Kim Cào lên Đào Hoa Đảo để đào khoáng thạch quí báu. Lưu ý là không thể dùng Tử Kim Cào chung với các công cụ đào khoáng thường khác. Nếu dùng chung thì trước tiên sẽ trừ thời gian sử dụng Tử Kim Cào, sau đó là đến công cụ kia. ", 0)
end

function bj_sure2zijingao(nTongID, nWorkshopID)
	local bPause = TONG_GetPauseState(nTongID)
	if (bPause == 1) then
		Say("<#>Tổng quản Binh giáp phường: Thật đáng tiếc, hiện nay Binh giáp phường đang tạm ngưng hoạt động. Cần phải chuyển ngân sách bang hội vào ngân sách chiến bị bảo trì hàng tuần, thì 24h00 ngày hôm đó mới có thể khai mở lại Tác Phường.", 0)
		Msg2Player("<#>Tác Phường tạm ngưng hoạt động, chức năng này không thể sử dụng.")
		return
	end
	local szTongName , nTongID = GetTongName()
	if (nTongID == 0) then
		Say("<#>Tổng quản Binh giáp phường: Đại hiệp vẫn chưa gia nhập bang hội, đến tìm ta có việc gì?", 0)
		return 
	end
	local nUseLevel = TWS_GetUseLevel(nTongID, nWorkshopID)	--获得使用等级
	if (nUseLevel < 7) then
		Say("<#>Tổng quản Binh giáp phường: Thật đáng tiếc, đẳng cấp sử dụng của Binh giáp phường chưa đạt cấp 7, không thể tiếp nhận bang vật.", 0)
		Msg2Player("<#>Đẳng cấp sử dụng của tác phường chưa đạt cấp 7 thì chưa sử dụng được.")
		return
	end
	if (TWS_GetDayOutput(nTongID, nWorkshopID) < (VALUE_ZIJIGAO_CONTRIBUTION )) then
		Say("<#>Tổng quản Binh giáp phường: Hôm nay Tử Kim Cào đã phân phát hết rồi, ngày mai hãy đến vậy!", 0)
		return
	end
	
	if (GetContribution() < VALUE_ZIJIGAO_CONTRIBUTION or AddContribution(-VALUE_ZIJIGAO_CONTRIBUTION) ~= 1)then
		Say("<#>Tổng quản Binh giáp phường: Không được rồi, điểm cống hiến của ngươi không đủ <color=yellow>"..VALUE_ZIJIGAO_CONTRIBUTION.."<color> điểm, không thể đổi lấy bang vật.", 0)
		Msg2Player("<#>Điểm cống hiến cá nhân không đủ, không thể sử dụng chức năng này.")
		return 0
	end
	
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, -(VALUE_ZIJIGAO_CONTRIBUTION ))
	nRestH, nRestM = addzijingao_main();
	Msg2Player("<#>Bạn đã mua thành công 1 Tử Kim Cào, thời gian sử dụng còn lại là "..nRestH.."giờ "..nRestM.."phút.")
	Say("<#>Tổng quản Binh giáp phường: Bạn đã mua được 1 Tử Kim Cào, thời gian sử dụng còn lại là "..nRestH.."giờ "..nRestM.."phút.", 0)
end

function bj_checktime_zijin()
	local lasttime = GetTask(TASKID_TECHAN_ZIJINGAO)
	if (lasttime < 10) then
		Say("<#>Tổng quản Binh giáp phường: Thật đáng tiếc, Tử Kim Cào này đã bị hỏng, cần phải mua cái khác.", 0)
	else
		local nRestH, nRestM = GetMinAndSec(lasttime)
		if (nRestH == 0) then
			Say("<#>Tổng quản Binh giáp phường: Tử Kim Cào này vẫn còn sử dụng được<color=yellow>"..nRestM.."<color> phút.", 0)
		else
			Say("<#>Tổng quản Binh giáp phường: Tử Kim Cào này vẫn còn sử dụng được<color=yellow>"..nRestH.."<color> giờ <color=yellow>"..nRestM.."<color> phút.", 0)
		end
	end
end

-----将秒传换成分与秒，比如62s = 1m2s
function GetMinAndSec(nSec)
nRestMin = floor(nSec / 60);
nRestSec = mod(nSec,60)
return nRestMin, nRestSec;
end;



--------
----------------------------------------------------
function MAINTAIN_R(nTongID, nWorkshopID) --日常活动
	if nWorkshopID <= 0 then
		return 0
	end	
	local eType = TWS_GetType(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	local nTotal = floor(aLevelCoef[nLevel]*(TONG_GetMemberCount(nTongID)))
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, nTotal) --初始化可领取石头总价值量
	return 1
end

function USE_R(nTongID, nWorkshopID, nUse)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if nLevel < 1 then
		return 0
	end
	local nLeft = TWS_GetDayOutput(nTongID, nWorkshopID);
	if (nUse ~= 4) then
		if (TWS_IsOpen(nTongID, nWorkshopID) ~= 1 or nLeft <= 0) then
			return 0
		end	
	else
		if (TWS_IsOpen(nTongID, nWorkshopID) ~= 1 or nLeft < 100) then
			return 0
		end
		if (TONG_GetBuildFund(nTongID) < aLevelLingPaiPrice[nLevel]) then
			return 0
		end
		if (TONG_ApplyAddBuildFund(nTongID, -aLevelLingPaiPrice[nLevel]) ~= 1) then
			return 0
		end

		TWS_ApplyAddDayOutput(nTongID, nWorkshopID,  -100)
		TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_WSCONSUME, 2688)
		TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_BFCONSUME, aLevelLingPaiPrice[nLevel])	
	end;
	return 1	
end

function USE_G_1(nTongID, nWorkshopID)
	ws_main(nTongID, nWorkshopID)
end


function use_g_1(nTongID, nWorkshopID)
	local nTime = tonumber(GetLocalDate("%H%M"))
	if (nTime >= 1230 and nTime <= 2200) then
			if (TWS_GetDayOutput(nTongID, nWorkshopID) <= 0) then
				Say("<#>Tổng quản Binh giáp phường: Trấn bang chi thạch ngày hôm nay đã phân phát hết rồi, ngày mai hãy đến vậy!", 0)
				return 0;
			end
			local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
			TWS_ApplyUse(nTongID, nWorkshopID, 1)
	else
			Talk(1,"","Thời gian nhận vật phẩm là từ 12h30 đến 22h hằng ngày !")
			return
	end

end

function use_g_2(nTongID, nWorkshopID)
	Say("<#>Tổng quản Binh giáp phường: Tại đây, ngươi có thể khảm nạm trang bị huyền tinh và trang bị Hoàng Kim, trấn bang chi thạch giúp tăng xác suất thành công và tăng chất lượng thuộc tính ở trang bị huyền tinh!", 2, "Bắt đầu chế tạo/#compound("..nTongID..","..
		nWorkshopID..",".."2)", "Không cần!/cancel")
end		

function use_g_3(nTongID, nWorkshopID)
	Say("<#>Tổng quản Binh giáp phường: Sử dụng hội tâm có thể khảm nạm được trang bị huyền tinh tốt, nhưng cái giá không nhỏ chút nào!", 2, "Bắt đầu chế tạo/#compound("..nTongID..","..
		nWorkshopID..",".."3)", "Không cần!/cancel")
end

function use_g_4_ok(nTongID, nWorkshopID)
	local nTongLevel = TONG_GetBuildLevel(nTongID)
	if (nTongLevel < 2)then
		Say("<#>Tổng quản Binh giáp phường: Đẳng cấp kiến thiết bang đạt đến cấp <color=red>2<color> mới có thể chế tạo Lệnh bài gọi Boss!", 0)
		return
	end
	if (TONGM_CheckRight(nTongID, GetName(), RIGHTID_WORKSHOP) ~= 1) then
		Say("<#>Tổng quản Binh giáp phường: Không có quyền quản lý tác phường, không thể nhận lệnh bài gọi Boss!", 0)
		return
	end
	_dbgMsg("Số lần nhận còn lại * 100: "..TWS_GetDayOutput(nTongID, nWorkshopID))
	if (TWS_GetDayOutput(nTongID, nWorkshopID) < 100) then
		Say("<#>Tổng quản Binh giáp phường: Hôm nay đã phát xong lệnh bài gọi Boss, ngày mai hãy đến vậy!", 0)
		return 0;
	end
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	Say("<#>Tổng quản Binh giáp phường: Cần sử dụng <color=water>"..aLevelLingPaiPrice[nLevel].."<color> vạn ngân sách kiến thiết bang để nhận 1 lệnh bài gọi Boss, ngươi đồng ý không?", 2,
		"Tiếp nhận/#use_g_4_ok2".."("..nTongID..","..nWorkshopID..")", "Hủy bỏ /cancel")
end

function use_g_4_ok2(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if (TONG_GetBuildFund(nTongID) < aLevelLingPaiPrice[nLevel]) then
		Say("<#>Tổng quản Binh giáp phường: Thật đáng tiếc, ngân sách kiến thiết bang không đủ, không thể nhận!", 0)
		return
	end
	TWS_ApplyUse(nTongID, nWorkshopID, 4)
end


function compound(nTongID, nWorkshopID, nSel)
	TWS_ApplyUse(nTongID, nWorkshopID, nSel)
end

function _makefun(nTongID, nWorkshopID, nLevelStone)
	return nLevelStone.."cấp/#stone("..nTongID..","..nWorkshopID..","..nLevelStone..")"
end

function USE_G_2(nTongID, nWorkshopID, nChose)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if (nChose == 1)then --镇帮之石
		Sale(166, CURRENCYTYPE_CONTRIBUTION, aLevelScale[nLevel], "BuyCallBack1(%d,%d,"..nTongID..","..nWorkshopID..")")
	elseif(nChose == 2)then --普通打造
		FoundryItem(4)
	elseif(nChose == 3)then	--会心打造
		FoundryItem(2)
	elseif(nChose == 4) then
		local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
		local szMsg = GetName().." tiêu tốn "..aLevelLingPaiPrice[nLevel].." vạn ngân sách kiến thiết bang để đổi lấy 1 lệnh bài gọi Boss cấp "..nLevel.."!"
		Msg2Tong(nTongID, szMsg)
		TONG_ApplyAddEventRecord(nTongID, szMsg)
		AddItem(6, 1, 1022, nLevel, 0, 0, 0);
	end	
end

function BuyCallBack1(nItemIdx, nPrice, nTongID, nWorkshopID)
	local nValue = TWS_GetDayOutput(nTongID, nWorkshopID)
	_dbgMsg("Giá trị lượng còn lại"..nValue)
	local nLevel = GetItemLevel(nItemIdx)
	local nOutputValue = aLevelStoneValue[nLevel]
	if (nValue < nOutputValue)then
		CloseShop()
		Say("<#>Tổng quản Binh giáp phường: Trấn bang chi thạch ngày hôm nay đã phân phát hết rồi, ngày mai hãy đến vậy!", 0)
		return 0
	end	
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, -nOutputValue)
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_WSCONSUME, aLevelStoneValue[nLevel]/10000)
	return 1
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
	local nScale  --当前换取镇帮之石折扣
	local dStoneCount	--当前每日换取镇帮之石总量提高
	local nPrice  --当前换取boss召唤符的建设基金
	local dTokenCount	--当前每日boss召唤符产出总量提高
	local nDoubleOdds  --当前召唤出2个黄金Boss的几率
	if (nWorkshopID ~= 0)then
		bOpen = TWS_IsOpen(nTongID, nWorkshopID) 
		bPause = TONG_GetPauseState(nTongID) 
		nCurLevel = TWS_GetLevel(nTongID, nWorkshopID) 
		nUseLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
		nOpenFund = wsGetOpenCost(nTongID, nType, nUseLevel) 
		nMaintainFund = wsGetMaintainCost(nTongID, nType, nUseLevel, bOpen)  
		if(nUseLevel > 0)then
			nScale = format("%.1f",aLevelScale[nUseLevel] / 10)
			dStoneCount = format("%.2f", aLevelCoef[nUseLevel] / aLevelCoef[1])	
			nPrice = aLevelLingPaiPrice[nUseLevel]
			dTokenCount = format("%.2f", aLevelCoef[nUseLevel] / aLevelCoef[1])	
			nDoubleOdds = 160 - (nUseLevel - 1) * 10
		else
			nScale = "--"
			dStoneCount = "--"
			nPrice = "--"
			dTokenCount = "--"
			nDoubleOdds = "--"
		end
	else	--作坊未建立时只显示下一级信息
		nCurLevel = 0
		bOpen = 1
		nUseLevel = 0
	end
	--下级信息
	local nUpgradeCostFund, nNextMaintainFund, nNextScale, nNextOpenFund, dNextStoneCount, nNextPrice, dNextTokenCount,nNextDoubleOdds
	if (nCurLevel < wsGetMaxLevel(nTongID, nType))then
		nUpgradeCostFund = wsGetUpgradeCostFund(nTongID, nType, nCurLevel)  --升级消耗
	else
		nUpgradeCostFund = "--"	
	end
	if (nUseLevel < wsGetMaxLevel(nTongID, nType))then
		nNextMaintainFund = wsGetMaintainCost(nTongID, nType, nUseLevel+1, bOpen)  --下级维护消耗
		nNextOpenFund = wsGetOpenCost(nTongID, nType, nUseLevel+1) 	--下级开启消耗
		nNextScale = format("%.1f",aLevelScale[nUseLevel + 1] / 10) --下级换取镇帮之石折扣
		dNextStoneCount = format("%.2f", aLevelCoef[nUseLevel + 1] / aLevelCoef[1]) --下级每日换取镇帮之石总量提高
		nNextPrice = aLevelLingPaiPrice[nUseLevel + 1] --下级换取boss召唤符的建设基金
		dNextTokenCount = format("%.2f", aLevelCoef[nUseLevel + 1] / aLevelCoef[1]) --下级每日boss召唤符产出总量提高
		nNextDoubleOdds = 160 - nCurLevel * 10 --下级召唤出2个黄金Boss的几率
	else
		nNextMaintainFund = "--"
		nNextOpenFund = "--"
		nNextScale = "--"
		dNextStoneCount = "--"
		nNextPrice = "--"
		dNextTokenCount = "--"
		nNextDoubleOdds = "--"
	end	
	if (nWorkshopID ~= 0)then
		local state 
		if bPause == 1 then state="<color=yellow>Tạm ngừng" elseif bOpen == 1 then state="<color=green>Khai mở" else state="<color=red>Đóng cửa" end
		local szMsg = "Trạng thái tác phường: "..state.."<color>\n"..
			"Đẳng cấp tác phường: <color=gold>"..nCurLevel.."<color>\n"..
			"Đẳng cấp sử dụng hiện tại: <color=gold>"..nUseLevel.."<color>\n"..
			"Số lượng trấn bang chi thạch mỗi ngày tăng lên: <color=gold>"..dStoneCount.."<color> lần\n"..		
			"Giá ưu đãi đổi Trấn Bang Chi Thạch: <color=gold>"..nScale.."<color> phần trăm\n"..
			"Số lệnh bài gọi Boss tạo ra mỗi ngày tăng lên: <color=gold>"..dTokenCount.."<color> lần\n"..	
			"Xác suất lệnh bài gọi ra Boss thứ 2: <color=gold>1/"..nDoubleOdds.."<color>\n"..		
			"Ngân sách kiến thiết cần để đổi lệnh bài gọi Boss: <color=gold>"..nPrice.." vạn<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=gold>"..nMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=gold>"..nOpenFund.." vạn<color>\n"..
			"Ngân sách kiến thiết để nâng cấp: <color=gold>"..nUpgradeCostFund.." vạn<color>\n"..
			"<color=green>Đẳng cấp sử dụng kế tiếp <color>\n"..
			"<color=water>Sản lượng trấn bang chi thạch mỗi ngày tăng lên: <color=Violet>"..dNextStoneCount.."<color> lần\n"..	
			"Đổi điểm ưu đãi Trấn bang chi thạch: <color=Violet>"..nNextScale.."<color> phần trăm\n"..
			"Xác suất lệnh bài gọi ra Boss thứ 2: <color=Violet>1/"..nNextDoubleOdds.."<color>\n"..	
			"Ngân sách kiến thiết cần để đổi lệnh bài gọi Boss: <color=Violet>"..nNextPrice.." vạn<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=Violet>"..nNextMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=Violet>"..nNextOpenFund.." vạn<color>\n"
		return szMsg
	else
		local szMsg = "Trạng thái tác phường: <color=water>Chưa thành lập<color>\n"..
			"Ngân sách kiến thết cần để xây dựng: <color=gold>"..nUpgradeCostFund.." vạn<color>\n"..
			"<color=green>Đẳng cấp kế tiếp <color>\n"..
			"<color=water>Sản lượng trấn bang chi thạch mỗi ngày tăng lên: <color=Violet>"..dNextStoneCount.."<color> lần\n"..	
			"Đổi điểm ưu đãi Trấn bang chi thạch: <color=Violet>"..nNextScale.."<color> phần trăm\n"..
			"Xác suất lệnh bài gọi ra Boss thứ 2: <color=Violet>1/"..nNextDoubleOdds.."<color>\n"..
			"Ngân sách kiến thiết cần để đổi lệnh bài gọi Boss: <color=Violet>"..nNextPrice.." vạn<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=Violet>"..nNextMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=Violet>"..nNextOpenFund.." vạn<color>\n"
		return szMsg
	end
end
------------------------------
end