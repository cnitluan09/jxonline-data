Include("\\script\\event\\wulin_final_match\\createleague.lua")IncludeLib("ITEM")
function main( nItemIdx )
	local curzoneid = wl_zonename2zoneid(GetTong())
	local zoneid =  ITEM_GetItemExParam(nItemIdx,1)
	if ( zoneid ~= curzoneid or zoneid == 0 ) then
		Say("Tấm phiếu này hình như không phải khu vực bạn đang ở, không thể sử dụng.", 0)
		return 1
	end
	local matchtype = ITEM_GetItemExParam(nItemIdx,2)
	Say("Bạn muốn báo danh tham gia thi đấu ư?", 2, "Ta muốn lập nhóm "..TAB_TICKETINFO[matchtype][1].."/#wl_createleague("..matchtype..")", "Tạm thời không báo danh, để khi khác vậy!/OnCancel")
	return 1;
end