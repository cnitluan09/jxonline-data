
IncludeLib("BATTLE");
Include("\\script\\item\\battles\\songjinskill.lua");

egg_tbAward	=
{
	{szName = "Kim Chi Chiến Hồn ", 	nRate = 0.05, tbSkill = {add466}},
	{szName = "Mộc Chi Chiến Hồn ", 	nRate = 0.05, tbSkill = {add466}},
	{szName = "Thủy Chi Chiến Hồn ", 	nRate = 0.05, tbSkill = {add466, add469}},
	{szName = "Hỏa Chi Chiến Hồn ", 	nRate = 0.05, tbSkill = {add466, add468}},
	{szName = "Thổ Chi Chiến Hồn ", 	nRate = 0.05, tbSkill = {add466, add467}},
	{szName = "Kim Chi Hộ giáp  ", 	nRate = 0.05, tbSkill = {add474}},
	{szName = "Mộc Chi Hộ giáp  ", 	nRate = 0.05, tbSkill = {add477}},
	{szName = "Thủy Chi Hộ giáp  ", 	nRate = 0.05, tbSkill = {add476}},
	{szName = "Hỏa Chi Hộ giáp  ", 	nRate = 0.05, tbSkill = {add473}},
	{szName = "Thổ Chi Hộ giáp  ", 	nRate = 0.05, tbSkill = {add475}},
	{szName = "Kim Chi Lợi Nhận", 	nRate = 0.05, tbSkill = {add479, add487, add487_1}},	-- ???
	{szName = "Mộc Chi Lợi Nhận", 	nRate = 0.05, tbSkill = {add480, add485}},
	{szName = "Thủy Chi Lợi Nhận", 	nRate = 0.05, tbSkill = {add481, add486}},
	{szName = "Hỏa Chi Lợi Nhận", 	nRate = 0.05, tbSkill = {add482}},
	{szName = "Thổ Chi Lợi Nhận", 	nRate = 0.05, tbSkill = {add483}},
	{szName = "Ngũ Hoa Lộ ", 	nRate = 0.05, tbSkill = {add472_1, add472_2, add490_1}},
	{szName = "Hậu Nghệ Chi Nhãn ", 	nRate = 0.05, tbSkill = {add495}},
	{szName = "Bạch Câu Hộ uyển", 	nRate = 0.05, tbSkill = {add496}},
	{szName = "Tật phong ngoa ", 	nRate = 0.05, tbSkill = {add493}},
	{szName = "Thần bí vật phẩm ", 	nRate = 0.05, tbSkill = {add466, add469, add468, add467, add474, add476, add477, add473, add475, add479, 
			add487, add487_1, add480, add485, add481, add486, add472_1, add472_2, add482, add483, add490_1, add493, add495, add496}},
}
egg_nTotalRate	= 100;

function main(nItemIndex)	
	local nRate		= random(egg_nTotalRate);
	local nNowRate	= 0;
	for i = 1, getn(egg_tbAward) do
		nNowRate = nNowRate + floor(egg_tbAward[i].nRate * egg_nTotalRate);
		if (nRate <= nNowRate) then
			egg_addskill(i);
			break;
		end
	end
end

function egg_addskill(nIndex)
	local nRate	= random(getn(egg_tbAward[nIndex].tbSkill));
	Msg2Player(format("Chúc mừng ngươi gặp được<color=yellow>%s<color>", egg_tbAward[nIndex].szName));
	egg_tbAward[nIndex].tbSkill[nRate]();
	
	WriteLog(format("[%s]\t Date:%s\t Account:%s\t Name:%s\tAward:%s \tProbability:%d",
				"Trứng nhiều màu may mắn",
				GetLocalDate("%y-%m-%d %H:%M:%S"),
				GetAccount(),
				GetName(),
				egg_tbAward[nIndex].szName,
				egg_tbAward[nIndex].nRate));
end