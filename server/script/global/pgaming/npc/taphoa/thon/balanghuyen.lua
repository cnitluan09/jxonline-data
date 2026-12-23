Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\global\\global_zahuodian.lua");
Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\npcfunlib.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\taphoa\\alltaphoa.lua")

function main(sel)
if TatNPCTapHoaAllThanh == 1 and ScriptMuaTBTapHoa ~= 1 then
	Talk(1,"","Tính năng này hiện tại đang tạm đóng!")
	return 1
elseif TatNPCTapHoaAllThanh == 1 and ScriptMuaTBTapHoa == 1 then
	local tbOpt = {
		{"Giao Dịch",scripttaphoaall},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
else
	local nNpcIdx = GetLastDiagNpc()
	local dwNpcId = GetNpcId(nNpcIdx)
	local szNpcName = GetNpcName(nNpcIdx)
	local tbDailog = DailogClass:new(szNpcName)
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog)
	tbDailog.szTitleMsg = "<npc>Trước đây ta là người bán hàng rong, tích cóp được ít vốn, mở tiệm tạp hóa nhỏ này"
	if (GetTask(3) == 40*256+50) and (GetTask(14) == 5) and (HaveItem(148) == 0) then 		
		tbDailog:AddOptEntry("Có bán hạt sen không?", lotus)
	end
	tbDailog:AddOptEntry("Giao dịch", yes)
	tbDailog:AddOptEntry("Ta đến nhận nhiệm vụ sơ nhập", zboss)
	tbDailog:AddOptEntry("Không giao dịch", no)
	tbDailog:Show()
end
end

function lotus()
	Say("Hạt sen chính là đặc sản của bổn tiệm, dĩ nhiên là có, chỉ có 500 lượng thôi", 2, "Mua/yes1", "Không mua/no")
end;

function yes1()
	if (GetCash() >= 500) then
		Pay(500)
		AddEventItem(148)
		Msg2Player("Mua được hạt sen")
		AddNote("Mua được hạt sen tại tiệm tạp hóa Ba Lăng huyện ")
	else
		Say("Có đủ tiền rồi hãy đến mua đi, hãy xem những món hàng khác trước đi.", 2, "Giao dịch/yes", "Không giao dịch/no")
	end
end;

function yes()
Sale(38);  			
end;

function no()
end;
