Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\EventThangLong1000\\npc\\exchangitem\\exchangeitem.lua")
-- [stripped post-SHXT] Include("\\script\\vng_event\\event_thang_long\\Event_1000_ThangLong.lua") --1000 nam Thang Long
Include("\\script\\EventThangLong1000\\head.lua")
function main()
	if (Event1000_ActiveDate() ~= 1) then
 		Talk(1,"","Hoạt động 1000 năm Thăng Long đã kết thúc rồi !")
 		return
 	end
	local tbOpp = {}
	local str = "<#> Xin hỏi, Ta có thể giúp gì cho đại hiệp ?";
	--tinsert(tbOpp,"Ta muốn giao nộp cổ vật/DeliverPro");
	tinsert(tbOpp,"Ta đến ghép vật phẩm/Event1000_ExChangeItem_main");
	tinsert(tbOpp,"Ta đến mua Thăng Thiên Lệnh (trung)/ShopTrungLong");
	
	local nHour = tonumber(GetLocalDate("%H%M"))
	if (nHour >= 1200 and nHour <= 1400) then
		tinsert(tbOpp, "Ta muốn nhận phần thưởng 1000 năm Thăng Long/#EventThangLong:GetAward(1)")
	end
	
	if (nHour >= 2000 and nHour <= 2200) then
		tinsert(tbOpp, "Ta muốn nhận phần thưởng 1000 năm Thăng Long/#EventThangLong:GetAward(2)")
	end
	tinsert(tbOpp, "Ta muốn giao nộp 10 Công Trạng Lệnh/#EventThangLong:GiveItem()")
	tinsert(tbOpp, "Ta muốn xem số lượng Công Trạng Lệnh đã giao nộp/#EventThangLong:ViewTotalDragonItem()")	
	
	
	
	tinsert(tbOpp, "<#>Thoát/OnCancel")
	if ( getn( tbOpp ) == 0 ) then
		Say(str, 0);
		return
	end;
	Say( str, getn( tbOpp ), tbOpp )
end


function ShopTrungLong()
	AskClientForNumber("GetTrungLong",1,50,"<#>Nhập số lượng cần mua")
end
function GetTrungLong(nCount)
	local nSum = nCount * 50000
	if (GetCash() < nSum) then
		Talk(1,"","Đại hiệp không đủ ngân lượng, xin kiểm tra lại !")
		return
	end
	Pay(nSum)
	local nItemIndex = AddStackItem(nCount, 6, 1, 30050, 1, 0, 0)
	ITEM_SetExpiredTime(nItemIndex, 20101025);
	SyncItem(nItemIndex)
	Msg2Player(format("Đại hiệp nhận được %d Thăng Thiên Lệnh (trung)", nCount))
	WriteLog(format(date("%Y%m%d %H%M%S").."\t".."Event 1000 Năm Thăng Long"..GetAccount().."\t"..GetName().."\t".."Mua thành công %d Trung Long ",nCount))
end

function OnCancel()
end 