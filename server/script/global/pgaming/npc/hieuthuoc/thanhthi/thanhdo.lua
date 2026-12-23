Include("\\script\\config\\cfg_features.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\hieuthuoc\\allhieuthuoc.lua")
function refine()
	DynamicExecute("\\script\\global\\jingli.lua", "dlg_entrance", PlayerIndex)
end

function main(sel)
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
	local tbSay = {}
	tinsert(tbSay,"Giao dịch/yes")
	if CFG_HONNGUYENLINHLO == 1 then
		tinsert(tbSay,"Ta muốn chế tạo Hỗn Nguyên Linh Lộ/refine")
	end
	tinsert(tbSay,"Không giao dịch/Cancel")
	Say("Lúc ta còn trẻ, muốn làm một danh y giống như Hoa Đà, sau này lập gia thất sinh con đẻ cái, vì nuôi mấy miệng ăn mà chỉ có thể mở cái tiệm thuốc này thôi. Chao!Con người của ta, nhiều chuyện nãy giờ mà vẫn chưa hỏi khách quan cần mua thuốc gì?",getn(tbSay),tbSay)
end
end

function yes()
	Sale(15) 	
end
