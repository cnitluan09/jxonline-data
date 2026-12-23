Include("\\script\\global\\global_zahuodian.lua");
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
	UTask_em = GetTask(1);
	UTask_tm = GetTask(2);
	if (UTask_em == 30*256+50) then 		
		Say("Đùi gà nướng còn nóng hỏi vừa mới lấy trong bếp. 50 lượng bạc một cái, có muốn lấy không?", 3, "Ta muốn mua một cái đùi gà. /chicken", "Ta muốn mua hàng hóa khác /yes", "Không giao dịch/no")
	elseif ((UTask_em == 40*256+50) and (GetByte(GetTask(29),1) == 1)) then		
		Say("Có loại trâm bạc kiểu mới nhất, đắt hàng lắm, chỉ có 200 lượng bạc, rẻ làm sao, mua một cây nhé!", 3, "Mua Ngân Trâm /hairpin", "Mua hàng hoá khác /yes", "Không giao dịch/no")
	elseif (UTask_tm == 10*256+40) then		
		Say("Chiếc nhẫn mã não này rất đẹp, 500 lương bạc một chiếc. Không mua sẽ hối hận!", 3, "Mua nhẫn Mã não. /ring", "Giao dịch/yes", "Không giao dịch/no")
	else
		local Buttons = store_sel_extend();
		Say("ở đây ta bán đủ chủng loại hàng hóa,xin hãy chọn lựa, xem có gì dùng được không?", getn(Buttons), Buttons);
	end
end
end;

function chicken()
	if (GetCash() >= 50) then
		Pay(50)
		AddEventItem(119)
		Msg2Player("Mua được đùi gà. ")
		AddNote("Mua được đùi gà ở tiệm tạp hoá Thành Đô ")
	else
		Say("Có đủ tiền rồi hãy đến mua đi, hãy xem những món hàng khác trước đi.", 2, "Giao dịch/yes", "Không giao dịch/no")		
	end
end;

function hairpin()
	if (GetCash() >= 200) then
		Pay(200)
		AddEventItem(63)
		Msg2Player("Mua được Ngân Trâm ")
		AddNote("Mua được Ngân Trâm ở tiệm tạp hóa Thành Đô ")
	else
		Say("Có đủ tiền rồi hãy đến mua đi, hãy xem những món hàng khác trước đi.", 2, "Giao dịch/yes", "Không giao dịch/no")		
	end
end;


function ring()
	if (GetCash() >= 500) then
		Pay(500)
		AddEventItem(165)
		Msg2Player("Mua được chiếc nhẫn Mã não ")
		AddNote("Mua được chiếc nhẫn Mã não ở tiệm tạp hoá Thành Đô ")
	else
		Say("Có đủ tiền rồi hãy đến mua đi, hãy xem những món hàng khác trước đi.", 2, "Giao dịch/yes", "Không giao dịch/no")		
	end
end;

function yes()
Sale(14);  		
end;

function BuyChristmasCard()
	Sale(97);
end

function no()
end;
