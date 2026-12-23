Include("\\script\\lib\\string.lua");
Include("\\script\\event\\newyear_2009\\taskctrl.lua");

local wuguo_tbFormulaList = 
{
	[1] =
	{
		szFailMsg = "<color=red>Chỉ dùng mấy nguyên liệu này thì không thể đổi phần thưởng Ngũ Quả Mừng Xuân được, đại hiệp phải tìm đủ nguyên liệu đi đã<color>",
		nFreeItemCellLimit = 1,
		tbMaterial = 
		{
			{szName = "Mãng Cầu",	tbProp={6, 1, 1886, 1, 0, 0}, 	nCount = 2},
			{szName = "Dừa", 	tbProp={6, 1, 1887, 1, 0, 0}, 	nCount = 1},
			{szName = "Đu Đủ", tbProp={6, 1, 1888, 1, 0, 0}, 	nCount = 1},
			{szName = "Xoài", 	tbProp={6, 1, 1889, 1, 0, 0},	nCount = 1},
			{szName = "Sung",	tbProp={6, 1, 1890, 1, 0, 0},	nCount = 3},
		},
		tbProduct = 
		{
			szName = "Phần thưởng Ngũ Quả Mừng Xuân",
			[1] =
			{
				{szName="Thiệp Như ý ", 	tbProp={6, 1, 1016, 1, 0, 0},	nRate = 50},
				{szName="Thiệp màu", tbProp={6, 1, 1053, 1, 0, 0}, 	nRate = 50},
			},
			[2] = {nExp = 8e6},
			[3] = 
			{
				pFun = function (self, nCount, szLogTilte)
					SetTask(newyear0901_TSK_GetExp_Wuguo, 800 + GetTask(newyear0901_TSK_GetExp_Wuguo));
				end
			}
		},
		pLimitFun = function (self, nCount)
			if (GetTask(newyear0901_TSK_GetExp_Wuguo) + 800 > 40000) then
				Msg2Player("Đại hiệp đã đạt đến kinh nghiệm cao nhất, không thể nhận thêm phần thưởng từ hoạt động Ngũ Quả Mừng Xuân nữa!");
				return 0;
			else
				return 1;
			end
			
		end
	},
}

function newyear0901_wuguo_dialogmain(tbFormulaList, nItemIndex, szDescLink)
	newyear0901_ResetTask();
	
	if (newyear0901_wuguo_IsActDate() ~= 1) then
		return Talk(1, "", "Hoạt động đã kết thúc.")
	end
	
	if (GetLevel() < 50 or GetExtPoint(0) < 1) then
		Say("Đại hiệp vẫn chưa đủ cấp 50 hoặc vẫn chưa nạp thẻ nên không thể tham gia hoạt động này.", 0);
		return 1;
	end
	
	tbFormulaList = tbFormulaList or %wuguo_tbFormulaList
	newyear0901_wuguo_MakeComposeClas(tbFormulaList)
	nItemIndex = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	
	local tbSay = newyear0901_wuguo_Compose:MakeOptByProductName("Ta muốn nhận lãnh", nItemIndex, szDescLink);
	tinsert(tbSay , 1, "<dec>"..szDescLink.."Nếu như tìm đủ 5 loại hoa quả 'Mãng Cầu, Dừa, Đu Đủ, Xoài, Sung' thì sẽ thu được càng nhiều may mắn.");
	tinsert(tbSay , getn(tbSay)+1, "Kết thúc đối thoại/OnCancel");
	CreateTaskSay(tbSay);
end

function newyear0901_wuguo_IsActDate()
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	if (nDate < 20090116 or nDate > 20090215) then
		return 0;
	else
		return 1;
	end
end


--只在对话时产生一次
function newyear0901_wuguo_MakeComposeClas(tbFormulaList)
	if  type(newyear0901_wuguo_Compose) ~= "table" then
		local tbComposeList = tbComposeListForJinNang:new("newyear0901_wuguo_Compose", tbFormulaList)
	end
end
