--西南北区 成都府 药店老板对话

-- 炼制混元灵露
function refine()
	DynamicExecute("\\script\\global\\jingli.lua", "dlg_entrance", PlayerIndex)
end

function main(sel)
	Say("Lúc ta còn trẻ, muốn làm một danh y giống như Hoa Đà, sau này lập gia thất sinh con đẻ cái, vì nuôi mấy miệng ăn mà chỉ có thể mở cái tiệm thuốc này thôi. Chao!Con người của ta, nhiều chuyện nãy giờ mà vẫn chưa hỏi khách quan cần mua thuốc gì?",
		3,
		"Giao dịch/yes",
		--"Ta muốn chế tạo Hỗn Nguyên Linh Lộ/refine",
		"Không giao dịch/Cancel")
end

function yes()
	Sale(15) 		--弹出交易框
end
