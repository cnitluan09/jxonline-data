--中原北区 汴京府 药店老板对话
Include( "\\script\\event\\teacherday\\teacherdayhead.lua" )
Include( "\\script\\event\\teacherday\\medicine.lua" )

-- 炼制混元灵露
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
	Sale(9) 			--弹出交易框
end

if TEACHERSWITCH then
	tinsert(OPTIONS, "Giúp ta cất dược tửu/brew")
end
tinsert(OPTIONS, "Giao dịch/yes")
--tinsert(OPTIONS, "Ta muốn chế tạo Hỗn Nguyên Linh Lộ/refine")
tinsert(OPTIONS, "Không giao dịch/Cancel")
