
function main()
	SetTask(5953, GetTask(5953) + 10)
	Msg2Player("Điểm tích lũy nâng cấp thần mã được tăng lên <color=green>"..GetTask(5953).." điểm<color>!")
	return 0
end