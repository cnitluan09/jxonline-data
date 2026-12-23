Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")

function main()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<npc>ác Lang Bang là một đám cường đạo trong ác Lang Cốc, do đó mới có tên là ác Lang Cốc. Bọn người này chuyên đi làm hại dân lành, làm ô uế thanh danh của những người trong giang hồ, rất nhiều anh hùng hảo hớn đều muốn trừ hại nó. Nhưng mà nghe đồn rằng đám người của ác Lang Bang này đang nắm giữ chiêu thức thất truyền đã lâu của chốn võ lâm đó là Hộ Thể Thần Công, những loại binh khí đao kiếm bình thường đều không thể đã thương được nó. 30 năm trước có một đại hiệp giang hồ kỳ tài đã phát minh ra được “ Càn Khôn Tích Lịch Đơn”, nghe nói Càn Khôn Tích Lịch Đơn có uy lực vô song, nếu đại hiệp có thể tìm được “Càn Khôn Tích Lịch Đơn”. thì ta nghĩ rằng sẽ dễ dàng mà đối phó với Hộ Thể Thần Công của đám người ác Lang Bang này, để trả lại cho bá tánh đại Tống cuộc sống yên bình."
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex)
	tinsert(tbDailog, {"Ta muốn rời khỏi đây!", GoToWaiMian})
	tinsert(tbDailog, {"Đợi một lát"})
	CreateNewSayEx(tbDailog.szTitleMsg, tbDailog)
end

function GoToWaiMian()
	local tbMapList = {{11,3183,5180}, {1,1651,3279}, {37,1704,3222}, {176,1695,3294}, 
											{162,1697,3277}, {78,1596,3379}, {80,1718,3201},}
	local nOutPosId = random(1, getn(tbMapList))
	local tbPos = tbMapList[nOutPosId]
 	NewWorld(tbPos[1], tbPos[2], tbPos[3]) 	
end
