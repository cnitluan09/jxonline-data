-- 大牢牢头.lua　（洗点任务）
-- By Dan_Deng(2003-11-12)

Include("\\script\\global\\timerhead.lua")
Include("\\Script\\Global\\FuYuan.lua")
Include("\\script\\nationalwar\\head.lua")

function main(sel)
	local Uworld96 = GetTask(96)
	local PK_value = GetPK();
	if (Uworld96 == 1) then			-- 探监的
		Say("Thăm xong chưa vậy? Mau đi đi! ",2,"Cảm ơn vị đại ca này, ta đi đây /visit_leave","Xin đại ca thư thả cho chút đã! Ta sẽ đi ngay thôi /no")
--	elseif (Uworld96 == 0) then		-- 出错了
--		Talk(1,"","牢头：喂！你是怎么混进天牢重地来的？有什么话去找GM解释吧！")
	elseif (PK_value <= 0) then		-- 洗清了PK的
		Talk(2,"PKclear","Mau thu xếp hành lý đi!  Ngươi có thể ra khỏi đây rồi! ","Đa tạ đai ca, vậy ta đi đây! ")
	else									-- 洗PK的
		-- 天子系统：大赦天下
		local absolve_time = NW_GetTask(NW_TASKNO_ABSOLVE)
		local current_time = GetCurServerTime()
		if (absolve_time ~= 0 and current_time < absolve_time + SECONDS_ONEHOUR) then
			Say("Thiên tử nhân từ, đại xá thiên hạ. Ngươi sau này đừng phạm tội nữa nha.",
				2,
				"Trở về nhà/nw_absolve",
				"Ta muốn ở lại tù/Cancel")
		else
			local n_timerid = GetTimerId();
			if (n_timerid ~= 9) then
				SetTask(96,100 + PK_value);
				SetTimer(12 * CTime * FramePerSec, 9)
				return
			end
			Say("Đại ngục thiên lao, không được tùy ý đi lại! ",3,"Hỏi thời gian /ask_timer","Nộp tiền để tại ngoại/pay_money","Dạ! Dạ! Nếu vậy ta sẽ trở vào trong đó /no")
		end
	end
end

-- 天子系统：大赦天下
function nw_absolve()
	SetPK(0)
	leave_prison()
end

function ask_timer()
	if (GetCash() >= 1000) then		-- 有500两银子才让问
		Pay(1000)
		Talk(2,"","Vị đại ca này. Đây là 1000 lượng bạc xin cầm để uống trà. Ta chỉ là muốn hỏi thử bây giờ là mấy giờ thôi. ","Lao Đầu: Tội đồ nghiệt súc, đừng kiếm chuyện nữa "..GetRestCTime(9).."Mau đi vô trong đó đi ")
	else
		Talk(2,"","Vị đại ca này! Ta chỉ muốn hỏi bây giờ là mấy giờ thôi! ","Hỏi gì mà hỏi! Muốn ăn đòn hả! Còn không mau quay về chỗ ngồi! ")
	end
end

function pay_money()
	PK_PayMoney = GetPK() * GetPK() * 10000
	Talk(1,"pay_money2","Lao đầu đại ca, ở đây "..PK_PayMoney.."Có chút ngân lượng, xem như ít lòng thành. Chỉ là vì ta ở trong này đã sinh trọng bệnh không thể kháng cự được nữa. Xin đại ca hãy khai ân cho ra ngoài tìm đại phu. ")
end

function pay_money2()
	Say("Xem ngươi rách rưới vậy,sao lại có nhiều tiền vậy thế! ",2,"Đặt tiền vào tay hắn /pay_yes","Tiếp tục thỉnh cầu /pay_no")
end

function pay_yes()
	PK_PayMoney = GetPK() * GetPK() * 10000
	if (GetCash() >= PK_PayMoney) then
		Pay(PK_PayMoney)
		Msg2Player("Lao Đầu cho phép đi tìm đại phu. Bạn có thể rời khỏi đại lao rồi. ")
		Talk(1,"leave_prison","Luật pháp vô tình, nhân hữu tình!  Bệnh ngươi nặng như vậy nên đi tìm thầy thuốc chữa!  Nhớ rằng ngươi chỉ ra ngoài chữa bệnh thôi, thân phận tù tội chưa rửa sạch đừng tái phạm nữa! ")
	else
		pay_no()
	end
end

function pay_no()
	Talk(1,"","Quỷ đói!  Cút ngay!  Không ta quất cho 1 roi bây giờ! ")
end

function PKclear()
	Msg2Player("Sau một hồi xem xét thì ngươi bị đuổi ra khỏi nhà lao ")
	leave_prison()
end

function leave_prison()
	StopTimer()
	if (GetTask(94) == 9) then		-- 身上错误地保存了坐牢计时器，不做其它处理直接清掉
		SetTask(94,0)
		SetTask(95,0)
	elseif (GetTask(94) > 0) then		-- 恢复身上原有的计时器
		Msg2Player("Trên mình ngươi vẫn còn mang nhiệm vụ! Hãy lập tức đi làm nhiệm vụ đi ")
		SetTimer(GetTask(95),GetTask(94))
		SetTask(94,0)
		SetTask(95,0)
	end
	FuYuan_Resume();
	leave2()
end

function visit_leave()
	leave2()
end

function leave2()
	SetTask(96,0)
	leave_pos = GetTask(93)
	DisabledTeam(0);
	if (leave_pos == 1) then		-- 临安
		NewWorld(176,1473,3245)
	else								-- 汴京
		NewWorld(37,1781,3044)
	end
--	NewWorld(57,1592,3195)		-- 扔到衡山大厅
end

function no()
end
