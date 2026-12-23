Include("\\script\\lib\\composeex.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\global\\login_head.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\taskweekly_lib.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\bittask_lib.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")


function scriptthorenall()
	local tbOpt = {
		{"Mở Shop Bán Đồ",moshopbando},
		{"Mua Đồ Dã Tẩu",muadodatautr},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
end;
--------------------------------------------------------------------------------
function moshopbando()
Sale(183)
end
--------------------------------------------------------------------------------
function muadodatautr()
	local tbOpt = {
		{"Đồng ý Mua",muadodatautr2},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
end
function muadodatautr2()
if( SubWorldIdx2ID( SubWorld ) == 11 ) then
	if GetCash() < 3000 then
		Talk(1,"","Không đủ ngân 3000 lượng")
		return 1
	end 		
		AddItemEx(0,0,0,0,0,2,3,2,127,0)
		Pay(3000)
elseif( SubWorldIdx2ID( SubWorld ) == 78 ) then
	if GetCash() < 2700 then
		Talk(1,"","Không đủ ngân 2700 lượng")
		return 1
	end 		
		AddItemEx(0,0,0,0,0,0,3,0,127,0)
		Pay(2700)
elseif( SubWorldIdx2ID( SubWorld ) == 1 ) then
	if GetCash() < 3000 then
		Talk(1,"","Không đủ ngân 3000 lượng")
		return 1
	end 		
		AddItemEx(0,0,0,0,0,3,3,1,127,0)
		Pay(3000)
elseif( SubWorldIdx2ID( SubWorld ) == 162 ) then
	if GetCash() < 2700 then
		Talk(1,"","Không đủ ngân 2700 lượng")
		return 1
	end 		
		AddItemEx(0,0,0,0,0,5,3,1,127,0)
		Pay(2700)
elseif( SubWorldIdx2ID( SubWorld ) == 37 ) then
	if GetCash() < 2700 then
		Talk(1,"","Không đủ ngân 2700 lượng")
		return 1
	end 		
		AddItemEx(0,0,0,0,0,1,3,4,127,0)
		Pay(2700)
elseif( SubWorldIdx2ID( SubWorld ) == 80 ) then
	if GetCash() < 2700 then
		Talk(1,"","Không đủ ngân 2700 lượng")
		return 1
	end 		
		AddItemEx(0,0,0,0,0,5,3,3,127,0)
		Pay(2700)
elseif( SubWorldIdx2ID( SubWorld ) == 176 ) then
	if GetCash() < 3000 then
		Talk(1,"","Không đủ ngân 3000 lượng")
		return 1
	end 		
		AddItemEx(0,0,0,0,0,2,3,1,127,0)
		Pay(3000)
else
	Talk(1,"","Tại đây không có bán gì ngươi cần đâu")
	return 1
end
end
--------------------------------------------------------------------------------
function no()
end;
