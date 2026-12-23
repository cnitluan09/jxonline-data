Include( "\\script\\event\\teacherday\\teacherdayhead.lua" )
Include( "\\script\\event\\teacherday\\medicine.lua" )
Include("\\script\\config\\cfg_features.lua")

function refine()
	DynamicExecute("\\script\\global\\jingli.lua", "dlg_entrance", PlayerIndex)
end

OPTIONS = {}

function main(sel)
	Say("Tiệm ta thuốc nào cũng có, dưỡng thân kiện thể, kéo dài tuổi thọ, bổ máu ích khí, ngươi muốn mua gì?",
		getn(OPTIONS),
		OPTIONS)
end

function yes()
	Sale(9) 
end

if TEACHERSWITCH then
	tinsert(OPTIONS, "Giúp ta cất dược tửu/brew")
end
tinsert(OPTIONS, "Giao dịch/yes")
if CFG_HONNGUYENLINHLO == 1 then
	tinsert(OPTIONS, "Ta muốn chế tạo Hỗn Nguyên Linh Lộ/refine")
end
tinsert(OPTIONS, "Không giao dịch/Cancel")
