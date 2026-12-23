--龙珠换月饼
--zhongchaolong
--by 200808


Include("\\script\\event\\zhongqiu_jieri\\200808\\lib\\compose.lua")

local tbFormula = 
{
	
	[1] = 
	{
		tbMaterial = 
		{
			{szName="Ngũ sắc long châu (Kim)", tbProp={6, 1, 1807}},
			{szName="Ngũ sắc long châu (Mộc)", tbProp={6, 1, 1808}},
			{szName="Ngũ sắc long châu (Thủy)", tbProp={6, 1, 1809}},
			{szName="Ngũ sắc long châu (Hỏa)", tbProp={6, 1, 1810}},
			{szName="Ngũ sắc long châu (Thổ)", tbProp={6, 1, 1811}},

		},
		nMoney = 0,
		tbAward = 	{szName="Phụng Nguyệt Quả Dung", tbProp={6, 1, 127, 1, 0, 0}},
	},
	[2] = 
	{
		tbMaterial = 
		{
			{szName="Ngũ sắc phụng vũ (Kim)", tbProp={6, 1, 1812}},
			{szName="Ngũ sắc phụng vũ (Mộc)", tbProp={6, 1, 1813}},
			{szName="Ngũ sắc phụng vũ (Thủy)", tbProp={6, 1, 1814}},
			{szName="Ngũ sắc phụng vũ (Hỏa)", tbProp={6, 1, 1815}},
			{szName="Ngũ sắc phụng vũ (Thổ)", tbProp={6, 1, 1816}},
		},
		nMoney = 0,
		tbAward = {szName="Cống Nguyệt Phù Dung", tbProp={6, 1, 128, 1, 0, 0}},
	},
}

function zhongqiu0808_longzhuhecheng_dialog()
	
	local tbSay = 
	{
		"<dec><npc>Có hai loại báu vật, đại hiệp muốn đổi gì?<enter>Cách 1: 1 bộ 'Ngũ sắc long châu'  đổi “Phụng nguyệt quả dung'<enter>Cách 2: 1 bộ 'Ngũ sắc phụng vũ' đổi 'Cống nguyệt phù dung'.",
		"Tại hạ muốn đổi 'Phụng nguyệt quả dung'./#zhongqiu0808_longzhuhecheng_select(1)",
		"Tại hạ muốn đổi 'Cống nguyệt phù dung'./#zhongqiu0808_longzhuhecheng_select(2)",
		"Kết thúc đối thoại/OnCancel",
	}
	CreateTaskSay(tbSay)
end


function zhongqiu0808_longzhuhecheng_select(nSelectId)
	local tbRecipe = %tbFormula[nSelectId]
	
	local szMsg = format("<dec><npc>Đổi <color=yellow>%s<color> cần:<enter>%s",tbRecipe.tbAward.szName, zhongqiu0808_ComposeClass:GetMaterialList(tbRecipe.tbMaterial, tbRecipe.nMoney))
	
	CreateTaskSay(
			{
				szMsg,
				format("Xác nhận đổi/#zhongqiu0808_longzhuhecheng_comfirm(%d)", nSelectId),
				"Kết thúc đối thoại/OnCancel",
				
			}
		)
end

function zhongqiu0808_longzhuhecheng_comfirm(nSelectId)
	
	local tbRecipe = %tbFormula[nSelectId]
	zhongqiu0808_ComposeClass:Compose(tbRecipe.tbMaterial, tbRecipe.nMoney, tbRecipe.tbAward, "Hoạt động Làm bánh trung thu")
	
end

function OnCancel()
	
end