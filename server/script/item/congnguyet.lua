-- script viet hoa By http://tranhba.com Create by mengfan ,2004-9-14 
-- script viet hoa By http://tranhba.com  cống tháng phù dung 
-- script viet hoa By http://tranhba.com  tác dụng # trung cuối thu cấp bánh Trung thu một trong , tác dụng cùng Tẩy Tủy Kinh , 80 cấp trở lên nhà chơi sử dụng , gia tăng 5 điểm tiềm năng điểm . 
-- script viet hoa By http://tranhba.com  đạt được điều kiện # tập tề đạt được vật này phẩm cần thiết đích tất cả một chữ độc nhất . 
-- script viet hoa By http://tranhba.com  hạn chế nói rõ # nên vật phẩm yêu cầu nhân vật cấp bậc 80 cấp lúc sử dụng hữu hiệu , mỗi người nhiều nhất sử dụng 3 lần . 
-- script viet hoa By http://tranhba.com  nhiệm vụ thay đổi lượng 701 thấp 4 vị bày tỏ sử dụng nên vật phẩm đích số lần 



function main(sel) 
times = GetTask(701) 
str ={ 
 "<#> Bạn cắn thử một miếng nhưng không có tác dụng!", 
"<#> Bánh ngon hảo hạng đã giúp bạn tăng cường kinh mạch. Nội công thâm hậu. Xin chúc mừng! ", 
"<#> Mỗi người chỉ ăn được 3 cái bánh này ngươi đừng tham lam quá! " 
}
level = GetLevel() 
if(level < 80) then -- script viet hoa By http://tranhba.com  cấp bậc quá thấp , không để cho sử dụng 
Msg2Player(str[1]) 
return 1 
end 
if(times > 2) then -- script viet hoa By http://tranhba.com  sử dụng vượt qua số lần 
Msg2Player(str[3]) 
return 1 
end 
AddProp(5) -- script viet hoa By http://tranhba.com  tiềm năng điểm gia tăng 5 điểm 
time=date("%m%d%H%M%S") 
name=GetName() 
WriteLog("Nhà chơi "..name.." ở "..time.." ăn hết một cống tháng phù dung bánh Trung thu ") 
	SetTask(701,times+1)
Msg2Player(str[2]) 
return 0 
end
