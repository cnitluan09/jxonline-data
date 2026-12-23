
Include("\\script\\task\\system\\task_string.lua");
if not pingzi0805_ComposeClass then
	
pingzi0805_ComposeClass = {}

function pingzi0805_ComposeClass:CheckMaterial(tbMaterial)
	local i
	for i=1,getn(tbMaterial) do
		local tbItem = tbMaterial[i]
		local nCount = tbItem.nCount or 1
		if nCount > 0 then
			local tbProp = tbItem.tbProp
			tbProp[4] = tbProp[4] or -1
			--print(tbProp[1], tbProp[2], tbProp[3], tbProp[4])
			if CalcEquiproomItemCount(tbProp[1], tbProp[2], tbProp[3], tbProp[4]) < nCount then
				return 0;
			end	
		end
	end
	return 1;
end

function pingzi0805_ComposeClass:ConsumeMaterial(tbMaterial)
	local i
	for i=1,getn(tbMaterial) do
		local tbItem = tbMaterial[i]
		local nCount = tbItem.nCount or 1
		if nCount > 0 then
			local tbProp = tbItem.tbProp
			tbProp[4] = tbProp[4] or -1
			--print(tbProp[1], tbProp[2], tbProp[3], tbProp[4])
			if ConsumeEquiproomItem(nCount, tbProp[1], tbProp[2], tbProp[3], tbProp[4]) ~= 1 then
				return 0;
			end	
		end
	end
	return 1;
end
function pingzi0805_ComposeClass:GetMaterialList(tbMaterial)
	local szList = format("%-20s  %s","vật phẩm ","Số lượng")
	local i;
	for i=1,getn(tbMaterial) do
		szList = format("%s<enter>%-20s  %d",szList,tbMaterial[i].szName, tbMaterial[i].nCount or 1)
	end
	return szList
end
function pingzi0805_ComposeClass:Compose(szMsg, tbMaterial, nMoney, Awardfun,...)
	
	if self:CheckMaterial(tbMaterial) ~=1 then
		local szMsg = format("<dec><npc>%s, cần: <enter>%s", szMsg, pingzi0805_ComposeClass:GetMaterialList(tbMaterial) )
		if nMoney ~= 0 then
			szMsg = format("%s<enter> và %d lượng để hợp thành",szMsg,  nMoney)
		end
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
	if Awardfun then
		call(Awardfun, arg)
	end
	return 1;
end

end