--西南北区 成都府 路人8邹长久对话
Include("\\script\\task\\newtask\\branch\\xiepai\\branch_xiepaitasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
function main(sel)
Uworld1058 = nt_getTask(1058)
	if ( Uworld1058 ~= 0 ) then
		branch_zouchangjiu()
	else
		Say("Từ lâu đã nghe danh Xuyên Muội Tử là cô nương vừa đẹp lại vừa có tài, hôm nay được diện kiến quả là lới đồn không sai. Nếu như mà ta chưa có nương tử thì...",0)
	end
end;

