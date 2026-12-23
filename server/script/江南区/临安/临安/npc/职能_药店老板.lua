-- 临安　职能　药店老板
-- byÊºDan_Deng(2003-09-16)

-- 炼制混元灵露
function refine()
	DynamicExecute("\\script\\global\\jingli.lua", "dlg_entrance", PlayerIndex)
end

function main()
	Say(10855,
		3,
		"Giao dịch/yes",
		--"Ta muốn chế tạo Hỗn Nguyên Linh Lộ/refine",
		"Không giao dịch/Cancel")
end;

function yes()
	Sale(12)  				--弹出交易框
end
