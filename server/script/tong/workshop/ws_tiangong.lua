Include("\\script\\tong\\workshop\\workshop_head.lua")

aLevelCoef = {}
aLevelRepairScale = {}
aLevelRepairLevel = {}
aLevelEnhanceAdd = {}
aLevelContributionCoef = {}
function LoadLevelData()
	local b1 = TabFile_Load("\\settings\\tong\\workshop\\tiangong_level_data.txt", "tiangongLevelData")
	if b1~=1 then
		print("Đọc tệp config Thiên công phường thất bại!")
		return
	end
	local nRowCount = TabFile_GetRowCount("tiangongLevelData")
	for y = 2, nRowCount do
		local nLevel = tonumber(TabFile_GetCell("tiangongLevelData", y, "LEVEL"))
		aLevelCoef[nLevel] = tonumber(TabFile_GetCell("tiangongLevelData", y, "OUTPUT_COEF"))
		aLevelRepairScale[nLevel] = tonumber(TabFile_GetCell("tiangongLevelData", y, "REPAIR_SCALE"))
		aLevelContributionCoef[nLevel] = tonumber(TabFile_GetCell("tiangongLevelData", y, "CONTRIBUTION_COEF"))
		aLevelRepairLevel[nLevel] = tonumber(TabFile_GetCell("tiangongLevelData", y, "REPAIR_LEVEL"))
		aLevelEnhanceAdd[nLevel] = tonumber(TabFile_GetCell("tiangongLevelData", y, "ENHANCE_ADD"))
	end
	--TabFile_UnLoad("tiangongLevelData")
end
LoadLevelData()

if MODEL_GAMESERVER == 1 or MODEL_RELAY == 1 then
--------------------如果非客户端---------------------------
function ws_main(nTongID, nWorkshopID)
	if SVR_CheckUse(nTongID, nWorkshopID, "Tổng quản Thiên công phường") ~= 1 then
		return 0
	end
	local aryszContent = {
		"Sửa thông thường/#repair_ok1".."("..nTongID..","..nWorkshopID..")",
		"sửa gia cố/#repair_ok2".."("..nTongID..","..nWorkshopID..")",
		"Nhận được túi đồ nghề/#use_xiulibao("..nTongID..","..nWorkshopID..")",
		"Không cần đâu/cancel"
	}
	Say("<#>Tổng quản Thiên công phường: Việc sửa chữa loại thần binh lợi khí trong bang đều do một tay ta đảm trách.", getn(aryszContent), aryszContent);
	return 1;
end

--------------------------------------------------------------------------------------------
VALUE_XIULIBAO_CONTRIBUTION = 50	--紫金镐需要的个人贡献度
function use_xiulibao(nTongID, nWorkshopID)
	Say("Tổng quản Thiên công phường: Hành tẩu giang hồ, trang bị thường xuyên bị hư hỏng? Giờ đây ngươi có thể mua túi đồ nghề, không cần quay về thành, chỉ cần dùng nó thì ngươi có thể sửa trang bị bất cứ đâu, và đương nhiên phải trả chi phí tương đương. Túi đồ nghề có thời hạn sử dụng là 1 tuần, cần tiêu phí <color=yellow>"..VALUE_XIULIBAO_CONTRIBUTION.."<color> điểm cống hiến để đổi, ngươi có đồng ý không?", 3,
	"Đổi 1 túi đồ nghề/#tg_sure2xiulibao("..nTongID..","..nWorkshopID..")",
	"Túi đồ nghề là gì?/tg_helpxiulibao",
	"Ta biết rồi/cancel")
end

function tg_helpxiulibao()
	Say("Tổng quản Thiên công phường: Túi đồ nghề sẽ giúp ngươi sửa chữa trang bị bất kể thời gian và địa điểm, chỉ cần nhấp chuột phải sử dụng thì cũng sẽ giống như đến các cửa hàng trong thành, và dĩ nhiên cũng phải trả một chi phí tương đương. Túi đồ nghề có thời hạn sử dụng là một tuần, thời gian sẽ tính từ khi bắt đầu mua, vì thế có mua nhiều cái cùng một lúc thì cũng không có tác dụng.", 0)
end

