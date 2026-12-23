Include("\\script\\config\\cfg_features.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\hieuthuoc\\allhieuthuoc.lua")
function refine()
	DynamicExecute("\\script\\global\\jingli.lua", "dlg_entrance", PlayerIndex)
end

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
	if (UTask_wu == 40*256+10) and (HaveItem(142) == 0) then 		
		local tbSay = {}
		tinsert(tbSay,"Mua được Xạ hương/L40_buy_yes")
		tinsert(tbSay,"Giao dịch/yes")
		if CFG_HONNGUYENLINHLO == 1 then
			tinsert(tbSay,"Ta muốn chế tạo Hỗn Nguyên Linh Lộ/refine")
		end
		tinsert(tbSay,"Không giao dịch/no")
		Say("Giá dược liệu quý Xạ Hương hôm nay là 500 lượng thôi!",getn(tbSay),tbSay)
	else
		local tbSay = {}
		tinsert(tbSay,"Giao dịch/yes")
		if CFG_HONNGUYENLINHLO == 1 then
			tinsert(tbSay,"Ta muốn chế tạo Hỗn Nguyên Linh Lộ/refine")
		end
		tinsert(tbSay,"Không giao dịch/no")
		Say("Chỗ tôi đây dược liệu gì cũng có, có bệnh thì khỏi bệnh, không bệnh khỏe người, bán thuốc đúng giá không lừa gạt, ngài mua một ít chứ?",getn(tbSay),tbSay)
	end
end
end;

function L40_buy_yes()
	if (GetCash() >= 500) then
		Pay(500)
		AddEventItem(142)
		AddNote("Mua được Xạ hương.")
		Msg2Player("Mua được Xạ hương.")
	else
		Talk(1,"","Giá vậy cũng mua không nổi, đi ra cho ta làm ăn!")
	end
end;

function yes()
Sale(96);  			
end;

function no()
end;
