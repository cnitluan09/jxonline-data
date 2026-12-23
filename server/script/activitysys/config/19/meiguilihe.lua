Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\activitysys\\config\\19\\valentinehead.lua")

function main()
	
	if IsInValentine() ~= 1 then
		return
	end
	
	if CheckValentineLevel() ~= 1 then
		return 1
	end
	
	if pActivity:CheckTask(MeiGuiLiHeAndXiangSiLiHeExpLimit,1000000000,"Thông qua Lễ Hộp Hoa Hồng và Lễ Hộp Tương Tư nhận đựợc tổng kinh nghiệm đã đạt đến giới hạn","<") ~= 1 then
		return 1
	end
	
	local tbAward = 
	{
		{nExp_tl = 5000000},
	}
	tbAwardTemplet:GiveAwardByList(tbAward, "Lễ Tình Nhân năm 2011, mở Lễ Hộp Tình Nhân")
	pActivity:AddTask(MeiGuiLiHeAndXiangSiLiHeExpLimit,5000000)
	
end