Include("\\script\\lib\\composeex.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua")

local tbFormula = 
{
	szName = "Bạch Hổ Kim Bài",
	tbMaterial = {{szName="Hành Hiệp Lệnh",tbProp={6,1,2566,1,0,0},nCount = 1000,},},
	tbProduct = {szName="Bạch Hổ Kim Bài",tbProp={6,1,3183,1,0,0},},
	nWidth = 1,
	nHeight = 1,
	nFreeItemCellLimit = 1,
}
local tbCompose_XinXiaLing2BaiHuJinPai = tbActivityCompose:new(tbFormula, "xingxialin2baihujinpai")


--Tạm đóng tính năng chế tạo Bạch Hổ - Modified By DinhHQ - 20120511
--pEventType:Reg("Hàng rong", "Mua Bạch Hổ Kim Bài", tbCompose_XinXiaLing2BaiHuJinPai.ComposeDailog, {tbCompose_XinXiaLing2BaiHuJinPai})

--Dùng Phong Vân Thạch đổi Bạch Hổ Lệnh - Modified By DinhHQ - 20120612
local tbFormula2 = 
{
	szName = "Bạch Hổ Lệnh",
	tbMaterial = {{szName="Phong Vân Thạch",tbProp={6,1,30224,1,0,0},nCount = 10,},},
	tbProduct = {szName="Bạch Hổ Lệnh",tbProp={6,1,2357,1,0,0},},
	nWidth = 1,
	nHeight = 1,
	nFreeItemCellLimit = 1,
}
local tbCompose_PVT2BHL = tbActivityCompose:new(tbFormula2, "DungPhongVanThachDoiBachHoLenh")
-- pEventType:Reg("Hàng rong", "Đổi Bạch Hổ Lệnh", tbCompose_PVT2BHL.ComposeDailog, {tbCompose_PVT2BHL})