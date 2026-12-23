Include("\\script\\config\\cfg_features.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\hieuthuoc\\allhieuthuoc.lua")

function refine()
	DynamicExecute("\\script\\global\\jingli.lua", "dlg_entrance", PlayerIndex)
end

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
	local tbSay = {}
	tinsert(tbSay,"Giao dịch/yes")
	if CFG_HONNGUYENLINHLO == 1 then
	tinsert(tbSay,"Ta muốn chế tạo Hỗn Nguyên Linh Lộ/refine")
	end
	tinsert(tbSay,"Không giao dịch/Cancel")
	Say(10855,getn(tbSay),tbSay)
end
end;

function yes()
	Sale(12)  				
end
