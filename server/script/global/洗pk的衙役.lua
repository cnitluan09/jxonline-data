-- 洗PK的衙役.lua
-- By Dan_Deng(2003-11-10)

Include("\\Script\\Global\\TimerHead.lua")
Include("\\Script\\Global\\FuYuan.lua")

function default_talk()
	if (GetFightState() ~= 0) then
		SetFightState(0)
	end
	Say("Quốc có quốc pháp. Gia có gia quy!  Người hai tay dính đầy máu đi đến chân trời góc bể thì cũng không thể thoát khỏi luật pháp! ",3,"Ta đến đầu thú /atone","Ta đến thăm tù /visit","Không hỏi nữa!/no")
	LeaveTeam();
end

function atone()				-- 自首洗PK
	local PK_value = GetPK()
	local my_money = GetCash()
	local ExpPer = GetExpPercent()
	local Uworld96 = GetTask(96)
	local Uworld94 = GetTask(94)
	if (Uworld96 > 0) then		-- 容错处理：如果在牢房外发现处于坐牢状态，先还原了再说
		SetTask(96,0)
		StopTimer()
		if (Uworld94 > 0) then	-- 如果还有保存的计时器，同时还原(如果是坐牢计时器则直接关计时器)
			if (Uworld94 ~= 9) then
				SetTimer(GetTask(95),GetTask(94));
			end
			SetTask(94,0)
			SetTask(95,0)
		end
	end
	if (PK_value == 0) then			-- 无罪
		Talk(2,"","Ta vô tình làm bị thương người khác nay đến tự thú! ","Bổn phủ đã điều tra, ngươi chỉ là phòng vệ chính đáng mà thôi! Sau này cẩn thận một chút!  Ngươi đi đi! ")
	elseif (Uworld94 > 0) and (Uworld94 ~= 9) then		-- 已经有保存的计时器，不允许再保存（如果已保存的是坐牢计时器，容错处理掉）
		Talk(1,"","Ngươi mang nhiều trọng trách chưa hoàn thành, sao có thể tự ý lãng phí thời gian, đem thân hữu dụng của mìng vào ngục lao như thế sao?")
		Msg2Player("Trên người còn nhiều nhiệm vụ quan trọng, không cho phép đến tự thú ")
	elseif (ExpPer < -50) then			-- 负经验惩罚中，不允许洗PK
		Talk(1,"","Tội ngươi chất chồng như núi, Ngồi lao cũng vô dụng!  Ha!  Ha!  Đợi bị người ta đồ sát đi! ")
		Msg2Player("Pháp luật quy định: Nhân vật điểm âm quá 50%, không được tự thú chuộc tội!")
	else
		Say(GetName()..": Trước đây ta lỡ tay sát thương người khác, nay đến tự thú", 1, "Tiếp tục đối thoại /want_atone")
	end
end

function want_atone()
	local PK_value = GetPK();
	local my_money = GetCash();
	Say("Ngay ngươi đã nhuốm máu, phải ngồi đại lao để sám hối tội lỗi, tu tâm dưỡng tánh. <enter>.<enter>Tội trạng như sau <enter>  Cai phạm <color=red> "..GetName().." <color> hiện điểm PK là <color=red>"..PK_value.."<color>, định hối lộ quan sai <color=red>"..my_money.."<color> lượng. Cộng gộp 2 tội, nhốt vào đại lao <color=red>"..PK_value.."<color> ngày.", 2, "Vào đại lao /go_atone", "Hay là ta chạy trốn thôi /no")
end;

function go_atone()

	SetTask(96,100+GetPK())
	i = GetTimerId()
	if (i > 0) and (i ~= 9) then		-- 如果身上原有计时器并且不是坐牢计时器，先保存
		SetTask(94,i)
		SetTask(95,GetRestTime(i))
	else
		SetTask(94,0)
		SetTask(95,0)
		StopTimer()
	end
	local my_money = GetCash();
	Pay(my_money);
	Msg2Player("Quan sai tịch thu toàn bộ"..my_money.." ngân lượng của bạn. Bạn bị đưa vào đại lao")
	WriteLog(date().."\tName:"..GetName().."\tAccount:"..GetAccount().."\t bị tịch thu hết tiền trong người và đưa vào đại"..my_money.." lượng")
	FuYuan_Pause();
	SetTimer(12 * CTime * FramePerSec, 9)				-- 每120分钟通过计时器更新降低PK值
	DisabledTeam(1);
	NewWorld(208,1785,3062)
end

function visit()			-- 探监
	Say("Mau đi chỗ khác!  Nhìn cái gì? Có phải là đồng bọn không! ",2,"Hối lộ 5000 lượng bạc /go_visit","Đi ra /no")
end

function go_visit()
	if (GetCash() >= 5000) then
		Talk(1,"","Sao? Bạn ngươi trong tù phát bệnh? Nếu vậy ngươi đi thăm hắn cũng trọn tình!  Nhớ đừng làm gì gian dối đấy")
		Msg2Player("Hối lộ Nha Dịch 5000 lượng bạc, vào đại lao để thăm tù nhân ")
		Pay(5000)
		SetTask(96,1)
		DisabledTeam(1);
		NewWorld(208,1785,3062)
	else
		Talk(1,"","Đi ra! Có phải muốn ta bắt ngươi vào cùng đồng đảng mới vừa lòng không?")
	end
end

function no()
end
