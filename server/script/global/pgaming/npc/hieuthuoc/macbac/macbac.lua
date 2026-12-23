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
	Say("<color=green>Hiệu thuốc<color>: Tuy nơi này là cực Bắc nhưng cũng có những loại dược quí hiếm do thiên nhiên ban tặng, lần này ta phải kiếm lại chút đỉnh, vị khách quan này anh muốn mua gì?"..Note("hieuthuoc_macbacthaonguyen"), 2, "Giao dịch/yes", NOTTRADE);
end
end

function yes()
	Sale(100);
end;