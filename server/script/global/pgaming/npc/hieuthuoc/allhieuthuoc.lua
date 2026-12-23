Include("\\script\\lib\\composeex.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")


function scripthieuthuocall()
	local tbOpt = {
		{"Mở Shop Bán Đồ",moshopbando},
		{"Mở Ngũ Hoa Ngọc Lộ Hoàn Nhanh Full Rương",nguhoangoclohoannhanh},
		{"Mua Ngũ Hoa Ngọc Lộ Hoàn",muanguhoangoclohoan},
		{"Ô Đầu Hoàn Thần Đan - Nội Lực",muaodauhoan},
		{"Cửu Chuyển Hoàn Hồn Đan - Máu",muacuuchuyenhoandan},
		{"Hồi Thiên Đan - Máu",muahoithiendan},
		{"Đại Bổ Tán - Mana",muadaibotan},
		{"Tam Hoa Tán - Thể Lực",muatamhoatan},
		{"Ngân Kiều Khứ Độc Đan - Giải Độc",muangankieukhudocdan},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua thuốc gì?<color>", tbOpt)
end;
--------------------------------------------------------------------------------
function moshopbando()
Sale(183)
end
--------------------------------------------------------------------------------
function muangankieukhudocdan()
local totalcount =CalcFreeItemCellCount();
	AskClientForNumber("muangankieukhudocdan2",0,totalcount, "100/1: ")
end

function muangankieukhudocdan2(n_key)
if n_key*100 > GetCash() then
		Talk(1,"","Không đủ ngân lượng")
		return 1
end 

	for k=1,n_key do 		
	AddItem(1,4,0,4,0,0,0);
	Pay(100)
	end
end
--------------------------------------------------------------------------------
function muatamhoatan()
local totalcount =CalcFreeItemCellCount();
	AskClientForNumber("muatamhoatan2",0,totalcount, "50/1: ")
end

function muatamhoatan2(n_key)
if n_key*50 > GetCash() then
		Talk(1,"","Không đủ ngân lượng")
		return 1
end 

	for k=1,n_key do 		
	AddItem(1,3,0,1,0,0,0);
	Pay(50)
	end
end
--------------------------------------------------------------------------------
function muadaibotan()
local totalcount =CalcFreeItemCellCount();
	AskClientForNumber("muadaibotan2",0,totalcount, "500/1: ")
end

function muadaibotan2(n_key)
if n_key*500 > GetCash() then
		Talk(1,"","Không đủ ngân lượng")
		return 1
end 

	for k=1,n_key do 		
	AddItem(1,1,0,4,0,0,0);
	Pay(500)
	end
end
--------------------------------------------------------------------------------
function muahoithiendan()
local totalcount =CalcFreeItemCellCount();
	AskClientForNumber("muahoithiendan2",0,totalcount, "500/1: ")
end

function muahoithiendan2(n_key)
if n_key*500 > GetCash() then
		Talk(1,"","Không đủ ngân lượng")
		return 1
end 

	for k=1,n_key do 		
	AddItem(1,0,0,4,0,0,0);
	Pay(500)
	end
end
--------------------------------------------------------------------------------
function muacuuchuyenhoandan()
local totalcount =CalcFreeItemCellCount();
	AskClientForNumber("muacuuchuyenhoandan2",0,totalcount, "3000/1: ")
end

function muacuuchuyenhoandan2(n_key)
if n_key*3000 > GetCash() then
		Talk(1,"","Không đủ ngân lượng")
		return 1
end 

	for k=1,n_key do 		
	AddItem(1,0,0,5,0,0,0); ---
	Pay(3000)
	end
end
--------------------------------------------------------------------------------
function muaodauhoan()
local totalcount =CalcFreeItemCellCount();
	AskClientForNumber("muaodauhoan2",0,totalcount, "3000/1: ")
end

function muaodauhoan2(n_key)
if n_key*3000 > GetCash() then
		Talk(1,"","Không đủ ngân lượng")
		return 1
end 

	for k=1,n_key do 		
	AddItem(1,1,0,5,0,0,0);
	Pay(3000)
	end
end
--------------------------------------------------------------------------------
function muanguhoangoclohoan()
local totalcount =CalcFreeItemCellCount();
	AskClientForNumber("muanguhoangoclohoan2",0,totalcount, "4000/1: ")
end

function muanguhoangoclohoan2(n_key)
if n_key*4000 > GetCash() then
		Talk(1,"","Không đủ ngân lượng")
		return 1
end 

	for k=1,n_key do 		
	AddItem(1,2,0,5,0,0,0);
	Pay(4000)
	end
end
--------------------------------------------------------------------------------
function nguhoangoclohoannhanh()
local nJxb = 240000
if GetCash() < nJxb then
	Msg2Player(format("Cần ít nhất 240.000 lượng - 24 vạn trong rương",nJxb))
	return
end
	local totalcount =CalcFreeItemCellCount();
	if totalcount == 0 then 
        Say("<color=yellow>Đại hiệp đã có đầy rương máu.",0)
		return
	end	
	for k=1,totalcount do 		
	AddItem(1,2,0,5,0,0,0);
	Pay(4000)
	end
end
--------------------------------------------------------------------------------
function no()
end;
