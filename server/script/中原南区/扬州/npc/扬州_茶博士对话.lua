--中原南区 扬州府 茶博士对话
Include("\\script\\misc\\eventsys\\eventsys.lua")
Include("\\script\\dailogsys\\dailog.lua")

function main()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	EventSys:GetType("AddNpcOption"):OnEvent(szNpcName,tbDailog , nNpcIndex)
	if getn(tbDailog.tbOptionList) > 0 then
		tbDailog:AddOptEntry("Ta đến tìm ông có việc khác", old_main)
		tbDailog:Show()
	else
		old_main()
	end
end
function old_main()
	i = random(0,3)

	if (i == 0) then
		Say("Trà là một sản phẩm tao nhã trong thiên hạ. Uống trà là một chuyện tao nhã bậc nhất trong thiên hạ. Người người đều biết uống trà là một nghệ thuật, cách pha trà cũng là loại học vấn uyên thâm!",0)
		return
	end

	if (i == 1) then
		Say("Pha trà chia thành hạ đầu, trung đầu, thượng đầu, không đơn giản như mọi người tưởng",0)
		return
	end

	if (i == 2) then
		Say("Trà là một sản phẩm tao nhã trong thiên hạ. Uống trà là một chuyện tao nhã bậc nhất trong thiên hạ. Người người đều biết uống trà là một nghệ thuật, cách pha trà cũng là loại học vấn uyên thâm!",0)
		return
	end

	if (i == 3) then
		Say("Uống trà chỉ thưởng thức cùng bánh ngọt trái cây, còn uống rượu phải có chút đồ nhấm!.....",0)
	end

end

