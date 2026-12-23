Include("\\script\\missions\\tianchimijing\\floor_templet\\game.lua")

YueGeDaoWorld = Game:new()
YueGeDaoWorld.szMapType = "Nguyệt Ca Đảo" --áÄ±ọàỉÍẳ±ớấắ

YueGeDaoWorld.tbForbitItemType = --重载 违禁道具
{
	"TRANSFER","MATE"
}

YueGeDaoWorld.Player = {
	szPath = "\\script\\missions\\yuegedao\\yuegedao\\yuegedaoplayer.lua",
	szClassName = "YueGeDaoPlayer",
}

YueGeDaoWorld.PlayerEnterTrapTime = {
}

YueGeDaoWorld.tbNpcTypeList = --npc的类型
{
	["Nguyệt Ca Võ Vệ 1"] = 
	{
		nNpcId = 1847,
		szName = "Nguyệt Ca Võ Vệ",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\yuegedao\\yuegewuwei1.txt",
		szScriptPath = "\\script\\missions\\yuegedao\\yuegedao\\yuegewuwei1.lua",
	},
	["Nguyệt Ca Võ Vệ 2"] = 
	{
		nNpcId = 1847,
		szName = "Nguyệt Ca Võ Vệ",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\yuegedao\\yuegewuwei2.txt",
		szScriptPath = "\\script\\missions\\yuegedao\\yuegedao\\yuegewuwei2.lua",
	},
	["Nguyệt Ca Đảo Chủ"] = 
	{
		nNpcId = 1849,
		szName = "Nguyệt Ca Đảo Chủ",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\yuegedao\\yuegedaozhu.txt",
		szScriptPath = "\\script\\missions\\yuegedao\\yuegedao\\yuegedaozhu.lua",
	},
	["Thụ Mộc"] = 
	{
		nNpcId = 1861,
		szName = "Thụ Mộc",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\yuegedao\\shumu.txt",
		szScriptPath = "\\script\\missions\\yuegedao\\yuegedao\\shumu.lua",
	},
	["Nguyệt Ca Kiếm Thị"] = 
	{
		nNpcId = 1848,
		szName = "Nguyệt Ca Kiếm Thị",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\yuegedao\\yuegejianshi.txt",
		szScriptPath = "\\script\\missions\\yuegedao\\yuegedao\\yuegejianshi.lua",
	},
	["Bia Đá"] = 
	{
		nNpcId = 1865,
		szName = "Bia Đá",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\yuegedao\\shibei.txt",
		szScriptPath = "\\script\\missions\\yuegedao\\yuegedao\\shibei.lua",
	},
	["Bia Đá Kiếm Gia"] = 
	{
		nNpcId = 1860,
		szName = "Bia Đá Kiếm Gia",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\yuegedao\\shibeiex.txt",
		szScriptPath = "\\script\\missions\\yuegedao\\yuegedao\\shibeiex.lua",
	},
	["Kiếm Si"] = 
	{
		nNpcId = 1853,
		szName = "Kiếm Si",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\yuegedao\\jianchi.txt",
	},
	["Kiếm Cuồng"] = 
	{
		nNpcId = 1854,
		szName = "Kiếm Cuồng",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\yuegedao\\jiankuang.txt",
	},
	["Võ lâm nhân sĩ của Thần trí bất thanh"] = 
	{
		nNpcId = 1854,
		szName = "Võ lâm nhân sĩ của Thần trí bất thanh",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\yuegedao\\shenzhibuqingdewulingrenshi.txt",
	},
	["Thuyền Phu Nguyệt Ca Đảo"] = 
	{
		nNpcId = 240,
		szName = "Thuyền Phu Nguyệt Ca Đảo",
		nLevel = 95,
		szPosPath = "\\settings\\maps\\yuegedao\\yuegedao\\chuanfu.txt",
		szScriptPath = "\\script\\missions\\yuegedao\\yuegedao\\chuanfu.lua",
	},
}
YueGeDaoWorld.tbTrapList = 
{
--	["A1"] =
--	{
--		szPosPath = "",--Trap点的坐标文件
--		szTrapFile = "",--Trap脚本的路径
--	},
}

function YueGeDaoWorld:AddAllNpc()
	for key, value in self.tbNpcTypeList do
		self:AddANpc(key, value.szPosPath)
	end
end

function YueGeDaoWorld:Start()
	self:RegAll()
	self:AddAllTrap()
	self:AddAllNpc()
end

YueGeDaoWorld:AssociateMap(968)
YueGeDaoWorld:SetForbitItem()
