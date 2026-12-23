Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\thoren\\allthoren.lua")

function main(sel)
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
	Uworld30 = GetByte(GetTask(30),2)
	if (GetFaction() == "gaibang") or (Uworld30 == 127) then
		Say("Đả cẩu Bổng của bổn bang đã vang danh thiên hạ. Tất cả các loại binh khí côn, roi, dây ở dây đều có đầy đủ cả ", 2, "Giao dịch/yes", "Không giao dịch/no")
	else
		Talk(1,"","Bang chủ có lệnh: Binh khí của bổn môn không được bán cho người ngoài")
	end
end
end

function yes()
	Sale(72)
end;

function no()
end;
