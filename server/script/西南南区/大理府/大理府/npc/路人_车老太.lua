-- 大理　路人　车老太
-- byÊºDan_Deng(2003-09-16)
Include("\\script\\event\\funv_jieri\\200803\\shenmixianhua.lua")--08妇女节活动，08.4.1后可删除
function main()
	local ndate = tonumber(GetLocalDate("%y%m%d%H"))
	if ndate >= 8030800 and ndate <= 8033124 then
		funv_jieri_shenmi:xianhua()	---08妇女节活动，08.4.1后可删除
	else	
		Talk(1,"","Ta năm nay đã hơn 80 tuổi rồi, mắt mờ tai yếu, răng cỏ cũng rụng cả rồi, ăn uống không dễ dàng nữa.")
	end
end;
