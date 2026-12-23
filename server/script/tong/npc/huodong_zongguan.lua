Include("\\script\\tong\\workshop\\ws_huodong.lua")
function main()
	local szTongName, nTongID = GetTongName()
	if nTongID == 0 then
		Say("<#>Tổng quản hoạt động: Ngươi chưa gia nhập bang, đến tìm ta có việc gì?", 0)
		return
	end	
	local nTypeID = wsGetTypeID(NAME_HUODONG)
	local nWorkshopID = TWS_GetFirstWorkshop(nTongID, nTypeID)
	USE_G_1(nTongID, nWorkshopID)
end