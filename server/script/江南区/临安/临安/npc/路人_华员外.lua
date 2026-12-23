-- 临安　路人　华员外
-- byÊºDan_Deng(2003-09-16)
-- edit by 小浪多多
Include("\\script\\event\\zhongqiu2007\\picture_head.lua")
function main()
	local ndate = tonumber(GetLocalDate("%y%m%d%H%M"))
	if ndate > 0709220000 and ndate < 0710312400 then
		SetTaskTemp(TSK_TEMP,1)
		Describe("Hoa viên ngoại: Trung thu đã đến, chỉ cần thu thập đủ 6 <color=red>mảnh tranh Vân Du<color> để hợp thành 1 bức tranh hoàn chỉnh mang đến cho ta, ta sẽ tặng lại đại hiệp 1 bánh <color=red>Cống Nguyệt Phù Dung<color>.",2,"Đổi bánh Cống Nguyệt Phù Dung/makeItemUI","Nhân tiện ghé qua thôi/NoChoice")
	else
		if (random(0,1) == 0) then
			Talk(1,"","Ta vốn không phải là người trong chốn quan trường nhưng lại quen thuộc với nhiều người nổi danh trong Giang hồ. Chỉ cần có tiền bạc, việc gì mà chẳng xong!")
		else
			Talk(1,"","Ai ai cũng đều muốn làm quan vì chưa hiểu được hiểm nguy luôn rình rập. Chẳng bằng được ta, tiêu diêu tự tại")
		end
	end
end;