function tg_sure2xiulibao(nTongID, nWorkshopID)
	local bPause = TONG_GetPauseState(nTongID)
	if (bPause == 1) then
		Say("<#>Thật đáng tiếc, Thiên công phường đang tạm ngừng hoạt động. Ngân sách chiến bị cần tăng đủ chi phí bảo trì hàng tuần, thì 12h đêm cùng ngày Tác phường mới hoạt động trở lại.", 0)
		Msg2Player("Tác phường đang tạm ngừng hoạt động.")
		return
	end
	local szTongName , nTongID = GetTongName()
	if (nTongID == 0) then
		Say("<#>Ngươi chưa gia nhập bang, tìm đến ta có việc gì?", 0)
		return 
	end
	local nUseLevel = TWS_GetUseLevel(nTongID, nWorkshopID)	--获得使用等级
	if (nUseLevel < 4) then
		Say("<#>Đẳng cấp sử dụng Thiên công phường chưa đủ cấp 4, không thể nhận được bang vật.", 0)
		Msg2Player("Đẳng cấp sử dụng tác phường chưa đủ cấp 4, không thể sử dụng chức năng này.không thể sử dụng chức năng này")
		return
	end
	if (GetContribution() < VALUE_XIULIBAO_CONTRIBUTION or AddContribution(-VALUE_XIULIBAO_CONTRIBUTION) ~= 1)then
		Say("Thật đáng tiếc, điểm cống hiến không đủ <color=yellow>"..VALUE_XIULIBAO_CONTRIBUTION.."<color> điểm, không thể đổi lấy bang vật.", 0)
		Msg2Player("Điểm cống hiến cá nhân không đủ, không thể sử dụng chức năng này.")
		return 0
	end
	local nItemIndex = AddItem(6,1,1084,1,1,0);
	local nTime = GetCurServerTime() + 7 * 24 * 60 * 60;
	local nDate = FormatTime2Number(nTime);
	local nYear = floor(nDate/100000000);
	local nMMDD = floor( mod(nDate, 100000000) / 10000 );
	local nHour = floor( mod(nDate, 10000) / 100 );
	SetSpecItemParam(nItemIndex, 1, nTime);
	SetSpecItemParam(nItemIndex, 2, nYear);
	SetSpecItemParam(nItemIndex, 3, nMMDD);
	SetSpecItemParam(nItemIndex, 4, nHour);
	SyncItem(nItemIndex);
	Msg2Player("Đổi được 1 Túi đồ nghề, thời gian sử dụng còn lại là 7 ngày.")
	Say("Đổi được 1 Túi đồ nghề, thời gian sử dụng còn lại là 7 ngày.", 0)
end
--------
function MAINTAIN_R(nTongID, nWorkshopID) --日常天工
	if nWorkshopID <= 0 then
		return 0
	end	
	local eType = TWS_GetType(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	local nTotal = floor(aLevelCoef[nLevel]*(TONG_GetMemberCount(nTongID)))
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, nTotal) --初始化日产出价值量
	return 1
end

