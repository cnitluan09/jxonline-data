Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\EventThangLong1000\\head.lua")
tbCTL = 
{
	{szName = "Công Trạng Lệnh", tbProp = {6,1, 30048,1,0,0}, nExpiredTime = 20101025, nCount = 1},
}
function main(nItemIndex)
	local nItemData	= tonumber(FormatTime2String("%Y%m%d%H%M",ITEM_GetExpiredTime(nItemIndex)));
	local nDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	if nDate > nItemData then
		Msg2Player("Vật phẩm quá hạn sử dụng, tự động mất đi.")
		return 0;
	end
	if (GetLevel() < 50) then
		Talk(1, "", "Đẳng cấp nhỏ hơn 50 không thể sử dụng !");
		return 1
	end
	if CalcFreeItemCellCount() < 10 then
			Talk(1, "", "Hành trang không đủ 10 ô trống.");
			return 1
	end
	local nGenre, nDetailType, nPartType = GetItemProp(nItemIndex)
	if (nPartType == 30052) then
		TieuLongControl()
	else
		TrungDaiLongControl(nPartType)
	end
	
end

function TieuLongControl()
	if (GetTask(Task_Use_TieuLong) >= 1000) then
		Talk(1, "", "(Đã sử dụng tối đa vật phẩm này. Không thể sử dụng thêm được nữa !.");
		return 1
	end
	SetTask(Task_Use_TieuLong, GetTask(Task_Use_TieuLong) + 1)
	tbAwardTemplet:GiveAwardByList(tbCTL, "Event 1000 Năm Thăng Long, Use Tiểu Long");
	AddOwnExp(2000000)
	Msg2Player("Ban nhận được 2000000 điểm kinh nghiệm")
	WriteLog(date("%Y%m%d %H%M%S").."\t".."Event 1000 Năm Thăng Long"..GetAccount().."\t"..GetName().."\t".."Sử Dụng Tiểu Long nhận 2000000 điểm EXP ")
end
function TrungDaiLongControl(nPartType)
	if (GetTask(Task_Use_TrungDaiLong) >= 60000) then
		Talk(1, "", "(Đã sử dụng tối đa vật phẩm này. Không thể sử dụng thêm được nữa !.");
		return 1
	end
	if (nPartType == 30054) then--neu la dai long
		tbAwardTemplet:GiveAwardByList(tbCTL, "Event 1000 Năm Thăng Long, Use Đại Long");		
		tbAwardTemplet:GiveAwardByList(tbAwardItemUseDaiLong, "Event 1000 Năm Thăng Long");
		local nExp, nTaskValue = GetValueByRandom(tbAwardExp)
		SetTask(Task_Use_TrungDaiLong, GetTask(Task_Use_TrungDaiLong) + nTaskValue)
		AddOwnExp(nExp)
		Msg2Player(format("Đại hiệp nhận được %d điểm kinh nghiệm", nExp))
		WriteLog(date("%Y%m%d %H%M%S").."\t".."Event 1000 Năm Thăng Long"..GetAccount().."\t"..GetName().."\t".."Sử Dụng Trung Long nhận điểm EXP  " .. nExp)
	else
		SetTask(Task_Use_TrungDaiLong, GetTask(Task_Use_TrungDaiLong) + 20)
		AddOwnExp(2000000)
		Msg2Player("Đại hiệp nhận được 2000000 điểm kinh nghiệm !")
		WriteLog(date("%Y%m%d %H%M%S").."\t".."Event 1000 Năm Thăng Long"..GetAccount().."\t"..GetName().."\t".."Sử Dụng Trung Long nhận điểm EXP 2000000")
	end
	
	
end
