Include("\\script\\event\\pingzi\\200805\\pingzi.lua");	-- 拼字游戏
Include("\\script\\event\\young_hero\\hero.lua");		-- 少年英雄
Include("\\script\\task\\system\\task_string.lua");
function main()
	wannianjia_main();
end


function wannianjia_main()
	local nDateH = tonumber(GetLocalDate("%Y%m%d%H"));
	local tbSay = 
	{
		"<dec><npc>Võ Lâm Truyền Kỳ đã bước sang tuổi thứ 3, chúc mừng quốc thái dân an, nhà nhà hạnh phúc, người người ấm no. Chẳng hay đại hiệp cần gì?",
	}
	if pingzi0805:IsActTime() then
		tinsert(tbSay, "Ta muốn tiến hành ghép chữ./#pingzi0805:main()");
	end
	if (nDateH >= hero_nDate_S and nDateH <= hero_nDate_E) then
		tinsert(tbSay, "Ta muốn tham gia hoạt động Anh Hùng Thiếu Niên/#here_main()");
	end
	tinsert(tbSay, "Tìm hiểu cách đổi phần thưởng/wannianjia_Detailed");
	tinsert(tbSay, "Ta sẽ ghé lại sau/OnCancel");
	CreateTaskSay(tbSay);
end
--了解兑换奖励
function wannianjia_Detailed(nStep)
	local tbSay = 
	{
		"<dec><npc>Có 2 hoạt động lớn, đại hiệp muốn tìm hiểu hoạt động nào?",
		"Tìm hiểu Hoạt động ghép chữ/#pingzi0805:Detailed()",
		"Tìm hiểu Hoạt động Anh Hùng Thiếu Niên/#hero_intruduction()",
		"Trở lại/wannianjia_main"
	}
	
	CreateTaskSay(tbSay);
end


function OnCancel()
	
end