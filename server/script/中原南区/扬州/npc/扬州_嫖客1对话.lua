--中原南区 扬州府 嫖客1对话
Include("\\script\\task\\newtask\\branch\\xiepai\\branch_xiepaitasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
function main(sel)
	Uworld1058 = nt_getTask(1058)
	if ( Uworld1058 ~= 0 ) then
		branch_shenfeng()
	else
		Say("Đỗ Mục nhà Đường có câu thơ 'Thập Niên Nhất Giác Dương Châu Mộng, Doanh Đắc Thanh Lầu Bạc Hạnh Danh', hà tất phải chém giết lẫn nhau chứ?",0)
	end
end;


