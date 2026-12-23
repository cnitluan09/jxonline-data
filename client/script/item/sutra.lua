-- 小红包功能		红包使用
-- By Spe(2004-01-01)

function main()
	exp=GetExp()
	
	if (exp < 0) then
		exp = exp*-1
		AddOwnExp(exp)
		Msg2Player("Sau khi nghiên cứu kỹ Bát Nhược Tâm Kinh, bạn cảm thấy toàn thân khoan khoái, kinh nghiệm thực chiến hồi phục không ít. ")
		return 0
	end
	Msg2Player("Bạn nghiên cứu Bát Nhược Tâm Kinh được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
	return 1
	
end
