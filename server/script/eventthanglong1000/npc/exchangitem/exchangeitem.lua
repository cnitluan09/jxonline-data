Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\EventThangLong1000\\head.lua")

tbFormulaList = 
{
	[1] =
	{
		tbMaterial = 
		{
			{szName="Long Đầu", tbProp={6, 1, 30045, 1}, nCount = 1},
			{szName="Long Thân", tbProp={6, 1, 30046, 1}, nCount = 1},
			{szName="Long Vĩ", tbProp={6, 1, 30047, 1}, nCount = 1},
			{szName="Thăng Thiên Lệnh(Tiểu)", tbProp={6, 1, 30049, 1}, nCount = 1},
			
		},
		tbProduct =
		{
			{szName="Tiểu Thiên Niên Thăng Long",  tbProp={6, 1, 30052, 1, 0, 0}, nExpiredTime = 20101025,nCount = 1 },
		},	
	},
	[2] =
	{
		tbMaterial = 
		{
			{szName="Long Đầu", tbProp={6, 1, 30045, 1}, nCount = 1},
			{szName="Long Thân", tbProp={6, 1, 30046, 1}, nCount = 1},
			{szName="Long Vĩ", tbProp={6, 1, 30047, 1}, nCount = 1},
			{szName="Thăng Thiên Lệnh(Trung)", tbProp={6, 1, 30050, 1}, nCount = 1},
		},
		tbProduct =
		{
			{szName="Trung Thiên Niên Thăng Long",  tbProp={6, 1, 30053, 1, 0, 0}, nExpiredTime = 20101025, nCount = 1},
		},	
	},
	[3] =
	{
		tbMaterial = 
		{
			{szName="Long Đầu", tbProp={6, 1, 30045, 1}, nCount = 1},
			{szName="Long Thân", tbProp={6, 1, 30046, 1}, nCount = 1},
			{szName="Long Vĩ", tbProp={6, 1, 30047, 1}, nCount = 1},
			{szName="Thăng Thiên Lệnh(Đại)", tbProp={6, 1, 30051, 1}, nCount = 1},
		},
		tbProduct =
		{
			{szName="Đại Thiên Niên Thăng Long",  tbProp={6, 1, 30054, 1, 0, 0}, nExpiredTime = 20101025, nCount = 1},
		},	
	},
}


function Event1000_ExChangeItem_main()
	
	local tbOpp = {}
	local str = "<#> Đại hiệp muốn đổi phần thưởng nào ?";
	tinsert(tbOpp,"Tiểu Thiên Niên Thăng Long/#SelectExChangeItem(1)");
	tinsert(tbOpp,"Trung Thiên Niên Thăng Long/#SelectExChangeItem(2)");
	tinsert(tbOpp,"Đại Thiên Niên Thăng Long/#SelectExChangeItem(3)");
	tinsert(tbOpp, "<#>Thoát/OnCancel")
	if ( getn( tbOpp ) == 0 ) then
		Say(str, 0);
		return
	end;
	Say( str, getn( tbOpp ), tbOpp )
end

 function SelectExChangeItem(nSelect)
 	SetTask(Task_nSelect_Exchange, nSelect)
 	AskClientForNumber("DoExChangeItem",1,50,"<#>Nhập số lượng cần đổi")
 	
 end


function DoExChangeItem(nCount)
	local nSelect = GetTask(Task_nSelect_Exchange)
	if (CheckMaterial(nSelect, nCount)~=1) then
		Talk(1, "", "Không đủ nguyên liệu đổi vật phẩm, xin đại hiệp kiểm tra lại");
		return
	end
	if CalcFreeItemCellCount() < 5 then
		Talk(1, "", "Hành trang không đủ 5 ô trống.");
		return
	end
	ConsumeMaterial(nSelect, nCount)--trừ nguyên liệu trong hành trang người chơi
	AddItemExchange(nSelect, nCount)
end

function ConsumeMaterial(nSelect, nCount)
	local tbMaterial = tbFormulaList[nSelect].tbMaterial
	for i=1,getn(tbMaterial) do
		local tbItem = tbMaterial[i]
		local tbProp = tbItem.tbProp
		local numItem = tbItem.nCount * nCount
		if ConsumeEquiproomItem(numItem, tbProp[1], tbProp[2], tbProp[3], tbProp[4]) ~= 1 then
			WriteLog(date("%Y%m%d %H%M%S").."\t".."Event 1000 Năm Thăng Long"..GetAccount().."\t"..GetName().."\t".."Đổi vật phẩm thất bại !")	
			return
		end
	end
end


function CheckMaterial(nSelect, nCount)
	local tbMaterial = tbFormulaList[nSelect].tbMaterial
	for i=1,getn(tbMaterial) do
		local tbItem = tbMaterial[i]
		local tbProp = tbItem.tbProp
		local numItem = tbItem.nCount * nCount
		local nCurCount = CalcEquiproomItemCount(tbProp[1], tbProp[2], tbProp[3], tbProp[4])
		if (nCurCount < numItem) then
			return 0
		end
	end
	return 1
end

function AddItemExchange(nSelect, nCount)
	local tbProduct = tbFormulaList[nSelect].tbProduct
	for i = 1, nCount do
		tbAwardTemplet:GiveAwardByList(tbProduct, "Event 1000 Năm Thăng Long,Ghép Vật Phẩm");
	end
end


function OnCancel()
end 