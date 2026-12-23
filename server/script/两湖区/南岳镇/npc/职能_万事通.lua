--万事通样例脚本(BlackBay.03.12.30)

Include([[\script\event\mid_autumn06\fairy_of_midautumn06.lua]]);

function main(sel)
	local tab_Content = {
		"Tốn 20000 lượng bạc để biết tin tức về một người /Query2", 
		"Tốn 3000 lượng bạc để biết tin tức về một người /Query3", 
		"Không hỏi trước /Nothing"
	};
	
	if (au06_is_inperiod() == 1) then
		tinsert(tab_Content, "Hoạt động Trung Thu/au06_entrance_fairy");
	end;
	Say("Ta đích thật là Vạn Sự Thông, không có chuyện gì mà không biết. Ngươi muốn hỏi việc gì?", getn(tab_Content), tab_Content);
end;

--下面三个函数都调用了 QueryWiseMan 的函数，此函数通知客户端输入一个名字并提交一次查询
--查询成功，系统回调第一个参数指定的回调函数名；查询失败，系统回调第一个参数指定的回调函数名
--回调函数原型请参考下面定义的两个样例函数WisemanCallBack和AbsentCallBack
function Query1()
	if (GetCash() >= 100000) then
		QueryWiseMan("WisemanCallBack", "AbsentCallBack", 100000)
	else
		Nothing()
	end
end;

function Query2()
	if (GetCash() >= 20000) then
		QueryWiseMan("WisemanCallBack", "AbsentCallBack", 20000)
	else
		Nothing()
	end
end;

function Query3()
	if (GetCash() >= 3000) then
		QueryWiseMan("WisemanCallBack", "AbsentCallBack", 3000)
	else
		Nothing()
	end
end;

function Nothing()
	Talk(1, "", "Ngươi chẳng phải đang chọc ghẹo ta đấy chứ?")
end;

--此函数为成功查询信息的回调函数，参数个数和参数顺序不允许改变
function WisemanCallBack(TargetName, MoneyToPay, LifeMax, ManaMax, PKValue, PlayerLevel, MapName, nPosX, nPosY, nSex, nWorldRank)
	if MapName == "" then
			Say("Xin lỗi, "..TargetName.."Hiện tại ở khu vực đặc thù như <color=red>Khu vực bang hội độc lập<color>, nhưng không thể biết được vị trí cụ thể của y, vì thế ta chỉ tính một nữa giá dò hỏi mà thôi, ha ha.",0)
			Pay(MoneyToPay / 2)
			return
	elseif (MoneyToPay == 3000) then
		Say("Cái kia "..TargetName.."Bây giờ ở tại<color=red> "..MapName.."<color>ngươi đi nhanh đi, nếu hắn đi đến nơi khác ta không quản được đâu. ",1,"Đa tạ /no")
	elseif (MoneyToPay == 20000) then
		Say("Cái kia "..TargetName.."Bây giờ ở tại<color=red> "..MapName.."<color>, Vị trí cụ thể có lẽ là<color=red> ( "..nPosX..", "..nPosY..")<color>, nếu ngươi muốn tìm hắn thì đi nhanh lên. ",1,"Đa tạ /no")
	elseif (MoneyToPay == 100000) then
		SexString = "Nam"
		if (nSex ~= 0) then
			SexString = "Nữ "
		end
		Say("Cái kia "..TargetName.."Tuân lệnh!"..PlayerLevel.."hiệp khách "..SexString..", vị trí hiện tại là<color=red>"..MapName.."("..nPosX..", "..nPosY..")<color> hình dạng của., thứ. thế giới "..nWorldRank.."Danh., điểm PK "..PKValue..". Nếu ngươi muốn tìm hắn thì đi nhanh lên. ",1,"Đa tạ /no")
	end
	Pay(MoneyToPay)
end;

--此函数为失败查询(也就是不在线)信息的回调函数，参数个数和参数顺序不允许改变
function AbsentCallBack(TargetName, MoneyToPay)
	Say("Xin lỗi, "..TargetName.."Hiện giờ không có ở đây, không thể biết được nơi ở của hắn, phí tư vấn ta chỉ lấy nửa giá thôi, hehe. ",0)
	Pay(MoneyToPay / 2)
end;

function no()
end