function USE_R(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if nLevel < 1 then
		return 0
	end
	local nLeft = TWS_GetDayOutput(nTongID, nWorkshopID)
	if (TWS_IsOpen(nTongID, nWorkshopID) ~= 1 or nLeft <= 0) then
		return 0
	end
	return 1
end

function USE_G_1(nTongID, nWorkshopID)
	ws_main(nTongID, nWorkshopID)
end

function repair_ok1(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	TWS_ApplyUse(nTongID, nWorkshopID, 1)
end

function repair_ok2(nTongID, nWorkshopID)
	if (TWS_GetDayOutput(nTongID, nWorkshopID) <= 0) then
		Say("<#>Tổng quản Thiên công phường: Hôm nay bận việc quá, không thể giúp ngươi sửa gia cố trang bị, ngày mai hãy đến nhé!", 0)
		return 0;
	end
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	TWS_ApplyUse(nTongID, nWorkshopID, 2)
end

function USE_G_2(nTongID, nWorkshopID, nUse)
	TRepair("RepairCallBack(%d,%d,%d,"..nTongID..","..nWorkshopID..","..nUse..")")
end

function CommonRepair(nItemIdx, nPrice, nItemPrice, nTongID, nWorkshopID)
	local nMaxDur = GetMaxDurability(nItemIdx)
	local nFixDur = nMaxDur - GetCurDurability(nItemIdx)
	if (nFixDur <= 0)then
		return
	end	
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	local quality = GetItemQuality(nItemIdx)
	local nRepairLevel = aLevelRepairLevel[nLevel]
	if (nRepairLevel < 2)then
		if (quality ~= 0)then
			Say("<#>Tổng quản Thiên công phường: Đẳng cấp Thiên công phường hiện tại không thể sửa chửa trang bị này.", 0)
			return
		end
	elseif (nRepairLevel < 3)then
		if (quality == 1 or quality == 4)then
			Say("<#>Tổng quản Thiên công phường: Đẳng cấp Thiên công phường hiện tại không thể sửa chửa trang bị này.", 0)
			return
		end
	end
	
	if quality == 4 then
		Say("<#>Tổng quản thiên công phường: Trang bị bạch kim không thể sửa được.", 0)
		return
	end
		
	-- 黄金装备修理价格公式调整为：100*(装备等级^2)/每点耐久度	
	if (quality == 1)then
		local nItemLevel = GetItemLevel(nItemIdx);
		--每耐久度的价格
		local nDurPrice = 100 * nItemLevel * nItemLevel
		local nCheapPrice = nDurPrice * nFixDur * aLevelRepairScale[nLevel]/100;
		local nCostlyPrice = nCheapPrice * 3; -- 简修的三倍
		local nCostContribution = floor(nCheapPrice * (100-aLevelRepairScale[nLevel])/100/10000 + 0.5)
		if (nCostContribution <= 0)then
			nCostContribution = 1
		end
		local nLostDur = floor(nFixDur / 10);
		if (nLostDur < 1) then
			nLostDur = 1;
		end
		Say("Tổng quản Thiên công phường: <#>", 3, "Sửa kỹ: "..nCostlyPrice.." lượng, tiêu hao điểm cống hiến:  "..(nCostContribution*3).."điểm/#Costly_Repair("..
			nTongID..","..nWorkshopID..","..nItemIdx..","..nCostlyPrice..","..(nCostContribution*3)..")", 
		"Sửa đơn giản: "..nCheapPrice.." lượng, tiêu hao điểm cống hiến:  "..nCostContribution.." điểm, độ bền giảm "..nLostDur.."điểm/#Cheap_Repair("..
			nTongID..","..nWorkshopID..","..nItemIdx..","..nCheapPrice..","..nCostContribution..")", "Không cần đâu/cancel")
		return	
	end
	
	local nCostlyPrice = floor(nPrice * aLevelRepairScale[nLevel]/100)
	local nCostContribution = floor(nPrice * (100-aLevelRepairScale[nLevel])/100/10000 + 0.5)
	if (nCostContribution <= 0)then
		nCostContribution = 1
	end
	Say("<#>Tổng quản Thiên công phường: Sửa chữa trang bị này cần tiêu hao:  "..nCostlyPrice.." lượng, tiêu hao điểm cống hiến: <color=yellow>"..nCostContribution.."<color> điểm, ngươi đồng ý không?", 2, "Sửa chữa/#TG_Repair("..
		nTongID..","..nWorkshopID..","..nItemIdx..","..nCostlyPrice..","..nCostContribution..")", "Không cần đâu/cancel")
end

function EnhanceRepair(nItemIdx, nPrice, nItemPrice, nTongID, nWorkshopID)
	local nMaxDur = GetMaxDurability(nItemIdx)
	local nCurDur = GetCurDurability(nItemIdx)
	local nFixDur = nMaxDur - nCurDur
	_dbgMsg("Giá trị lượng còn lại"..TWS_GetDayOutput(nTongID, nWorkshopID))
	if (TWS_GetDayOutput(nTongID, nWorkshopID) <= 0)then
		Say("<#>Tổng quản Thiên công phường: Hôm nay bận việc quá, không thể giúp ngươi sửa gia cố, ngày mai hãy đến nhé!", 0)
		return
	end
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	local quality = GetItemQuality(nItemIdx)
	local nRepairLevel = aLevelRepairLevel[nLevel]
	if (nRepairLevel < 2)then
		if (quality ~= 0)then
			Say("<#>Tổng quản Thiên công phường: Đẳng cấp Thiên công phường hiện tại không thể sửa chửa trang bị này.", 0)
			return
		end
	elseif (nRepairLevel < 3)then
		if (quality == 1 or quality == 4)then
			Say("<#>Tổng quản Thiên công phường: Đẳng cấp Thiên công phường hiện tại không thể sửa chửa trang bị này.", 0)
			return
		end
	end
	
	if quality == 4 then
		Say("<#>Tổng quản thiên công phường: Trang bị bạch kim không thể sửa được.", 0)
		return
	end
	
	local nDurPrice = GetRepairDurPrice(nItemIdx);
	--强化修理加成的价值
	if (nPrice < 0)then
		nPrice = 0
	end
	local nDstDur = floor(nMaxDur * (1+aLevelEnhanceAdd[nLevel]/100))
	if (nDstDur > 255) then
		nDstDur = 255;
	end
	if (nCurDur > nMaxDur)then
		nFixDur = floor(nDstDur - nCurDur)
	else
		nFixDur = floor(nDstDur - nMaxDur)
	end
	if (nFixDur <= 0)then
		Say("<#>Tổng quản Thiên công phường: Trang bị này không thể gia cố nữa!", 0)
		return
	end	
	local nEnhancePrice = nDurPrice * nFixDur * 1.5
	nPrice = nPrice + nEnhancePrice
	-- 黄金装备修理价格公式调整为：100*(装备等级^2)/每点耐久度	
	if (quality == 1)then
		nFixDur = nMaxDur - nCurDur
		if (nFixDur < 0)then
			nFixDur = 0
		end
--		if (GetOrgMaxDurability(nItemIdx) ~= nMaxDur)then
--			Say("<#>天工坊总管：最大耐久度有损失的装备不能强化修理！")
--			return
--		end
		local nItemLevel = GetItemLevel(nItemIdx);
		--每耐久度的价格
		local nDurPrice = 100 * nItemLevel * nItemLevel
		--普通修理应需价格
		local nCheapPrice = nDurPrice * nFixDur;
		--强化修理
		if (nCurDur > nMaxDur)then
			nFixDur = floor(nDstDur - nCurDur)
		else
			nFixDur = floor(nDstDur - nMaxDur)
		end	
		if (nFixDur <= 0)then
			Say("<#>Tổng quản Thiên công phường: Trang bị này không thể gia cố nữa!", 0)
			return
		end	
		--加上强化所需价格
		local nEnhancePrice = nDurPrice * nFixDur * 1.5
		--强化修理都按精修的价格算	
		nEnhancePrice = nEnhancePrice*3	
		--总价
		nCheapPrice = nCheapPrice *3 + nEnhancePrice
		--打折后
		local nPayPrice = floor(nCheapPrice * aLevelRepairScale[nLevel]/100)
		local nCostContribution = floor(nCheapPrice * (100-aLevelRepairScale[nLevel])/100/10000 + 0.5)
		if (nCostContribution <= 0)then
			nCostContribution = 1
		end
		Say("<#>Tổng quản Thiên công phường: Sửa gia cố trang bị này cần tiêu phí: "..nPayPrice.." lượng, tiêu hao điểm cống hiến: <color=yellow>"..nCostContribution..
		"<color> điểm, sau khi gia cố, độ bền của trang bị là "..nDstDur, 2, "Sửa chữa/#EH_Costly_Repair("..
			nTongID..","..nWorkshopID..","..nItemIdx..","..nPayPrice..
				","..nCostContribution..","..nEnhancePrice..")", "Không cần đâu/cancel")
		return	
	end	
	local nCostlyPrice = floor(nPrice * aLevelRepairScale[nLevel]/100)
	local nCostContribution = floor(nPrice * (100-aLevelRepairScale[nLevel])/100/10000 + 0.5)
	if (nCostContribution <= 0)then
		nCostContribution = 1
	end
	Say("<#>Tổng quản Thiên công phường: Sửa gia cố trang bị này cần tiêu phí: "..nCostlyPrice.." lượng, tiêu hao điểm cống hiến: <color=yellow>"..nCostContribution.."<color> điểm, sau khi gia cố, độ bền của trang bị là "..nDstDur, 2, "Sửa chữa/#Enhance_Repair("..
		nTongID..","..nWorkshopID..","..nItemIdx..","..nCostlyPrice..
			","..nCostContribution..","..nEnhancePrice..")", "Không cần đâu/cancel")
end

function RepairCallBack(nItemIdx, nPrice, nItemPrice, nTongID, nWorkshopID, nUse)
	if (nUse == 1)then
		CommonRepair(nItemIdx, nPrice, nItemPrice, nTongID, nWorkshopID)
	elseif (nUse == 2)then
		EnhanceRepair(nItemIdx, nPrice, nItemPrice, nTongID, nWorkshopID)
	end
end

function TG_Repair(nTongID, nWorkshopID, nItemIdx, nCostPrice, nCostContribution)
	if (GetCash() < nCostPrice) then
		Say("<#>Tổng quản Thiên công phường: Ngân lượng không đủ, có đủ rồi hãy quay lại tìm ta!", 0)
		return
	end
	if (GetContribution() < nCostContribution) then
		Say("<#>Tổng quản Thiên công phường: Điểm cống hiến không đủ, hãy góp sức cho bang hội trước đã!", 0)
		return
	end
	Pay(nCostPrice)
	AddContribution(-nCostContribution)
	SetCurDurability(nItemIdx, GetMaxDurability(nItemIdx))
	--TWS_ApplyAddDayOutput(nTongID, nWorkshopID, nCostContribution)
end

function Enhance_Repair(nTongID, nWorkshopID, nItemIdx, nCostPrice, nCostContribution, nEnhancePrice)
	if (GetCash() < nCostPrice) then
		Say("<#>Tổng quản Thiên công phường: Ngân lượng không đủ, có đủ rồi hãy quay lại tìm ta!", 0)
		return
	end
	if (GetContribution() < nCostContribution) then
		Say("<#>Tổng quản Thiên công phường: Điểm cống hiến không đủ, hãy góp sức cho bang hội trước đã!", 0)
		return
	end
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if (nLevel < 1)then
		return
	end	
	Pay(nCostPrice)
	AddContribution(-nCostContribution)
	EH_SetCurDurability(nItemIdx, GetMaxDurability(nItemIdx) * (1+aLevelEnhanceAdd[nLevel]/100))
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, -nEnhancePrice)
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_WSCONSUME, (nEnhancePrice+5000)/10000)
end
--精修
function Costly_Repair(nTongID, nWorkshopID, nItemIdx, nCostPrice, nCostContribution)
	local nCurMaxDur = GetMaxDurability(nItemIdx)
	if (GetContribution() < nCostContribution)then
		Say("<#>Tổng quản Thiên công phường: Điểm cống hiến không đủ, hãy góp sức cho bang hội trước đã!", 0)
		return
	end
	if (GetCash() >= nCostPrice) then
		AddContribution(-nCostContribution)
		Pay(nCostPrice)
		-- Msg2Player("修复装备！")
		SetCurDurability(nItemIdx, nCurMaxDur)
		--TWS_ApplyAddDayOutput(nTongID, nWorkshopID, nCostContribution)
		WriteLog(date("%H%M%S")..":"..GetAccount().."("..GetName()..") sử dụng ("..nCostPrice..") lượng, ("..nCostContribution..") điểm cống hiến, sửa kỹ trang bị Hoàng Kim (ItemGenTime:"..GetItemGenTime(nItemIdx).." CurDur:"..nCurMaxDur..")");
	else
		Say("<#>Tổng quản Thiên công phường: Ngân lượng không đủ, có đủ rồi hãy quay lại tìm ta!", 0)
		return
	end
