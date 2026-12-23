Include("\\script\\activitysys\\config\\39\\extend.lua")
Include("\\script\\activitysys\\config\\39\\variables.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\activitysys\\config\\39\\seed.lua")

function main()
	if tbValenTree:IsDuring() ~= 1 then
		return 1
	end
	if PlayerFunLib:CheckTotalLevel(120,"default",">=") ~= 1 then
		return 1 
	end
	if PlayerFunLib:CheckFreeBagCell(1, "default") ~= 1 then
		return 1
	end
--By: NgaVN -- 	sử dụng tối đa 30 vật phẩm Sử dụng Dị Hương Hoa Hồng và Đậu Hồng
	if pActivity:CheckTaskDaily(TSK_AWARD_USE_TIME, 30, "Sử dụng Dị Hương Hoa Hồng và Đậu Hồng đã đạt đến giời hạn","<") ~= 1 then
		return 1
	end
	pActivity:AddTaskDaily(TSK_AWARD_USE_TIME, 1)
--By: NgaVN -- 3.000.000 điểm kinh nghiệm	
	local tbAward = {
		--{szName="Huyền tinh",tbProp={6,1,147,1,0,0},nExpiredTime=20120301,},
		--{nJxb = 1},
		{szName = "Điểm kinh nghiệm", nExp=3000000};
		}
	
	tbAwardTemplet:Give(tbAward, 1, {EVENT_LOG_TITLE, "use meiguiyixiang"})
end