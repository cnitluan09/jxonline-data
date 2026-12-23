Include("\\script\\event\\cookies2007\\head.lua");

function iscookies2007()
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	if (nDate >= 20070414 and nDate <= 20070424) then
		return 1;
	else
		return 0;
	end;
end;

function cookies2007_main()
	Say("Bán hàng rong: Lão phu chỉ buôn bán nhỏ, gần đây có mua về một ít hàng hóa, dự định mùng 3 tháng 3 sẽ đem bán. Có ngờ đâu trên đường bị bọn thổ phỉ đánh cướp hết số hàng hóa và tiền trên người. Lão xin các vị đại hiệp giúp đỡ đi lấy lại hàng hóa và tiền về.", 3,
			"Ta đã tìm thấy rồi/want_take_cookiesma",
			"Ta muốn tìm hiểu hoạt động mùng 3 tháng 3/about_cookies2007", 
			"Ta sẽ quay lại sau/OnCancel");
end;

function want_take_cookiesma()
	if (checkcookies2007Limit() ~= 1) then
		Say("Bán hàng rong: Thật ngại quá, chỉ có người chơi <color=yellow> cấp trên 50 đã nạp thẻ<color> mới có thể nhận Bao nguyên liệu làm bánh.", 0);
		return 0;
	end;
	if (iscookies2007() == 1) then
		sure_task_cookiesma();
	else
		Say("Bán hàng rong: [Hoạt động chưa diễn ra] Túi hàng hóa của lão chứa đựng nguyên liệu rất tốt, đa tạ đại hiệp quan tâm.",0);
		return 0;
	end
end;

function sure_task_cookiesma()
	if (iscookies2007() == 1) then
			if GetCash() < 100000 then 
				Say("Bán hàng rong: Lão phu bị mất <color=yellow>10 vạn lượng<color>, chẳng hay đại hiệp đã tìm thấy hay chưa?",0);
				return 0;
			end
			if CalcFreeItemCellCount() < 1 then 
				Say("Bán hàng rong: Xin hãy sắp xếp lại hành trang! Lão phu có phần quả nhỏ muốn gởi tặng đại hiệp.",0);
				return 0;
			end
			local nsum = CalcEquiproomItemCount(6,1,1393,-1);
			if nsum < 20 then
				Say("Bán hàng rong: Đại hiệp vẫn chưa tìm đủ túi hàng hóa, lão phu bị mất <color=yellow>20 túi hàng hóa<color> cơ mà.",0);
				return 0;
			end	
			if ConsumeEquiproomItem(20,6,1,1393,-1) ~= 1 then
				WriteLog(format("[2007Mùng 3 tháng 3] \t%sName:%s\tAccount:%s\t Hủy bỏ túi hàng hóa thất bại.", GetLocalDate("%Y-%m-%d %H:%M:%S"), GetName(), GetAccount()));
				Say("Bán hàng rong: Hủy bỏ túi hàng hóa thất bại.",0);
				return 0;
			else
				WriteLog(format("[2007Mùng 3 tháng 3]\t%sName:%s\tAccount:%s\t Hủy bỏ Túi hàng hóa thành công.", GetLocalDate("%Y-%m-%d %H:%M:%S"), GetName(), GetAccount()));
			end
			Pay(100000);
			AddItem(6,1,1394,1,0,0);
			Say("Bán hàng rong: Đây là Bao nguyên liệu làm bánh, đai hiệp hãy mau chóng cùng với vị nữ hiệp nào đó làm bánh đi.", 0);
		--end;
	end;
end;

function about_cookies2007()
	Talk(3,"","Bán hàng rong: Trong thời gian hoạt động, tất cả người chơi khi đánh quái luyện công sẽ có cơ hội nhặt được <color=yellow>Túi hàng hóa<color>. Sau đó, mang 20 <color=yellow>Túi hàng hóa<color> và <color=yellow>10 vạn lượng<color> đến NPC bán hàng rong tại các đại thành thị để đổi lấy <color=yellow>Bao nguyên liệu làm bánh<color>.","Tổ đội nam nữ (đẳng cấp trên 50 đã nạp thẻ) có thể đến các thành thị, tân thủ thôn hay các khu vực phong cảnh để cùng nhau làm bánh."," Trong quá trình làm bánh, người chơi sẽ tiến hành các thao tác Nhào bột, Đãi vỏ đậu xanh, Bỏ nhân vào bánh, Thêm củiThao tác càng nhanh gọn thì bánh làm ra sẽ càng ngon.");
end;

function OnCancel()
	
end