end
--简修
function Cheap_Repair(nTongID, nWorkshopID, nItemIdx, nCostPrice, nCostContribution)
	local nCurMaxDur = GetMaxDurability(nItemIdx)
	if (GetContribution() < nCostContribution)then
		Say("<#>Tổng quản Thiên công phường: Điểm cống hiến không đủ, hãy góp sức cho bang hội trước đã!", 0)
		return
	end
	local nFixDur = nCurMaxDur - GetCurDurability(nItemIdx)
	local nLostDur = floor(nFixDur / 10);
	if (nLostDur < 1) then
		nLostDur = 1;
	end	
	if (GetCash() >= nCostPrice) then
		Pay(nCostPrice)
		AddContribution(-nCostContribution)
		local nFixMaxDur = nCurMaxDur - nLostDur;
		SetMaxDurability(nItemIdx, nFixMaxDur);
		SetCurDurability(nItemIdx, nFixMaxDur);
		--TWS_ApplyAddDayOutput(nTongID, nWorkshopID, nCostContribution)
		WriteLog(date("%H%M%S")..":"..GetAccount().."("..GetName()..") sử dụng ("..nCostPrice..") lượng, "..nCostContribution.." điểm cống hiến, sửa đơn giản trang bị Hoàng Kim (ItemGenTime:"..GetItemGenTime(nItemIdx).." CurDur:"..nFixMaxDur..") , độ bền lớn nhất giảm xuống, "..nLostDur.."điểm");
	else
		Say("<#>Tổng quản Thiên công phường: Ngân lượng không đủ, có đủ rồi hãy quay lại tìm ta!", 0)
		return
	end
