-- 临安　职能　酒店老板
-- byÊºDan_Deng(2003-09-16)

function main()
	i = random(0,2)
	if (i == 0) then
		Talk(1,"","Khách quan, xin mời ngồi! Ngài dùng gì?")
	elseif (i == 1) then
		Talk(1,"","Danh tửu đặc sản thành Lâm An chúng ta, mỗi năm thuế rượu đều đóng nhiều nhất cả nước. Rượu Lâm An chúng ta khác với những nơi khác, nước nấu rượu là lấy ở tận Tây Hồ, vì vậy mà uống vào miệng rất cay mà ngọt. ")
	else
		Talk(1,"","Rượu nổi tiếng nhất Túy Tiên lầu chúng ta gọi là 'Tây Tử Ngọc Nhưỡng', khách quan có muốn dùng thử không? ")
	end
end;
