Include("\\script\\tong\\workshop\\ws_liwu.lua")
function main()
	local szTongName, nTongID = GetTongName()
	if nTongID == 0 then
		Say("<#>Tổng quản Lễ phẩm phường: Ngươi chưa gia nhập bang, tìm ta có việc gì?", 0)
		return
	end
	local nTypeID = wsGetTypeID(NAME_LIWU)
	local nWorkshopID = TWS_GetFirstWorkshop(nTongID, nTypeID)
	USE_G_1(nTongID, nWorkshopID)
end