end
--强化精修
function EH_Costly_Repair(nTongID, nWorkshopID, nItemIdx, nCostPrice, nCostContribution, nEnhancePrice)
	local nCurMaxDur = GetMaxDurability(nItemIdx)
	if (GetContribution() < nCostContribution)then
		Say("<#>Tổng quản Thiên công phường: Điểm cống hiến không đủ, hãy góp sức cho bang hội trước đã!", 0)
		return
	end
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if (nLevel < 1)then
		return
	end	
	if (GetCash() >= nCostPrice) then
		AddContribution(-nCostContribution)
		Pay(nCostPrice)
		-- Msg2Player("修复装备！")
		EH_SetCurDurability(nItemIdx, nCurMaxDur* (1+aLevelEnhanceAdd[nLevel]/100))
		TWS_ApplyAddDayOutput(nTongID, nWorkshopID, -nEnhancePrice)
		TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_WSCONSUME, (nEnhancePrice+5000)/10000)
		WriteLog(date("%H%M%S")..":"..GetAccount().."("..GetName()..") sử dụng ("..nCostPrice..") lượng, ("..nCostContribution..") điểm cống hiến, sửa gia cố trang bị Hoàng Kim (ItemGenTime:"..GetItemGenTime(nItemIdx).." CurDur:"..nCurMaxDur..")");
	else
		Say("<#>Tổng quản Thiên công phường: Ngân lượng không đủ, có đủ rồi hãy quay lại tìm ta!", 0)
		return
	end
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
	local nScale  --当前维修装备打折数
	local dAdvanceRepairCount	--当前每日强化修理总量提高
	local nAdvanceEnhance --当前强化修理耐久度超过上限的百分比
	local szRepairKind --当前可维修的装备品种
	if (nWorkshopID ~= 0)then
		bOpen = TWS_IsOpen(nTongID, nWorkshopID) 
		bPause = TONG_GetPauseState(nTongID) 
		nCurLevel = TWS_GetLevel(nTongID, nWorkshopID) 
		nUseLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
		nOpenFund = wsGetOpenCost(nTongID, nType, nUseLevel) 
		nMaintainFund = wsGetMaintainCost(nTongID, nType, nUseLevel, bOpen)  
		if(nUseLevel > 0)then
			nScale = format("%.1f",aLevelRepairScale[nUseLevel] / 10)
			dAdvanceRepairCount = format("%.2f", aLevelCoef[nUseLevel] / aLevelCoef[1])
			nAdvanceEnhance = aLevelEnhanceAdd[nUseLevel]
			if(aLevelRepairLevel[nUseLevel] == 1) then
				szRepairKind = "<color=white>Trang bị trắng<color>, <color=water>trang bị xanh<color>"
			elseif(aLevelRepairLevel[nUseLevel] == 2) then
				szRepairKind = "<color=white>Trang bị trắng<color>, <color=water>trang bị xanh<color>, <color=Violet>trang bị tím<color>"
			else
				szRepairKind = "<color=white>Trang bị trắng<color>, <color=water>trang bị xanh<color>, <color=Violet>trang bị tím<color>, <color=gold>trang bị Hoàng Kim<color>"
			end
		else
			nScale = "--"
			dAdvanceRepairCount = "--"
			nAdvanceEnhance = "--"
			szRepairKind = "--"
		end
	else	--作坊未建立时只显示下一级信息
		nCurLevel = 0
		bOpen = 1
		nUseLevel = 0
	end
	--下级信息
	local nUpgradeCostFund, nNextMaintainFund, nNextScale, nNextOpenFund, dNextAdvanceRepairCount,nNextAdvanceEnhance,szNextRepairKind
	if (nCurLevel < wsGetMaxLevel(nTongID, nType))then		
		nUpgradeCostFund = wsGetUpgradeCostFund(nTongID, nType, nCurLevel)  --升级消耗
	else
		nUpgradeCostFund = "--"
	end
	if (nUseLevel < wsGetMaxLevel(nTongID, nType))then
		nNextMaintainFund = wsGetMaintainCost(nTongID, nType, nUseLevel+1, bOpen)  --下级维护消耗
		nNextOpenFund = wsGetOpenCost(nTongID, nType, nUseLevel+1) 	--下级开启消耗
		nNextScale = format("%.1f",aLevelRepairScale[nUseLevel + 1] / 10) --下级维修装备打折数
		dNextAdvanceRepairCount = format("%.2f", aLevelCoef[nUseLevel + 1] / aLevelCoef[1]) --下级每日强化修理总量提高
		nNextAdvanceEnhance = aLevelEnhanceAdd[nUseLevel + 1]
		if(aLevelRepairLevel[nUseLevel + 1] == 1) then
			szNextRepairKind = "<color=white>Trang bị trắng<color>, <color=water>trang bị xanh<color>"
		elseif(aLevelRepairLevel[nUseLevel + 1] == 2) then
			szNextRepairKind = "<color=white>Trang bị trắng<color>, <color=water>trang bị xanh<color>, <color=Violet>trang bị tím<color>"
		else
			szNextRepairKind = "<color=white>Trang bị trắng<color>, <color=water>trang bị xanh<color>, <color=Violet>trang bị tím<color>, <color=gold>trang bị Hoàng Kim<color>"
		end
	else		
		nNextMaintainFund = "--"
		nNextOpenFund = "--"
		nNextScale = "--"
		dNextAdvanceRepairCount = "--"
		szNextRepairKind = "<color=Violet>--<color>"
		nNextAdvanceEnhance = "--"
	end
	if (nWorkshopID ~= 0)then
		local state 
		if bPause == 1 then state="<color=yellow>Tạm ngừng" elseif bOpen == 1 then state="<color=green>Khai mở" else state="<color=red>Đóng cửa" end
		local szMsg = "Trạng thái tác phường: "..state.."<color>\n"..
			"Đẳng cấp tác phường: <color=gold>"..nCurLevel.."<color>\n"..
			"Đẳng cấp sử dụng hiện tại: <color=gold>"..nUseLevel.."<color>\n"..
			"Chủng loại trang bị có thể sửa chữa: "..szRepairKind.."\n"..
			"Điểm ưu đãi sửa chữa: <color=gold>"..nScale.."<color> phần trăm\n"..
			"Sửa gia cố độ bền vượt giới hạn: <color=gold>"..nAdvanceEnhance.."%<color>\n"..
			"Mỗi ngày tổng lượng sửa gia cố tăng lên: <color=gold>"..dAdvanceRepairCount.."<color> lần\n"..		
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=gold>"..nMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=gold>"..nOpenFund.." vạn<color>\n"..
			"Ngân sách kiến thiết để nâng cấp: <color=gold>"..nUpgradeCostFund.." vạn<color>\n"..
			"<color=green>Đẳng cấp sử dụng kế tiếp <color>\n"..
			"<color=water>Chủng loại có thể sửa chữa: "..szNextRepairKind.."\n"..
			"Điểm ưu đãi sửa chữa: <color=Violet>"..nNextScale.."<color> phần trăm\n"..
			"Sửa gia cố độ bền vượt giới hạn: <color=Violet>"..nNextAdvanceEnhance.."%<color>\n"..
			"Mỗi ngày tổng lượng sửa gia cố tăng lên: <color=Violet>"..dNextAdvanceRepairCount.."<color> lần\n"..	
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=Violet>"..nNextMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=Violet>"..nNextOpenFund.." vạn<color>\n"
		return szMsg
	else
		local szMsg = "Trạng thái tác phường: <color=water>Chưa thành lập<color>\n"..
			"Ngân sách kiến thết cần để xây dựng: <color=gold>"..nUpgradeCostFund.." vạn<color>\n"..
			"<color=green>Đẳng cấp kế tiếp <color>\n"..
			"<color=water>Chủng loại có thể sửa chữa: "..szNextRepairKind.."\n"..
			"Điểm ưu đãi sửa chữa: <color=Violet>"..nNextScale.."<color> phần trăm\n"..
			"Sửa gia cố độ bền vượt giới hạn: <color=Violet>"..nNextAdvanceEnhance.."%<color>\n"..
			"Mỗi ngày tổng lượng sửa gia cố tăng lên: <color=Violet>"..dNextAdvanceRepairCount.."<color> lần\n"..	
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=Violet>"..nNextMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=Violet>"..nNextOpenFund.." vạn<color>\n"
		return szMsg
	end
end

end