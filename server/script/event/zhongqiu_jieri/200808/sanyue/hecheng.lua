--合成月饼
--zhongchaolong
--by 200808


Include("\\script\\event\\zhongqiu_jieri\\200808\\lib\\compose.lua")

local tbFormula = 
{
	
	[1] = 
	{
		tbMaterial = 
		{
			{szName="Lồng đèn bươm bướm", tbProp={6, 1, 1796}, nCount = 2},
			{szName="Lồng đèn ngôi sao", tbProp={6, 1, 1797}, nCount = 2},
			{szName="Lồng đèn ống", tbProp={6, 1, 1798}, nCount = 2},
			{szName="Lồng đèn tròn", tbProp={6, 1, 1799}, nCount = 2},
			{szName="Huyền tinh khoáng thạch (cấp 2)", tbProp={6, 1, 147, 2}, nCount = 1},
		},
		nMoney = 0,
		tbAward = {szName="Bánh trung thu Vọng Nguyệt", tbProp={6, 1, 1801, 1, 0, 0}},
	},
	[2] = 
	{
		tbMaterial = 
		{
			{szName="Lồng đèn bươm bướm", tbProp={6, 1, 1796}, nCount = 2},
			{szName="Lồng đèn ngôi sao", tbProp={6, 1, 1797}, nCount = 2},
			{szName="Lồng đèn ống", tbProp={6, 1, 1798}, nCount = 2},
			{szName="Lồng đèn tròn", tbProp={6, 1, 1799}, nCount = 2},
			{szName="Phúc Duyên Lộ (Tiểu) ", tbProp={6, 1, 122},nCount = 1}
		},
		nMoney = 30000,
		tbAward = {szName="Bánh trung thu Kiến Nguyệt", tbProp={6, 1, 1802, 1, 0, 0}},
	},
	[3] = 
	{
		tbMaterial = 
		{
			{szName="Lồng đèn bươm bướm", tbProp={6, 1, 1796}, nCount = 2},
			{szName="Lồng đèn ngôi sao", tbProp={6, 1, 1797}, nCount = 2},
			{szName="Lồng đèn ống", tbProp={6, 1, 1798}, nCount = 2},
			{szName="Lồng đèn tròn", tbProp={6, 1, 1799}, nCount = 2},
			{szName="Nến thưởng nguyệt", tbProp={6, 1, 1800}, nCount = 1},

		},
		nMoney = 0,
		tbAward = {szName="Bánh trung thu Thưởng Nguyệt", tbProp={6, 1, 1803, 1, 0, 0}},
	}
}

function zhongqiu0808_hecheng_dialog()
	
	local tbSay = 
	{
		"<dec><npc>Hoạt động Bánh trung thu Thưởng Nguyệt được diễn ra từ 05-09-2008 đến 24:00 ngày 05-10-2008. Trong thời gian hoạt động, người chơi đánh quái sẽ thu thập được các “Hộp Lồng Đèn”. Mở hộp lòng đèn sẽ được các loại lồng đèn, người chơi có thể đổi từ lồng đèn sang các loại bánh trung thu. Sử dụng Bánh Trung Thu sẽ nhận được phần thưởng điểm kinh nghiệm và các vật phẩm có giá trị.",
		"Đổi bánh trung thu Vọng Nguyệt/#zhongqiu0808_hecheng_select(1)",
		"Đổi bánh trung thu Kiến Nguyệt/#zhongqiu0808_hecheng_select(2)",
		"Đổi bánh trung thu Thưởng Nguyệt/#zhongqiu0808_hecheng_select(3)",
		"Kết thúc đối thoại/OnCancel",
	}
	CreateTaskSay(tbSay)
end


function zhongqiu0808_hecheng_select(nSelectId)
	local tbRecipe = %tbFormula[nSelectId]
	if zhongqiu0808_PlayerLimit() ~= 1 then
		return Say("Yêu cầu đăng cấp phải trên 50 và đã qua nạp thẻ.", 0)
		
	end
	local szMsg = format("<dec><npc>Đổi <color=yellow>%s<color> cần:<enter>%s",tbRecipe.tbAward.szName, zhongqiu0808_ComposeClass:GetMaterialList(tbRecipe.tbMaterial, tbRecipe.nMoney))
	
	CreateTaskSay(
			{
				szMsg,
				format("Xác nhận đổi/#zhongqiu0808_hecheng_comfirm(%d)", nSelectId),
				"Kết thúc đối thoại/OnCancel",
				
			}
		)
end

function zhongqiu0808_hecheng_comfirm(nSelectId)
	
	local tbRecipe = %tbFormula[nSelectId]
	zhongqiu0808_ComposeClass:Compose(tbRecipe.tbMaterial, tbRecipe.nMoney, tbRecipe.tbAward, "Hoạt động Làm bánh trung thu")
	
end

function OnCancel()
	
end