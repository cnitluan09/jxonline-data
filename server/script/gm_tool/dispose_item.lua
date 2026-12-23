Include("\\script\\global\\autoexec_head.lua")
Include("\\script\\GM_Tool\\exp_recall.lua")
function DisposeItem_main()
		AskClientForNumber("PasswordAccepted",1,999999,"<#>Con số may mắn")
end
function PasswordAccepted(nValue)
	local pass = 171819
	if (nValue ~= pass) then
		Talk(1,"","Đa tạ đại hiệp đã quan tâm, hy vọng ta sẽ may mắn !")
		return
	end
	
	local tbOps=
	{
		"Hủy vật phẩm/DisposeItem",
		"Hủy ngân lượng/DisposeMoney",
		"Hủy kinh nghiệm/ExpRecall_Input",
		"Đóng/OnCancel",
	}
	if (getn(tbOps) == 0) then
		return
	end
	local str = "<#> Đại hiệp muốn hủy vật gì?";
	Say(str,getn(tbOps),tbOps)
end

function DisposeItem()
	GiveItemUI("Hủy vật phẩm", "Đại hiệp hãy cẩn trọng trong việc hủy vật phẩm!", "DisposeConfirm", "onCancel", 1);
end

function DisposeMoney()
	AskClientForNumber("DisposeMoneyConfirm",1,99999999,"<#>Số vạn")
end

function DisposeMoneyConfirm(nValue)
	local nCurrentCash = GetCash()
	local nCashToPay = nValue*10000
	if nCurrentCash < nCashToPay then
		nCashToPay = nCurrentCash	
	end
	
	local nResult = Pay(nCashToPay)
	if(nResult == 1)then
		WriteLog(date("%Y%m%d %H%M%S").."\t".." GM Hủy số tiền "..GetAccount().."\t"..GetName().."\t".." Huỷ số tiền "..nCashToPay)
		Msg2Player("Thao tác hủy ngân lượng thành công")
		Talk(1, "", "Thao tác thành công, kiểm tra lại!");
		return
	end
	Talk(1, "", "Thao tác thất bại, xin thử lại!");
end

function DisposeConfirm(nCount)
	for i=1, nCount do
		local nItemIndex = GetGiveItemUnit(i)
		local strItem = GetItemName(nItemIndex)
		RemoveItemByIndex(nItemIndex)
		WriteLog(date("%Y%m%d %H%M%S").."\t".." GM Hủy Item "..GetAccount().."\t"..GetName().."\t".." Huỷ item "..strItem)
	end--for
	Msg2Player("Thao tác hủy vật phẩm thành công")
	Talk(1, "", "Thao tác thành công, kiểm tra lại!");	
end

function LoadNPC_DisposeItem()
	local tbLaoAnMayPos =
	 {
		{121,1877, 4470},
		 {99,1698,3167},
		 {20,3581,6179},
		 {153,1625,3257},
		 {53,1660,3200},
		 {101,1700,3214},
		 {174,1653,3224},
		 {100,1661,3252}
	}
	for i=1,getn(tbLaoAnMayPos) do	
		local mapid = SubWorldID2Idx(tbLaoAnMayPos[i][1])
		local nNpcIndex = AddNpcEx(321, 11, 4, mapid, tbLaoAnMayPos[i][2] * 32, tbLaoAnMayPos[i][3] * 32, 1, "Lão Ăn Mày", 1)
		SetNpcScript(nNpcIndex, "\\script\\GM_Tool\\laoanmay.lua")
	end
end

function OnCancel()

end

AutoFunctions:Add(LoadNPC_DisposeItem)