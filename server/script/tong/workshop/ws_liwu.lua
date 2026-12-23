Include("\\script\\tong\\workshop\\workshop_head.lua")

aLevelHongBaoCoef = {}
aLevelHongBaoPrice = {}
aLevelPriceBag = {}		--激活子母袋的花费贡献度
--aLevelPartnerLevel = {} --激活子母袋的同伴等级需求
function LoadLevelData()
	local b1 = TabFile_Load("\\settings\\tong\\workshop\\liwu_level_data.txt", "liwuLevelData")
	if b1~=1 then
		print("Đọc tệp config lễ vật tác phường thất bại!")
		return
	end
	local nRowCount = TabFile_GetRowCount("liwuLevelData")
	for y = 2, nRowCount do
		local nLevel = tonumber(TabFile_GetCell("liwuLevelData", y, "LEVEL"))
		aLevelHongBaoCoef[nLevel] = tonumber(TabFile_GetCell("liwuLevelData", y, "OUTPUT_COEF"))
		aLevelHongBaoPrice[nLevel] = tonumber(TabFile_GetCell("liwuLevelData", y, "PRICE"))
		aLevelPriceBag[nLevel] = tonumber(TabFile_GetCell("liwuLevelData", y, "PRICE_BAG"))
		--aLevelPartnerLevel[nLevel] = tonumber(TabFile_GetCell("liwuLevelData", y, "PARTNER_LEVEL"))
	end
	--TabFile_UnLoad("liwuLevelData")
end
LoadLevelData()

if MODEL_GAMESERVER == 1 or MODEL_RELAY == 1 then
--------------------如果非客户端---------------------------
if MODEL_GAMESERVER == 1 then
IncludeLib("PARTNER")
end

function ws_main(nTongID, nWorkshopID)
	if SVR_CheckUse(nTongID, nWorkshopID, "Tổng quản Lễ phẩm phường") ~= 1 then
		return 0
	end
	Say("<#>Tổng quản Lễ phẩm phường: Ngày ngày tặng đại lễ, tháng tháng có tin vui. Tết nay không nhận lễ, có chăng nhận hồng bao!", 3, 
	"Nhận hồng bao/#use_g_1_ok".."("..nTongID..","..nWorkshopID..")", "Kích hoạt túi hành trang/#partner_bag".."("..nTongID..
	","..nWorkshopID..")", "Không cần đâu/cancel");
	return 1;
end

function partner_bag(nTongID, nWorkshopID)
	local nBagLevel = GetPartnerBagLevel()
	if (nBagLevel >=10 )then
		Say("<#>Tổng quản Lễ phẩm phường: Túi hành trang của ngươi đã mở rộng hết mức rồi", 1, "Biết rồi/cancel")
		return
	end	
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if (nBagLevel >= nLevel)then
		Say("Tổng quản Lễ phẩm phường: Hiện tại túi hành trang của ngươi đạt cấp "..nBagLevel..". Hiện tại, đẳng cấp sử dụng của Lễ phẩm phường không đủ để nâng cấp túi hành trang.", 
			1, "Lúc khác ta quay lại vậy./cancel")
			return
	end
	Say("Tổng quản Lễ phẩm phường: Hiện tại túi hành trang của ngươi đạt cấp "..nBagLevel..", sử dụng <color=yellow>"..aLevelPriceBag[nBagLevel+1].."<color> điểm cống hiến để nới rộng túi hành trang, có đồng ý không?",2,
		"Thật tốt quá, nới rộng càng lớn càng tốt./#YaoBag("..nTongID..","..nWorkshopID..")", "Tạm thời chưa cần thiết./cancel")
end

