---------------Youtube PGaming---------------
IncludeLib("ITEM")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")

function myplayersex()
	if GetSex() == 1 then 
		return "Nữ Hiệp";
	else
		return "Đại Hiệp";
	end
end
----------------------------------------------------
function main()

------------------------------------
if GetLevel() < 50 then
	Talk(1,"",""..myplayersex().." Chưa Đủ Cấp 50 không thể sử dụng")
return 1 end	
tbAwardTemplet:GiveAwardByList(tbAward,1)		
end
-----------------------------------------------------------------------------------------------------------------------
tbAward = {
	[1] = {
		{nExp_tl=500000},
	},
	[2] = {
		{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,nExpiredTime=43200,nRate=3},	
		{szName="Phúc Duyên Lộ Đại",tbProp={6,1,124,1,0,0},nCount=1,nRate=2},
		{szName="Phúc Duyên Lộ Trung",tbProp={6,1,123,1,0,0},nCount=1,nRate=5},
		{szName="Phúc Duyên Lộ Tiểu",tbProp={6,1,122,1,0,0},nCount=1,nRate=10},
		{szName="Huyền Tinh Cấp 4",tbProp={6,1,147,4,0,0,0}, tbParam={60},nCount=1,nRate=30},
		{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nExpiredTime=43200,nRate=0.5},
		{szName="Lệnh Bài Phong Lăng Độ",tbProp={4,489},nCount=1,nRate=0.1,nExpiredTime=43200},
		{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},tbParam={60},nCount=1,nRate=0.005},	
		{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
		{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0}, tbParam={60},nCount=1,nRate=0.005},
	},
}
------------------------------------------------------------------------------------------------------------------------------------------------