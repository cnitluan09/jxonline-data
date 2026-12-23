-- 钰龙英雄帖使用脚本
Include("\\script\\global\\playerlist.lua")
Include("\\script\\lib\\player.lua")
Include("\\script\\missions\\maze\\head.lua")

function main(nItemIndex)
	local player = PlayerList:GetPlayer(PlayerIndex)
	if (not player) then
		return 1
	end
	if (player:GetTask(TASK_MAZEINVITATION) ~= 0) then
		player:Say("Ngọc Long Anh Hùng Thiếp mỗi người chỉ được sử dụng một lần")
	elseif (player:GetLevel() < 120) then
		player:Say("Cấp 120 trở lên mới có thể sử dụng Ngọc Long Anh Hùng Thiếp")
	else
		player:SetTask(TASK_MAZEINVITATION, 1)
		player:Say("Ngọc Long Sơn Trang xin mời các hạ ghé thăm Thí Kiếm Cốc, Chu Quân là Thiên Xu Hộ Kiếm Sứ sẽ ở Thí Kiếm Cốc cung nghênh các hạ đại giá quang lâm, có thể thông qua các Xa Phu ở các thành thị để đi đến Thí Kiếm Cốc.")
		return 0
	end
	return 1
end
