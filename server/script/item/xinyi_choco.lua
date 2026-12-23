IL("SETTING")
IL("LEAGUE")
Include("\\script\\lib\\gb_modulefuncs.lua")

TSK_VALENTINE = 1553
function main(nItemIdx)
if (gb_GetModule("Lễ vật tình nhân") == 1) then
	if (GetSex() == 0) then
		if (GetTask(TSK_VALENTINE) >= 99) then
			Say("<#> Bạn đã ăn <color=yellow>99 miếng Sô cô la tình yêu<color>, tiếp tục ăn coi chừng sâu răng đấy!", 0)
			return 1
		end
		AddOwnExp(1000000)
		AddSkillState(440, 20, 1,32400)--30分钟内获得双倍经验时间。
		AddSkillState(450, 20, 1,32400)--幸运值30分钟内增加20点。
		SetTask(TSK_VALENTINE, GetTask(TSK_VALENTINE) + 1)
		if (GetTask(TSK_VALENTINE) == 99) then
			Msg2Player("<#> Bạn sử dụng một đóa hoa hồng tình ý nhận được 100 vạn điểm kinh nghiệm, tăng đôi kinh nghiệm + 20 điểm may mắn trong nửa giờ ")
		else
			Msg2Player("<#> Bạn ăn một miếng Sô cô la tình yêu nhận được 100 vạn điểm kinh nghiệm, kinh nghiệm tăng đôi + 20 điểm may mắn trong nửa tiếng. Bạn còn có thể sử dụng"..(99 - GetTask(TSK_VALENTINE)).."miếng Sô cô la tình yêu.")
		end
		return
	else
		Msg2Player("<#> Chỉ có tráng sĩ mới được ăn Sô cô la tình yêu thôi!")
		return 1
	end
end
end