Include("\\script\\missions\\dungeon\\dungeons\\shiliantang\\shiliantang.lua")
Include("\\script\\missions\\dungeon\\npcdialog.lua")
Include("\\script\\dailogsys\\dailogsay.lua")

local _CallTower = function()
	tbDungeonManager:DoTempletFun("Thí Luyện Đường", "CallTower")
end

local _CallBackTower = function()
	tbDungeonManager:DoTempletFun("Thí Luyện Đường", "CallBackTower")
end

function main()
	local szTitle = "<color=yellow>Triệu tập phù<color> này tại địa điểm chỉ định có thể triệu tập<color=red>cung tiễn thủ<color>, cũng có thể triệu tập <color=red> cung tiễn thủ<color> tại vị trí khác."
	
	if tbDungeonManager:DoTempletFun("Thí Luyện Đường", "CheckOwnerInDungeon") then
		local tbOpt = 
		{
			{"Tại đây triệu tập cung tiễn thủ", %_CallTower},
			{"Triệu tập cung tiễn thủ vào địa điểm này", %_CallBackTower},
			{"Hủy bỏ "}
		}
		CreateNewSayEx(szTitle, tbOpt)
	end

	return 1
end