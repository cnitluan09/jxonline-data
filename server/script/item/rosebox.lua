IncludeLib("SETTING"); --载入SETTING脚本指令库

function main()
	p = random(0,99)
	if (p < 50) then
		AddItem(0,2,28,2,0,0,0)		-- 惊天甲
		Msg2Player("Giáng Sinh vui vẻ! Chúc mừng bạn nhận được 'Giang hồ tình lữ' Kinh Thiên Giáp!")
		return 0
	else
		AddItem(0,2,28,5,0,0,0)		-- 泣地裙
		Msg2Player("Giáng Sinh vui vẻ! Chúc mừng bạn nhận được 'Giang hồ tình lữ' Khấp Địa Quần")
		return 0
	end
	
end