IncludeLib("SETTING"); --载入SETTING脚本指令库

function main()
	--Msg2Player("此功能稍后开放.多谢支持!")
	--return 1
	if (GetNpcExpRate() <= 100) then
		AddSkillState(440, 1, 1, 64800);
	else
		Say("Xin lỗi! Tạm thời không thể sử dụng được Tiên Thảo Lộ. ", 0)
		return 1
	end
	return 0
end