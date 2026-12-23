Include("\\script\\tong\\workshop\\ws_tiangong.lua")
function main()
	local szTongName, nTongID = GetTongName()
	if nTongID == 0 then
		Say("<#>Ngươi chưa gia nhập bang, tìm đến ta có việc gì?", 0)
		return
	end	
	local nTypeID = wsGetTypeID(NAME_TIANGONG)
	local nWorkshopID = TWS_GetFirstWorkshop(nTongID, nTypeID)
	USE_G_1(nTongID, nWorkshopID)
end