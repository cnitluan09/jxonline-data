
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\lib\\awardtemplet.lua")
if not zhongqiu0808_ComposeClass then
	
zhongqiu0808_ComposeClass = {}

function zhongqiu0808_ComposeClass:CheckMaterial(tbMaterial)
	local i
	local flag = 1
	local tbCount  = {}
	for i=1,getn(tbMaterial) do
		local tbItem = tbMaterial[i]
		tbItem.nCount = tbItem.nCount or 1
		if tbItem.nCount > 0 then
			local tbProp = tbItem.tbProp
			tbProp[4] = tbProp[4] or -1
			--print(tbProp[1], tbProp[2], tbProp[3], tbProp[4])
			local nCurCount = CalcEquiproomItemCount(tbProp[1], tbProp[2], tbProp[3], tbProp[4])
			tbCount[i] = nCurCount
			if nCurCount < tbItem.nCount then
				flag =  0;
			end	
		end
	end
	return flag, tbCount;
end

function zhongqiu0808_ComposeClass:ConsumeMaterial(tbMaterial)
	local i
	for i=1,getn(tbMaterial) do
		local tbItem = tbMaterial[i]
		tbItem.nCount = tbItem.nCount or 1
		if tbItem.nCount > 0 then
			local tbProp = tbItem.tbProp
			tbProp[4] = tbProp[4] or -1
			--print(tbProp[1], tbProp[2], tbProp[3], tbProp[4])
			if ConsumeEquiproomItem(tbItem.nCount, tbProp[1], tbProp[2], tbProp[3], tbProp[4]) ~= 1 then
				return 0;
			end	
		end
	end
	return 1;
end
function zhongqiu0808_ComposeClass:GetMaterialList(tbMaterial, nMoney)
	local szList = format("%-20s  %s","vật phẩm ","Số lượng")
	local flag, tbCount = self:CheckMaterial(tbMaterial)
	local i;
	for i=1,getn(tbMaterial) do
		local szColor = "<color=green>"
		if tbCount[i] < tbMaterial[i].nCount then
			szColor = "<color=red>"
		end
		szList = format("%s<enter><color=yellow>%-20s<color>  %s(%d/%d)<color>",szList,tbMaterial[i].szName, szColor, tbCount[i], tbMaterial[i].nCount)
	end
	if nMoney ~= 0 then
			szList = format("%s<enter> và %d lượng để hợp thành",szList,  nMoney)
		end
	return szList
end
function zhongqiu0808_ComposeClass:Compose(tbMaterial, nMoney, Awardfun,...)
	
	if self:CheckMaterial(tbMaterial) ~=1 then
		local szMsg = "<dec><npc><color=red>Nguyên liệu mang theo không đủ<color>."
		CreateTaskSay(
			{
				szMsg,
				"Thật ngại quá, ta sẽ quay lại sau./OnCancel",
				
			}
		)
		return 0;
	end
	if nMoney > 0 and Pay(nMoney) == 0 then
		Say(format("Không được rồi, không mang theo đủ tiền, cần có <color=yellow>%d<color> lượng",nMoney),0)
		return 0;
	elseif nMoney ~= 0 then
		Msg2Player(format("Cần <color=yellow>%d<color> lượng",nMoney))
	end

	if self:ConsumeMaterial(tbMaterial) ~= 1 then
		--Say("制作失败，部分物品丢失。",0)
		Msg2Player("Chế tạo thất bại, mất đi một số nguyên liệu.")
		return 0;
	end
	if type(Awardfun) == "function" then
		call(Awardfun, arg)
	elseif type(Awardfun) == "table" then
		tbAwardTemplet:GiveAwardByList(Awardfun, arg[1] )
	end
	return 1;
end

end