IL("SETTING")
IL("LEAGUE")
Include("\\script\\lib\\gb_modulefuncs.lua")

TSK_VALENTINE = 1553
function main()
if (gb_GetModule("Lễ vật tình nhân") == 1) then
	if (GetSex() == 1) then
		if (GetTask(TSK_VALENTINE) >= 99) then
				Say("<#> Bạn đã sử dụng <color=yellow>99 đóa hoa hồng tình ý<color>, làm đồ trang sức dễ bị đố kỵ lắm đó!", 0)
				return 1
		end
		AddOwnExp(1000000)
		AddSkillState(440, 20, 1,32400)--30分钟内获得双倍经验时间。
		AddSkillState(450, 20, 1,32400)--幸运值30分钟内增加20点。
		SetTask(TSK_VALENTINE, GetTask(TSK_VALENTINE) + 1)
		if (GetTask(TSK_VALENTINE) == 99) then
			Msg2Player("<#> Bạn sử dụng một đóa hoa hồng tình ý nhận được 100 vạn điểm kinh nghiệm, tăng đôi kinh nghiệm + 20 điểm may mắn trong nửa giờ ")
		else
			Msg2Player("<#> Bạn đã sử dụng một đóa hoa hồng tình ý nhận được 100 vạn điểm kinh nghiệm, đồng thời nội trong nửa giờ tăng đôi điểm kinh nghiệm + 20 điểm may mắn. Bạn còn có thể sử dụng"..(99 - GetTask(TSK_VALENTINE)).."đóa hoa hồng tình ý.")
		end
		return
	else
		Msg2Player("<#> Chỉ có phái nữ mới sử dụng được hoa hồng tình ý thôi!")
		return 1
	end
end
end