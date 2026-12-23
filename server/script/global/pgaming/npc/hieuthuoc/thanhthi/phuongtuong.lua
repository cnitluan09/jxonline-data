Include( "\\script\\event\\teacherday\\teacherdayhead.lua" )
Include( "\\script\\event\\teacherday\\medicine.lua" )
Include("\\script\\config\\cfg_features.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\hieuthuoc\\allhieuthuoc.lua")
function refine()
	DynamicExecute("\\script\\global\\jingli.lua", "dlg_entrance", PlayerIndex)
end

OPTIONS = {}

function main(sel)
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
	Say("Thuốc của bổn tiệm toàn là thứ thượng hạng, có bệnh trị bệnh, không bệnh cường thân, có muốn mua một ít không? ",
		getn(OPTIONS),
		OPTIONS)
end
end

function yes()
	Sale(12) 		
end;

if TEACHERSWITCH then
	tinsert(OPTIONS, "Giúp ta cất dược tửu/brew")
end
tinsert(OPTIONS, "Giao dịch/yes")
if CFG_HONNGUYENLINHLO == 1 then
	tinsert(OPTIONS, "Ta muốn chế tạo Hỗn Nguyên Linh Lộ/refine")
end
tinsert(OPTIONS, "Không giao dịch/Cancel")
