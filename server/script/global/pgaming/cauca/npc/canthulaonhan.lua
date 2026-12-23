Include("\\script\\global\\pgaming\\cauca\\lib\\inc.lua")
Include("\\script\\task\\task_addplayerexp.lua");
Include("\\script\\lib\\awardtemplet.lua");
Include("\\script\\task\\equipex\\head.lua")

function main()
Say("Ta có bán các loại dụng cụ đánh bắt cá. Khách quan nếu bỏ lỡ không mua thì thật vô cùng đáng tiếc!", 5, 
	"Cần câu Trúc/muacancau", 
	"Lưới đánh cá/mualuoi",
	"Bán cá Rô Đồng 3 vạn lượng 1 con/carodong", 
	"Bán cá Mập 10 vạn lượng 1 con/cachephong", 
	"Không cần đâu/no");
end

function mualuoi()
Say("Là một Cần thủ chân chính, yếu tố quan trọng nhất là Tâm phải Tịnh - Thần phải Tỉnh.", 2, 
	"Lưới đánh cá giá 5 xu/dongymua2", 
	"Không cần đâu/OnCancelBuy_xxg");
end

function muacancau()
Say("Là một Cần thủ chân chính, yếu tố quan trọng nhất là Tâm phải Tịnh - Thần phải Tỉnh.", 2, 
	"Cần câu trúc giá 20 vạn lượng/dongymua", 
	"Không cần đâu/OnCancelBuy_xxg");
end

function dongymua()
local nJxb = 200000
if GetCash() < nJxb then
		Msg2Player(format("Mua cần câu trúc cần phải có %d ngân lượng, hãy chuẩn bị kỹ rồi quay lại",nJxb))
		return
	end
Pay(nJxb)
tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4896,1,0,0}, nExpiredTime=120, nBindState=-2}, "test", 1);
end

function dongymua222()
local nMoney = CalcEquiproomItemCount(4,417,1,-1);
	if (nMoney <= 0) then
		Talk(1, "", "Trên người các hạ không có Tiền Đồng, chắc các hạ đang trêu chọc ta phải không?")
	else
	ConsumeEquiproomItem(5, 4, 417, 1, 1)
	AddItem(6,1,4895,0,0,0)
	 end
end
---------------------------Lưới----------------------------------------------
function dongymua2()
	local nXu = CalcEquiproomItemCount(4,417,1,-1)/5
	AskClientForNumber("dongymua22",0,nXu, "Mời nhập số lượng: ")
end

function dongymua22(n_key)
	local nRuong = CalcFreeItemCellCount() 
	if n_key > nRuong then
		Talk(1,"","Không đủ rương chứa đồ")
		return 1
	end 
	for i=1,n_key do
		tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4895,1,0,0}}, "test", 1);	
	end
	ConsumeEquiproomItem(n_key*5, 4, 417, 1, 1)
	
end


---------------------------ca ro dong----------------------------------------------
function CountCa(nIndex)
	local nCa = CalcEquiproomItemCount(6,1,nIndex,-1)
	return floor(nCa/1)
end

function DelNguyenLieu(nIndex,count)
	ConsumeEquiproomItem(count,6,1,nIndex,-1)
end

function FindCa(nIndex)
	local nCa = CountCa(4898)
	return min(nCa)
end

function carodong()
	local nCa = FindCa(4898)
	AskClientForNumber("banca",0,nCa, "Mời nhập số lượng cá: ")
end

function banca(n_key)
	local nCa = FindCa(4898)
	if (n_key < 0 or n_key > nCa) then
		return
	end
	
	for i=1,n_key do
		local nIndex = Earn(30000)
		DelNguyenLieu(4898,1)		
	end
end

---------------------------ca map----------------------------------------------
function CountCa2(nIndex)
	local nCa2 = CalcEquiproomItemCount(6,1,nIndex,-1)
	return floor(nCa2/1)
end

function DelNguyenLieu2(nIndex,count)
	ConsumeEquiproomItem(count,6,1,nIndex,-1)
end

function FindCa2(nIndex)
	local nCa2 = CountCa2(4902)
	return min(nCa2)
end

function cachephong()
	local nCa2 = FindCa2(4902)
	AskClientForNumber("banCa2",0,nCa2, "Mời nhập số lượng cá: ")
end

function banCa2(n_key)
	local nCa2 = FindCa2(4902)
	if (n_key < 0 or n_key > nCa2) then
		return
	end
	
	for i=1,n_key do
		local nIndex = Earn(100000)
		DelNguyenLieu2(4902,1)		
	end
end

-------------------------------------------------------------------------

























