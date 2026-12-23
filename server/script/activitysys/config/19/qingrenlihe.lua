Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\activitysys\\config\\19\\valentinehead.lua")

function IsInValentineEx()
	local nDate = tonumber(GetLocalDate("%Y%m%d"))	
	if ACTIVITY_STARTTIME <= nDate and nDate <= 20110223 then
		return 1
	end
	Msg2Player("Không phải trong thời gian diễn ra hoạt động, đạo cụ không có hiệu lực")
	return 0
end


function main()
	
	if IsInValentineEx() ~= 1 then
		return
	end
	
	if CheckValentineLevel() ~= 1 then
		return 1
	end
	
	if pActivity:CheckTask(QingRenLiHeExpLimit,500000000 ,"Thông qua Lễ Hộp tình Nhân nhận đựợc tổng kinh nghiệm đã đạt đến giới hạn","<") ~= 1 then
		return 1
	end
	
	local tbAward = 
	{
		{nExp_tl = 5000000},
	}
	tbAwardTemplet:GiveAwardByList(tbAward, "Lễ Tình Nhân năm 2011, mở Lễ Hộp Tình Nhân")
	pActivity:AddTask(QingRenLiHeExpLimit,5000000)
end