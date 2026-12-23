Include("\\script\\missions\\tianchimijing\\floor_templet\\game.lua")

GameFloor2 = Game:new()
GameFloor2.szMapType = "Thiên Trì Mật Cảnh tầng thứ 2" --áÄ±ọàỉÍẳ±ớấắ
GameFloor2.tbForbitItemType = --重载 违禁道具
{
	"TRANSFER", "PK","MATE"
}
GameFloor2.Player = {
	szPath = "\\script\\missions\\tianchimijing\\floor2\\playerfloor2.lua",
	szClassName = "PlayerFloor2"
}

GameFloor2.tbNpcTypeList = --npc的类型
{
	["Rương chứa đồ"] = 
	{
		nNpcId = 625,
		szName = "Rương chứa đồ",
		nLevel = 95,		
		szPosPath = "\\settings\\maps\\tianchimijing\\floor2\\pannier.txt",
		szScriptPath = "\\script\\missions\\tianchimijing\\floor2\\chuwuxiang.lua"
	},
	["Chủ dược điếm"] = 
	{
		nNpcId = 389,
		szName = "Chủ dược điếm",
		nLevel = 95,
		szPosPath = "\\settings\\maps\\tianchimijing\\floor2\\drugstore.txt",
		szScriptPath = "\\script\\missions\\tianchimijing\\floor2\\yaodian.lua"
	},	
	["Thợ rèn"] = 
	{
		nNpcId = 197,
		szName = "Thợ rèn",
		nLevel = 95,
		szPosPath = "\\settings\\maps\\tianchimijing\\floor2\\smithy.txt",
		szScriptPath = "\\script\\missions\\tianchimijing\\floor2\\tiejiang.lua"
	},
	["Người tiếp dẫn Mật Cảnh tầng 3"] = 
	{
		nNpcId = 108,
		szName = "Người tiếp dẫn Mật Cảnh tầng 3",
		nLevel = 95,
		szPosPath = "\\settings\\maps\\tianchimijing\\floor2\\tofloor3npc.txt",
		szScriptPath = "\\script\\missions\\tianchimijing\\floor2\\tofloor3npc.lua",
	} 
}
GameFloor2.tbTrapList = 
{

}

function GameFloor2:AddAllNpc()
	for key, value in self.tbNpcTypeList do
		self:AddANpc(key, value.szPosPath)
	end
end

function GameFloor2:Start()
	self:RegAll()
	self:AddAllTrap()
	self:AddAllNpc()
end

GameFloor2:AssociateMap(936)
GameFloor2:SetForbitItem()
