-- 临安　路人　卖丝绸的
-- byÊºDan_Deng(2003-09-16)

function main()
	i = random(0,3)
	if (i == 0) then
		Talk(1,"","Tơ lụa thượng hạng đây! Tơ lụa thượng hạng đây! Không mua sẽ tiếc hoài đây!")
	elseif (i == 1) then
		Talk(1,"","Ta có tất cả những thứ tuyệt hảo trên đời đây: lụa, à, tơ, gấm, vóc, vải, đĩnh...muốn tìm thứ gì cũng có. Xin cứ tùy ý lựa chọn!")
	elseif (i == 2) then
		Talk(1,"","Nào hãy nhìn đây! Thứ này gọi là 'Tinh Quang Đĩnh', Ngươi xem! óng ả dịu mát, mượt mà như dãi ngân hà, quần tinh hội tụ, tầng tầng ánh sáng. Đây chính là tuyệt phẩm của bổn gia!")
	else
		Talk(1,"","Tấm này là 'Cổ hương đĩnh', được dệt bằng lông chim và trăm thứ cỏ thơm. Người có phong thái đĩnh đạc, khoác lên lại càng sang trọng. Sao hả? Thích tấm này chứ?")
	end
end;
