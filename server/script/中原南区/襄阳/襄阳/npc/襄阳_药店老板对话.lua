--description: 中原南区 襄阳府 药店老板对话 武当派出师任务
--author: yuanlan	
--date: 2003/5/17
-- Update: Dan_Deng(2003-08-17)

-- 炼制混元灵露
function refine()
	DynamicExecute("\\script\\global\\jingli.lua", "dlg_entrance", PlayerIndex)
end

function main(sel)
	UTask_wd = GetTask(5)
	UTask_wd60sub = GetByte(GetTask(17),1)
	if (UTask_wd == 60*256+20) then
		if (UTask_wd60sub == 2) then 
			Talk(2, "", "Hiện giờ chiến trường bệnh dịch kéo dài, xin hỏi có cách nào hay không?", "Muốn trị chữa bệnh dịch cần 5 loại thuốc: <color=Red> Đương Quy, Hợp Hoan, Huyền Sâm, Phòng Kỷ, Chu Sa <color>.Hãy đến <color=Red>Đông Phục Ngưu sơn<color> để tìm!")
			SetTask(17, SetByte(GetTask(17),1,5))
			AddNote("Chủ dược điếm (201,202) cho biết cần 5 loại dược liệu: Hợp Hoan, Huyền Sâm, Đương Quy, Phòng Kỷ, Chu Sa ở phía Đông Phục Ngưu Sơn để chế thuốc")
		elseif (UTask_wd60sub == 5) then
			if ( HaveItem(107) == 1 and HaveItem(134) == 1 and HaveItem(135) == 1 and HaveItem(136) == 1 and HaveItem(137) == 1) then
				Talk(2, "", "Ta đã tìm đủ 5 loại dược phẩm, nhờ ông bào chế dược hoàn đưa cho quan phủ chuyển đến chiến trường!", "Quốc gia lâm nguy, là con dân phải có trách nhiệm với đất nước.Yên tâm! Ta nhất định bào chế ngay để kịp chuyển ra tiền tuyến!")
				DelItem(107)
				DelItem(134)
				DelItem(135)
				DelItem(136)
				DelItem(137)
				SetTask(17, SetByte(GetTask(17),1,8))
				AddNote("Tìm đủ 5 loại dược liệu giao cho ông chủ dược điếm, ngăn chặn được sự lây lan của dịch bệnh.")
				Msg2Player("Tìm đủ 5 loại dược liệu giao cho ông chủ dược điếm, ngăn chặn được sự lây lan của dịch bệnh.")
			else
				Say("Muốn trị chữa bệnh dịch cần 5 loại thuốc: <color=Red> Đương Quy, Hợp Hoan, Huyền Sâm, Phòng Kỷ, Chu Sa <color>.Hãy đến <color=Red>Đông Phục Ngưu sơn<color> để tìm!",
					2,
					"Ta phải mua trước ít dược phẩm/yes",
					"ta đi tìm ngay đây/no")
			end
		else
			Say("Các loại thuốc trị đả thương, trật thương, tràng thương, vết cắt, bỏng đầy đủ hơn chỗ khác, ngươi muốn mua thuốc gì?",
				3,
				"Giao dịch/yes",
				--"Ta muốn chế tạo Hỗn Nguyên Linh Lộ/refine",
				"Không giao dịch/no")
		end
	else
		Say("Các loại thuốc trị đả thương, trật thương, tràng thương, vết cắt, bỏng đầy đủ hơn chỗ khác, ngươi muốn mua thuốc gì?",
			3,
			"Giao dịch/yes",
			--"Ta muốn chế tạo Hỗn Nguyên Linh Lộ/refine",
			"Không giao dịch/no")
	end
end

function yes()
	Sale(12)  			--弹出交易框
end

function no()
end
