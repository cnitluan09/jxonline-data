IncludeLib("SETTING"); --载入SETTING脚本指令库

function main()
	--Msg2Player("此功能稍后开放.多谢支持!")
	--return 1
	if (GetNpcExpRate() <= 100) then
		AddSkillState(440, 1, 1, 32400);
	else
		Say("Hiện tại hệ thống đang cho nhân đôi kinh nghiệm, tạm thời không thể sử dụng Tu thân phù.", 0)
		return 1
	end
	return 0
end