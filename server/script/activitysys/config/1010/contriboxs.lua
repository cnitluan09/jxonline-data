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
	local nBuildFund = 20000
	local _, nTongID = GetTongName()
	if(nTongID == 0) then
		Msg2Player("Chưa gia nhập bang hội, không thể sử dụng đạo cụ này.");
		return 1
	end
	AddContribution(nBuildFund)
	Msg2Player(format("Bạn nhận được %d điểm cống hiến cá nhân", nBuildFund))
	%tbLog:PlayerAwardLog("CongHienDaiLebao", "SuDungVatPhamNhanDuoc20000000diemCongHien")
	return 0
end