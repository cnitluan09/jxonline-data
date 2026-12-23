-- script viet hoa By http://tranhba.com Create by mengfan 2004-9-14 
-- script viet hoa By http://tranhba.com  phụng tháng quả dong 
-- script viet hoa By http://tranhba.com  tác dụng # trung cuối thu cấp bánh Trung thu một trong , tác dụng cùng võ lâm bí tịch , 80 cấp trở lên nhà chơi sử dụng , gia tăng một chút võ công kỹ năng điểm . 
-- script viet hoa By http://tranhba.com  đạt được điều kiện # tập tề đạt được vật này phẩm cần thiết đích tất cả một chữ độc nhất . 
-- script viet hoa By http://tranhba.com  hạn chế nói rõ # nên vật phẩm yêu cầu nhân vật cấp bậc 80 cấp lúc sử dụng hữu hiệu , mỗi người nhiều nhất sử dụng 2 lần . 
-- script viet hoa By http://tranhba.com  nhiệm vụ thay đổi lượng 700 thấp 4 vị bày tỏ sử dụng nên vật phẩm đích số lần 

function main(sel) 
times = GetTask(700) 
str={ 
"<#> Bạn cắn thử một miếng nhưng không có tác dụng!", 
"<#> Bạn cố ăn bánh mà cảm thấy không có chút biến chuyển gì ", 
"<#> Bánh ngon hảo hạng đã giúp bạn tăng cường kinh mạch. Nội công thâm hậu. Xin chúc mừng! ", 
"<#> Mỗi người chỉ ăn được 2 cái bánh này ngươi đừng tham lam quá! " 
} 
if(times > 1) then -- script viet hoa By http://tranhba.com  sử dụng số lần đã đạt tới thượng hạn 
Msg2Player(str[4]) 
return 1 
elseif (GetLevel() < 80) then -- script viet hoa By http://tranhba.com  cấp bậc ít hơn 80 
Msg2Player(str[2]) 
return 1 
else 
AddMagicPoint(1) -- script viet hoa By http://tranhba.com  tưởng thưởng 1 điểm kỹ năng điểm 
time=date("%m%d%H%M%S") 
name=GetName() 
WriteLog("Nhà chơi "..name.." ở "..time.." ăn hết một phụng tháng quả dong bánh Trung thu ") 
		SetTask(700,times+1)
Msg2Player(str[3]) 
return 0 
end 
end
