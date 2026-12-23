Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\hieuthuoc\\allhieuthuoc.lua")
function main()
if TatNPCHieuThuocAllThanh == 1 and ScriptMuaThuoc ~= 1 then
	Talk(1,"","Tính năng này hiện tại đang tạm đóng!")
	return 1
elseif TatNPCHieuThuocAllThanh == 1 and ScriptMuaThuoc == 1 then
	local tbOpt = {
		{"Giao Dịch",scripthieuthuocall},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua thuốc gì?<color>", tbOpt)
else
	UTask_wu = GetTask(10)
	if ((UTask_wu == 10*256+10) and (HaveItem("10 bao tín thạch") == 0)) then 	
		Say("Chỗ tôi đây dược liệu gì cũng có, có bệnh thì khỏi bệnh, không bệnh khỏe người, bán thuốc đúng giá không lừa gạt, ngài mua một ít chứ?", 3, "Có bánTín thạch không vậy?/L10_buy", "Giao dịch/yes", "Không giao dịch/no")
	else
		Say("Chỗ tôi đây dược liệu gì cũng có, có bệnh thì khỏi bệnh, không bệnh khỏe người, bán thuốc đúng giá không lừa gạt, ngài mua một ít chứ?", 3, "Giao dịch/yes","Ta đến nhận nhiệm vụ Sơ nhập/yboss", "Không giao dịch/no")
	end
end
end;

function L10_buy()
	Talk(1,"L10_buy_sele","Đó đều là độc dược cả! Ngươi mua một lúc nhiều như vậy để làm gì?")
end;

function L10_buy_sele()
	Say("Nhưng mà nếu ngươi có thể trả thêm ta chút đỉnh thì...heyhey, 1000 lượng thôi!",2,"Mua/L10_buy_yes","Sao giống cướp quá vậy!/L10_buy_no")
end;

function L10_buy_yes()
	if (GetCash() >= 1000) then
		Pay(1000)
		AddEventItem(220)
		AddNote("Mua được 10 bao Tín thạch.")
		Msg2Player("Mua được 10 bao Tín thạch.")
	end
end;

function L10_buy_no()
	Talk(1,"","Muốn mua thì bán! Hừm!...ai mà biết được mi mua nhiều như vậy để làm gì ")
end;

function yes()
	Sale(85);   			
end;

function no()
end;
