Include("\\script\\missions\\qianchonglou\\rule.lua")
Include("\\script\\missions\\qianchonglou\\challenger.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
IncludeLib("SETTING")
function signup()
	if tbPlayerHandle:CheckDate() ~= 1 then
		local nAwardPoint = tbPlayerHandle:GetAwardPoint(nPoint)
		if nAwardPoint > 0 then
			return Talk(1, "", "Ngươi phải nhận phần thưởng trước đó mới tiếp tục tham gia được.")
		end
	end
	if ST_IsTransLife() ~= 1  and GetLevel() < 120 then
		return Talk(1, "", format("%d cấp trở xuống không thể tham gia hoạt động này", 120))
	end
	local pDungeonType = DungeonType["endless tower"]
	local pChallenger = tbChallenger:new()
	pChallenger:Update()
	if pChallenger:GetPlayTime() <= 0 then
		return Talk(1, "", "Thời gian hôm nay của các hạ đã sử dụng hết")
	end
	if pDungeonType then
		local pDungeon = pDungeonType:new_dungeon(pDungeonType.TEMPLATE_MAP_ID, {pChallenger})
		if pDungeon then
			pChallenger:Update()
			local nMapId, nX, nY = pDungeon:GetTowerPos()
			NewWorld(nMapId, nX, nY)
		else
			print("fail")
		end
	end
end

function give_award()
	local nAwardPoint = tbPlayerHandle:GetAwardPoint(nPoint)
	if nAwardPoint <= 0 then
		return Talk(1, "","Điểm phần thưởng của các hạ không đủ để sử dụng phần thưởng này")
	end
	Msg2Player(format("Ngươi đã nhận %d phần thưởng của điểm phần thưởng.", nAwardPoint))
	tbPlayerHandle:SetAwardPoint(0)
end
--Đóng tính năng thiên trùng lâu - Modified By DinhHQ - 20120402
function dialog()
--do return end
	local szTitle = "Sau khi mở phó bản, mỗi người chơi sẽ nhận được số điểm cơ sở nhất định, mỗi lần phát ra công kích sẽ tiêu hao điểm cơ sở. Các bạo nộ không giống nhau sẽ tiêu hao điểm cơ sở không giống nhau, có thể thông qua việc nhấn chuột vào bên phải bên trái trên màn hình để đổi đẳng cấp bạo nộ. Đẳng cấp bạo nộ càng cao, thì tỉ lệ đánh trúng quái vật càng lớn. Sau khi đánh trúng quái vật sẽ nhận được phần thưởng, khi điểm cơ sở bị tiêu hao hết, thì cũng có thể dùng điểm phần thưởng để đổi bạo nộ. Cứ mỗi lần đánh trúng số lượng quái vật nhất định, thì có thể nhận được lượng bạo nộ tương đối lớn, có thể đánh trúng tất cả địch nhân trong phạm vi xung quanh."
	local tbOpt = 
	{
		{"Ta muốn tham gia", signup},
		{"Nhận lãnh phần thưởng", give_award},
		{"Hủy bỏ "}
	}
	CreateNewSayEx(szTitle, tbOpt)
end


Include("\\script\\misc\\eventsys\\type\\npc.lua")

--pEventType:Reg("Chưởng Đăng Cung Nữ","Thiên Trùng Lâu", dialog, {})