Include("\\script\\lib\\log.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
IncludeLib("SETTING");
if MODEL_GAMESERVER == 1 then
	IncludeLib("TONG")
	Include("\\script\\tong\\tong_header.lua")
end

function  main()
	if PlayerFunLib:VnCheckInCity("default") ~= 1 then
		return 1
	end
	local nBuildFund = 10000
	local _, nTongID = GetTongName()
	if(nTongID == 0) then
		Msg2Player("Chưa gia nhập bang hội, không thể sử dụng đạo cụ này.");
		return 1
	end
	local figure = TONGM_GetFigure(nTongID, GetName())
	if (figure == TONG_MASTER)then
		TONG_ApplyAddWarBuildFund(nTongID, nBuildFund)		
		Msg2Player(format("Nạp thành công %d điểm Chiến bị", nBuildFund))
		%tbLog:PlayerAwardLog("ChienBiDaiLebao", "SuDungVatPhamNhanDuoc10000diemChienBi")
		return 0;
	else
		Msg2Player("Không phải là bang chủ, không thể sử dụng đạo cụ này.");
		return 1
	end
end