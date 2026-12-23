Include("\\script\\global\\pgaming\\nangcapngua\\nangcapngua.lua")
Include("\\script\\task\\task_addplayerexp.lua");
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\lib\\awardtemplet.lua");

function main()
Say("Thiên hạ người cưỡi ngựa thì nhiều, mà người biết <enter>cách chăm sóc ngựa hỏi có mấy ai?, vị thiếu hiệp có  muốn mua ngựa của ta không?", 3, 
	"Về việc Thuần hóa, nâng cấp chiến mã/pgHorseUpgradeMain", 
	"Mua Dây thừng 20v-1c /dongymua", 
	"Không cần đâu/no");
end

function no()
end;

----------------------------------------------------

function dongymua()
	AskClientForNumber("GetDayThung",1,250,"Nhập số lượng cần mua")
end
function GetDayThung(nCount)
	local nSum = nCount * 200000
	if (GetCash() < nSum) then
		Talk(1,"","Đại hiệp không đủ ngân lượng, xin kiểm tra lại !")
		return
	end
	Pay(nSum)
	local nItemIndex = AddStackItem(nCount, 6, 1, 4892, 0, 0, 0)
	SyncItem(nItemIndex)
	Msg2Player(format("Đại hiệp nhận được %d Dây Thừng", nCount))
	
end