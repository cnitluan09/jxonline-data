Include("\\script\\tong\\workshop\\ws_bingjia.lua")
function main()
	local szTongName, nTongID = GetTongName()
	if nTongID == 0 then
		Say("<#>Ngươi chưa gia nhập bang, tìm đến ta có việc gì?", 0)
		return
	end	
	local nTypeID = wsGetTypeID(NAME_BINGJIA)
	local nWorkshopID = TWS_GetFirstWorkshop(nTongID, nTypeID)
	USE_G_1(nTongID, nWorkshopID)
end
