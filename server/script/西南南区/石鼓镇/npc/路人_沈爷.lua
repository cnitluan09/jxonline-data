--石鼓镇 路人 沈爷 新手任务还钱
-- By: Dan_Deng(2003-09-04)
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main(sel)
	if allbrother_0801_CheckIsDialog(197) == 1 then
		allbrother_0801_FindNpcTaskDialog(197)
		return 0;
	end
	UTask_world23 = GetTask(23)
	if (UTask_world23 == 3) then		-- 任务启动
		if (GetSex() == 0) then
			Say("Sao hả? Muốn ta xóa nợ cho A Toàn à? Chuyện đó không khó, nhưng ngươi phải mang tiền đến, 300 lượng không thiếu một xu. ",2,"Giúp họ trả tiền /W23_pay_yes","Mặc kệ họ /W23_pay_no")
		else
			Say("Sao hả? Muốn ta xóa nợ cho A Toàn à? Chuyện đó không khó, nhưng ngươi phải mang tiền đến, 300 lượng không thiếu một xu. ",2,"Giúp họ trả tiền /W23_pay_yes","Mặc kệ họ /W23_pay_no")
		end
	elseif (UTask_world23 >= 6) then
		Talk(1,"","Được rồi! Vì ngươi đã thay họ trả tiền, ta sẽ để ngươi khỏi bị mất mặt, không đi tìm họ tính sổ nữa.")
	else				-- 非任务对话
		Talk(1,"","Tiền tiền tiền! Thời buổi này cái gì cũng là tiền. Có tiền là lão tử, không tiền là con rùa rụt đầu. ")
	end
end;

function W23_pay_yes()
	if (GetCash() >= 300) then
		Talk(2,"","Đừng xem thường người khác! Đây là 300 lượng cầm lấy! "," Ha ha! Có tiền tự nhiên dễ nói chuyện.")
		SetTask(23,6)
		Pay(300)
		AddNote("A Mã và A Toàn đã trả hết nợ rồi, mau đi báo cái tin tốt lành này cho họ đi. ")
		Msg2Player("A Mã và A Toàn đã trả hết nợ rồi, mau đi báo cái tin tốt lành này cho họ đi. ")
	else
		Talk(1,""," Đợi ta đi lấy 300 lượng đã! ")
	end
end

function W23_pay_no()
end
