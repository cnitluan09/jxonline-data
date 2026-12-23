--中原南区 襄阳府 路人16郭员外对话
-- edit by 小浪多多

Include("\\script\\event\\zhongqiu2007\\picture_head.lua")
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main(sel)
	if allbrother_0801_CheckIsDialog(183) == 1 then
		allbrother_0801_FindNpcTaskDialog(183)
		return 0;
	end
	local ndate = tonumber(GetLocalDate("%y%m%d%H%M"))
	if ndate > 0709220000 and ndate < 0710312400 then
		SetTaskTemp(TSK_TEMP,2)
		Describe("Quách viên ngoại: Trung thu đã đến, chỉ cần thu thập đủ 6 <color=red>mảnh tranh Tiên Vũ<color> để hợp thành 1 bức tranh hoàn chỉnh mang đến cho ta, ta sẽ tặng lại đại hiệp 1 bánh <color=red>Phụng Nguyệt Quả Dung<color>.",2,"Đổi bánh Phụng Nguyệt Quả Dung/makeItemUI","Nhân tiện ghé qua thôi/NoChoice")
	else
		Describe("Ta đã đem toàn bộ gia sản quyên góp cho triều đình. Nước nhà gặp nạn, mọi người dân đề có trách nhiệm. Ta chỉ góp chức sức mọn này mà có xá gì! So với các chiến sĩ ngã xuống trên sa trường, chút đóng góp nhỏ nhặt này nào có đáng chi!",1,"Biết rồi/NoChoice")
	end
end;
