Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\hieuthuoc\\allhieuthuoc.lua")
Include("\\script\\lib\\alonelib.lua");

function main()
if TatNPCHieuThuocAllThanh == 1 and ScriptMuaThuoc ~= 1 then
	Talk(1,"","Tính năng này hiện tại đang tạm đóng!")
	return 1
elseif TatNPCHieuThuocAllThanh == 1 and ScriptMuaThuoc == 1 then
	local tbOpt = {
		{"Giao Dịch",scripthieuthuocall},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua thuốc gì?<color>", tbOpt)
else
	Say("<color=green>Hiệu thuốc<color>: Vi Sơn đảo là nơi dễ ra khó vào. Nếu muốn sống lâu hơn trên đó, hãy mua một ít thuốc của ta đi!"..Note("hieuthuoc_visondao"), 2, "Giao dịch/yes", NOTTRADE)
end
end

function yes()
	Sale(100);
end