function YaoBag(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	local nToLevel = GetPartnerBagLevel()+1
	if (nToLevel > nLevel)then
		Say("Tổng quản Lễ phẩm phường: Hiện tại, đẳng cấp sử dụng của Lễ phẩm phường không đủ để nâng cấp túi hành trang.", 
			1, "Lúc khác ta quay lại vậy./cancel")
			return
	end
	if (GetContribution() < aLevelPriceBag[nToLevel])then
		Say("<#>Tổng quản Lễ phẩm phường: Điểm cống hiến không đủ, hãy ra sức vì bang hội đã.", 1, "Không đủ sao/cancel")
		return
	end
	AddContribution(-aLevelPriceBag[nToLevel])
	SetPartnerBagLevel(nToLevel)
	Say("<#>Tổng quản Lễ phẩm phường: Hãy tin tưởng vào khả năng của ta, ngươi xem, túi hành trang của ngươi "..nToLevel.."đã làm xong rồi, sau này có thể đến nhận nhiều hồng bao hơn.", 1, 
		"Quả nhiên danh bất hư truyền/cancel")
	Msg2Player("Túi hành trang đã đạt cấp "..nToLevel..", không gian chứa lớn hơn ")
end
----------------------------------------------------------------------------------------------------
function MAINTAIN_R(nTongID, nWorkshopID) --日常活动
	if nWorkshopID <= 0 then
		return 0
	end	
	local eType = TWS_GetType(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	local nTotal = floor(aLevelHongBaoCoef[nLevel]*(TONG_GetMemberCount(nTongID)) * 100)
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, nTotal) --初始化可领取红包数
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
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_WSCONSUME, aLevelHongBaoPrice[1])
	return 1;
end

function USE_G_1(nTongID, nWorkshopID)
	ws_main(nTongID, nWorkshopID)
end

function use_g_1_ok(nTongID, nWorkshopID)
	local nTime = tonumber(GetLocalDate("%H%M"))
	if (nTime >= 1230 and nTime <= 2200) then
			local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
			_dbgMsg("Số nhập vào còn lại *100: "..TWS_GetDayOutput(nTongID, nWorkshopID))
			if (TWS_GetDayOutput(nTongID, nWorkshopID) < 100) then
				Say("<#>Tổng quản Lễ phẩm phường: Thật đáng tiếc, hôm nay lễ phẩm đã phát xong, ngày mai hãy đến vậy!", 0)
				return 0;
			end
			Say("<#>Tổng quản Lễ phẩm phường: Cần sử dụng <color=yellow>"..aLevelHongBaoPrice[nLevel].."<color> điểm cống hiến để đổi lấy 1 hồng bao", 2, 
			"Được. /#use_g_1_ok2".."("..nTongID..","..nWorkshopID..")", "Không muốn/cancel");
	else
		Talk(1,"","Thời gian nhận vật phẩm là từ 12h30 đến 22h hằng ngày !")
			return
	end
end

