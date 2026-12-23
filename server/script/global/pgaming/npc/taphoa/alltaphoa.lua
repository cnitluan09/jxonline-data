Include("\\script\\lib\\composeex.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\global\\login_head.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\taskweekly_lib.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\bittask_lib.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")


function scripttaphoaall()
	local tbOpt = {
		{"Mở Shop Bán Đồ",moshopbando},
		{"Mua Thổ Địa Phù",muathodiaphu},
		{"Mua Đồ Dã Tẩu",muadodatau},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
end;
--------------------------------------------------------------------------------
function moshopbando()
Sale(183)
end
--------------------------------------------------------------------------------
function muadodatau()
	local tbOpt = {
		{"Đồng ý Mua",muadodatau2},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
end
function muadodatau2()
if( SubWorldIdx2ID( SubWorld ) == 11 ) then
	if GetCash() < 1800 then
		Talk(1,"","Không đủ ngân 1800 lượng")
		return 1
	end 		
		AddItemEx(0,0,0,0,8,0,5,2,127,0)
		Pay(1800)
elseif( SubWorldIdx2ID( SubWorld ) == 78 ) then
	if GetCash() < 3700 then
		Talk(1,"","Không đủ ngân 3700 lượng")
		return 1
	end 		
		AddItemEx(0,0,0,0,6,1,4,4,127,0)
		Pay(3700)
elseif( SubWorldIdx2ID( SubWorld ) == 1 ) then
	if GetCash() < 1000 then
		Talk(1,"","Không đủ ngân 1000 lượng")
		return 1
	end 		
		AddItemEx(0,0,0,0,8,0,4,2,127,0)
		Pay(1000)
elseif( SubWorldIdx2ID( SubWorld ) == 162 ) then
	if GetCash() < 3000 then
		Talk(1,"","Không đủ ngân 3000 lượng")
		return 1
	end 		
		AddItemEx(0,0,0,0,6,0,5,3,127,0)
		Pay(3000)
elseif( SubWorldIdx2ID( SubWorld ) == 37 ) then
	if GetCash() < 1800 then
		Talk(1,"","Không đủ ngân 1800 lượng")
		return 1
	end 		
		AddItemEx(0,0,0,0,8,1,5,2,127,0)
		Pay(1800)
elseif( SubWorldIdx2ID( SubWorld ) == 80 ) then
	if GetCash() < 1000 then
		Talk(1,"","Không đủ ngân 1000 lượng")
		return 1
	end 		
		AddItemEx(0,0,0,0,8,1,4,2,127,0)
		Pay(1000)
elseif( SubWorldIdx2ID( SubWorld ) == 176 ) then
	if GetCash() < 1600 then
		Talk(1,"","Không đủ ngân 1600 lượng")
		return 1
	end 		
		AddItemEx(0,0,0,0,5,2,5,1,127,0)
		Pay(1600)
else
	Talk(1,"","Tại đây không có bán gì ngươi cần đâu")
	return 1
end
end
--------------------------------------------------------------------------------
function muathodiaphu()
local totalcount =CalcFreeItemCellCount();
	AskClientForNumber("muangankieukhudocdan2",0,totalcount, "500/1: ")
end

function muangankieukhudocdan2(n_key)
if n_key*500 > GetCash() then
		Talk(1,"","Không đủ ngân lượng")
		return 1
end 

	for k=1,n_key do 		
	AddItem(5,0,0,0,0,0);
	Pay(500)
	end
end
--------------------------------------------------------------------------------
function no()
end;
