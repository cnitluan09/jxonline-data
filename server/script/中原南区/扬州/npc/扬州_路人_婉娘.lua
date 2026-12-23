--中原南区 扬州府 婉娘

function main(sel)
	Say("Bán lễ phục tết năm khỉ, thiệp chúc tết đây!",2,"Ta chọn xem. /yes","Không mua/no")
end;

function yes()
	Say("Trang phục nam đón xuân, trang phục nữ mừng tuổi, đồng giá là 88888 lượng!",3,"Nhận áo mới /male","áo mừng tuổi /female","Không mua/no")
end;

function no()
	Say("Không mua cũng không sao! Chúc khách quan năm mới vui vẻ!",0)
end;

function male()
	if(GetCash()>=88888)then
		AddItem(0,2,28,7,0,0,0)
		Pay(88888)
	else
		Say("Tiền của khách quan không đủ, lấy đủ tiền rồi hãy đến mua!",0)
	end
end;

function female()
	if(GetCash()>=88888)then
		AddItem(0,2,28,8,0,0)
		Pay(88888)
	else
		Say("Tiền của khách quan không đủ, lấy đủ tiền rồi hãy đến mua!",0)
	end
end;
