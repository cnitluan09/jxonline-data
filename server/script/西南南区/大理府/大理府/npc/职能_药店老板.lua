-- 大理 职能 药店老板
-- By: Dan_Deng(2003-09-16)
Include( "\\script\\event\\teacherday\\teacherdayhead.lua" )
Include( "\\script\\event\\teacherday\\medicine.lua" )

OPTIONS = {}

function refine()
	DynamicExecute("\\script\\global\\jingli.lua", "dlg_entrance", PlayerIndex)
end

function main()
	Say("Tiệm ta sống nhờ Điểm Thương sơn, trên đó có hàng ngàn loại thảo dược.",
		getn(OPTIONS),
		OPTIONS)
end;

function yes()
	Sale(12)  			--弹出交易框
end

if TEACHERSWITCH then
	tinsert(OPTIONS, "Giúp ta cất dược tửu/brew")
end
tinsert(OPTIONS, "Giao dịch/yes")
--tinsert(OPTIONS, "Ta muốn chế tạo Hỗn Nguyên Linh Lộ/refine")
tinsert(OPTIONS, "Không giao dịch/Cancel")