function use_g_1_ok2(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if (GetContribution() < aLevelHongBaoPrice[nLevel]) then
		Say("<#>Tổng quản Lễ phẩm phường: Thật đáng tiếc, điểm cống hiến không đủ, không thể nhận đại hồng bao!", 0)
		return
	end
	if (GetTaskTemp(196) ~= 0)then
		Say("<#>Tổng quản Lễ phẩm phường: Vật phẩm này chưa có, hãy đợi khi khác!", 0)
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
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if (GetContribution() < aLevelHongBaoPrice[nLevel]) then
		return
	end
	AddContribution(-aLevelHongBaoPrice[nLevel]);
	Msg2Player("Bạn tiêu tốn "..aLevelHongBaoPrice[nLevel].."điểm cống hiến, nhận được 1 cái bang hội thần bí hồng bao!");
	AddItem(6, 1, 1021, 1, 0, 0, 0);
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
	local nPrice  --当前换取神秘红包的贡献度
	local dHongBaoCount	--当前每日神秘红包日产出数量上限
	if (nWorkshopID ~= 0)then
		bOpen = TWS_IsOpen(nTongID, nWorkshopID) 
		bPause = TONG_GetPauseState(nTongID) 
		nCurLevel = TWS_GetLevel(nTongID, nWorkshopID) 
		nUseLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
		nOpenFund = wsGetOpenCost(nTongID, nType, nUseLevel) 
		nMaintainFund = wsGetMaintainCost(nTongID, nType, nUseLevel, bOpen)  
		if(nUseLevel > 0)then
			nPrice = aLevelHongBaoPrice[nUseLevel]
			dHongBaoCount = format("%.2f", aLevelHongBaoCoef[nUseLevel] / aLevelHongBaoCoef[1])	
		else
			nPrice = "--"
			dHongBaoCount = "--"
		end
	else	--作坊未建立时只显示下一级信息
		nCurLevel = 0
		bOpen = 1
		nUseLevel = 0
	end
	--下级信息
	local nUpgradeCostFund, nNextMaintainFund, nNextPrice, nNextOpenFund, dNextHongBaoCount
	if (nCurLevel < wsGetMaxLevel(nTongID, nType))then
		nUpgradeCostFund = wsGetUpgradeCostFund(nTongID, nType, nCurLevel)  --升级消耗
	else
		nUpgradeCostFund = "--"
	end
	if (nUseLevel < wsGetMaxLevel(nTongID, nType))then		
		nNextMaintainFund = wsGetMaintainCost(nTongID, nType, nUseLevel+1, bOpen)  --下级维护消耗
		nNextOpenFund = wsGetOpenCost(nTongID, nType, nUseLevel+1) 	--下级开启消耗
		nNextPrice = aLevelHongBaoPrice[nUseLevel + 1] --下级换取神秘红包的贡献度
		dNextHongBaoCount = format("%.2f", aLevelHongBaoCoef[nUseLevel + 1] / aLevelHongBaoCoef[1]) --下级每日神秘红包日产出数量上限
	else
		nNextMaintainFund = "--"
		nNextOpenFund = "--"
		nNextPrice = "--"
		dNextHongBaoCount = "--"
	end	
	if (nWorkshopID ~= 0)then
		local state 
		if bPause == 1 then state="<color=yellow>Tạm ngừng" elseif bOpen == 1 then state="<color=green>Khai mở" else state="<color=red>Đóng cửa" end
		local szMsg = "Trạng thái tác phường: "..state.."<color>\n"..
			"Đẳng cấp tác phường: <color=gold>"..nCurLevel.."<color>\n"..
			"Đẳng cấp sử dụng hiện tại: <color=gold>"..nUseLevel.."<color>\n"..
			"Sản lượng thần bí hồng bao mỗi ngày tăng lên: <color=gold>"..dHongBaoCount.."<color> lần\n"..		
			"Điểm cống hiến để đổi lấy hồng bao: <color=gold>"..nPrice.."<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=gold>"..nMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=gold>"..nOpenFund.." vạn<color>\n"..
			"Ngân sách kiến thiết để nâng cấp: <color=gold>"..nUpgradeCostFund.." vạn<color>\n"..
			"<color=green>Đẳng cấp sử dụng kế tiếp <color>\n"..
			"<color=water>Sản lượng thần bí hồng bao mỗi ngày tăng lên: <color=Violet>"..dNextHongBaoCount.."<color> lần\n"..	
			"Điểm cống hiến để đổi lấy hồng bao: <color=Violet>"..nNextPrice.."<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=Violet>"..nNextMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=Violet>"..nNextOpenFund.." vạn<color>\n"
		return szMsg
	else
		local szMsg = "Trạng thái tác phường: <color=water>Chưa thành lập<color>\n"..
			"Ngân sách kiến thết cần để xây dựng: <color=gold>"..nUpgradeCostFund.." vạn<color>\n"..
			"<color=green>Đẳng cấp kế tiếp <color>\n"..
			"<color=water>Sản lượng thần bí hồng bao mỗi ngày tăng lên: <color=Violet>"..dNextHongBaoCount.."<color> lần\n"..	
			"Điểm cống hiến để đổi lấy hồng bao: <color=Violet>"..nNextPrice.."<color>\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=Violet>"..nNextMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=Violet>"..nNextOpenFund.." vạn<color>\n"
		return szMsg
	end
end

end