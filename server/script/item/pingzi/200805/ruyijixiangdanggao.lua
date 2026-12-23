Include("\\script\\lib\\awardtemplet.lua")
Include ("\\script\\lib\\pay.lua")
Include("\\script\\event\\pingzi\\200805\\head.lua")
ruyijixiangdangao_tbItemList= 

{
	[1761] = {szName="Bánh Kem Như ý", nExp = 1500000 },
	[1762] = {szName="Bánh Kem Cát Tường", nExp = 3000000 },

}

function main(nItemIndex)
	pingzi0805:ResetTask()
	local nItemData	= 20080731;	
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	local nCurExp = GetTask(pingzi0805.TSK_ExpLimit)
	if nDate > nItemData then
		Msg2Player("Vật phẩm quá hạn sử dụng, tự động mất đi.")
		return 0;
	end
	
	local _, _, nId	= GetItemProp(nItemIndex);

	if GetLevel() < 50 or IsCharged() == 0 then
		Say("Người chơi cấp trên 50 đã nạp thẻ mới có thể sử dụng.", 0)
		return 1;
	end
	
	if nCurExp >= pingzi0805.nMaxExpLimit then
		Say("Đã đạt đến giới hạn kinh nghiệm của lần hoạt động này, không thể tiếp tục sử dụng.", 0)
		return 1
	end
	local tbItem = ruyijixiangdangao_tbItemList[nId]
	tbAwardTemplet:GiveAwardByList(tbItem, "Bánh kem chúc mừng VLTK tròn 3 tuổi.")
	SetTask(pingzi0805.TSK_ExpLimit, nCurExp + tbItem.nExp)
	return 0
end

function GetDesc(nItemIndex)
	local nYear		= 2008
	local nMonth	= 07
	local nDay		= 31
	if nYear == 0 and nMonth == 0 and nDay == 0 then
		return "<color=red>Vật phẩm này đã quá hạn sử dụng<color>"
	end
	return format("<color=green>Thời hạn sử dụng: %d-%d-%d<color>",nDay, nMonth, nYear)
end