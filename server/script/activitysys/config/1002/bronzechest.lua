Include("\\script\\lib\\awardtemplet.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\VngTransLog.lua")

function main(nItemIdx)
	local tbSay = {
		format("Đồ Phổ Tử Mãng Khí Giới/#BronzeChest_GetAward(%d, %d)", nItemIdx, 1),
		format("Tử Mãng Lệnh/#BronzeChest_GetAward(%d, %d)", nItemIdx, 2),
		"Đóng/OnCancel",
	}
	Say("Xin hãy chọn phần thưởng:", getn(tbSay), tbSay)
	return 1
end

function BronzeChest_GetAward(nIdx, nSelectedOption)
	local tbBronzeChest = {
		{szName="Đồ Phổ Tử Mãng Khí Giới",tbProp={6,1,2723,1,0,0},nCount=1,
			CallBack = function(nItemIdx) %tbVngTransLog:Write("201107_EventNgoiSaoTuyet/", %nPromotionID, "SuDungDongBaoRuong", GetItemName(nItemIdx), 1) end},
		{szName="Tử Mãng Lệnh",tbProp={6,1,2350,1,0,0},nCount=1,
			CallBack = function(nItemIdx) %tbVngTransLog:Write("201107_EventNgoiSaoTuyet/", %nPromotionID, "SuDungDongBaoRuong", GetItemName(nItemIdx), 1) end},
	}
	local tbAward = tbBronzeChest[nSelectedOption]
	if not tbAward then 
		return
	end
	if IsMyItem(nIdx) ~= 1 or RemoveItemByIndex(nIdx) ~= 1 then
		return
	end
	tbAwardTemplet:Give(tbAward, 1, {"Event_NgoiSaoTuyet", "SuDungDongBaoRuong"})
end