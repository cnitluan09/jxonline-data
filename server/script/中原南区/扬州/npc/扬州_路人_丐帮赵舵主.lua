-- 扬州 路人NPC 丐帮赵舵主（丐帮30级任务）
-- byÊºDan_Deng(2003-07-28)
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main()
	if allbrother_0801_CheckIsDialog(193) == 1 then
		allbrother_0801_FindNpcTaskDialog(193)
		return 0;
	end
	UTask_gb = GetTask(8)
	if (UTask_gb == 30*256+10) then		--30级任务开始
		Talk(3,"","Triệu Đà chủ! La trưởng lão bảo đệ tử đến hỏi nguyên nhân tại sao trễ hẹn!","Là vì gần đây nơi đây xảy ra nhiều chuyện lạ kỳ. Đệ tử bổn trại đến Thục Cương sơn săn bắn đều không thấy trở về! Hình như trên đó có ma quỷ ","Có chuyện này sao? Đệ tử sẽ lên Thục Cương sơn một chuyến!")
		SetTask(8,30*256+20)
		AddNote("Triệu đà chủ nói cho bạn biết tại Thục Cương sơn có đệ tử mất tích, bạn quyết định đi điều tra ")
		Msg2Player("Triệu đà chủ nói cho bạn biết tại Thục Cương sơn có đệ tử mất tích, bạn quyết định đi điều tra ")
	elseif (UTask_gb == 30*256+30) then		--30级任务结束
		Talk(3,"","Triệu Đà chủ! Kỳ thực không có ma quỷ! Mà là bọn sát thủ Kim quốc đã phuc ở đấy bắt tất cả đệ tử Cái bang. Tại họ đã cứu được họ về!","Nguyên do là vậy! Ngươi còn trẻ mà bản lĩnh cao cường! Bội phục!","Phiền ngươi mang van thư này về cho la tưởng lão, trong đó ta đã trình tấu rất chi tiết!")
		SetTask(8,30*256+40)
		AddEventItem(81)
		AddNote("Cứu được các đệ tử bị bắt, nói sự tình cho Triệu Đà chủ, nhận được văn thư ")
		Msg2Player("Cứu được các đệ tử bị bắt, nói sự tình cho Triệu Đà chủ, nhận được văn thư ")
	elseif ((UTask_gb == 30*256+40) and (HaveItem(81) == 0)) then		-- 任务中，道具丢了
		Talk(1,"","Mất rồi à! Khổ thân ta lại phải viết một quyển khác!")
		AddEventItem(81)
	else
		Talk(1,"","Kim binh ngày một lộng hành. Xem ra Dương Châu đã không thể bình yên nữa rồi!")
	end
end;
