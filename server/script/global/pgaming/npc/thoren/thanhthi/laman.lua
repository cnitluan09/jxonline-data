Include("\\script\\lib\\alonelib.lua");
Include("\\script\\global\\global_tiejiang.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\thoren\\allthoren.lua")

TIEJIANG_DIALOG = "<dec><npc>Gian hàng thợ rèn này là do ông tổ ta truyền lại, tại Lâm An này không người nào không biết, xin hỏi đại hiệp muốn mua món đồ nào?";
function main()
if TatNPCThoRenAllThanh == 1 and ScriptMuaTBThoRen ~= 1 then
	Talk(1,"","Tính năng này hiện tại đang tạm đóng!")
	return 1
elseif TatNPCThoRenAllThanh == 1 and ScriptMuaTBThoRen == 1 then
	local tbOpt = {
		{"Giao Dịch",scriptthorenall},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
else
	tiejiang_city(TIEJIANG_DIALOG..Note("thoren_laman"));
end
end;


function yes()
	Sale(1);
end;

