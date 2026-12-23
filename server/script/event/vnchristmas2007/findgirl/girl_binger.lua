Include("\\script\\event\\vnchristmas2007\\head.lua")
Include("\\script\\task\\system\\task_string.lua")
Include("\\script\\event\\mid_autumn\\autumn_portal.lua")
function main()
	local arytalk = 
	{
		[1]="<dec><npc>Giáng sinh vui vẻ! ta là thiếu nữ giáng sinh Băng Nhi, cách đây vài hôm trong lúc phát quà giáng sinh, ba tỷ muội đi cùng với ta là Đông Nhi, Bạch Nhi, Tuyết Nhi đã bị thất lạc. Nếu như đại hiệp có thể tìm thấy họ, ta nhất định sẽ có lễ vật đáp tạ.",
		[2]="Ta muốn tìm thiếu nữ giáng sinh/xmas2007_binger_join",
		[3]="Tìm hiểu hoạt động thiếu nữ Giáng sinh/xmas2007_binger_about",
		[4]="Đi Minh Nguyệt trấn/autumn_enter",
		[5]="Thoát ra/NoChoice",
	}
	CreateTaskSay(arytalk)
	
	
end
function xmas2007_binger_about()
local arytalk = 
	{
		[1]="<dec><npc>Từ <color=red>08-12-2007 đến 13-01-2020<color>, mỗi ngày trong thời gian <color=red>8:00-9:00, 15:00-16:00, 22:00-23:00<color>, thiếu nữ giáng sinh sẽ ngẫu nhiên xuất hiện tại <color=yellow>Thất đại thành thị hoặc Trường Bạch Sơn Nam, Trường Bạch Sơn Bắc<color>. Sau khi hệ thống công bố, võ lâm nhân sỹ có thể đến gặp <color=yellow>Băng Nhi<color> để báo danh tham gia, và lần lượt tìm các thiếu nữ giáng sinh <color=yellow>Đông Nhi, Bạch Nhi, Tuyết Nhi<color>. Ba vị đại hiệp đầu tiên tìm được họ có thể đến <color=yellow>Tuyết Nhi<color> để nhận thưởng.",
		[2]="Ha ha, ta hiểu rồi/main"
	}	
	CreateTaskSay(arytalk)
end
function xmas2007_binger_join()
	if xmas2007_findgirl_checktime() == 0 or GetGlbValue(xmas2007_findgirl_gblvalue_taskID)~=1 then
		CreateTaskSay({"<dec><npc>Hoạt động vẫn chưa bắt đầu, lúc khác hãy đến vậy!","Thoát ra/NoChoice"})
		return
	end
	
	local ntaskdate = GetTask(xmas2007_findgirl_limit_taskID)
	local ndate = xmas2007_findgirl_returndate()
	if ntaskdate ~= ndate then
		SetTask(xmas2007_findgirl_limit_taskID,ndate)
		SetTask(xmas2007_findgirl_taskID,0)
	end
	if GetTask(xmas2007_findgirl_taskID) == 4 then
		CreateTaskSay({"<dec><npc>Xin đa tạ, các tỷ muội đã đông đủ ở đây rồi, hẹn gặp lần sau nhé!","Thoát ra/NoChoice"})
		return		
	end
	if GetTask(xmas2007_findgirl_taskID) ~= 0 then
		CreateTaskSay({"<dec><npc>Hãy mau đi tìm thiếu nữ thần bí.","Thoát ra/NoChoice"})
		return
	end
		SetTask(xmas2007_findgirl_taskID,1)
		CreateTaskSay({"<dec><npc>Hãy giúp ta tìm Đông Nhi về đây!","Thoát ra/NoChoice"})
end

function xmas2007_findgirl_checktime()
	local ndate = tonumber(GetLocalDate("%y%m%d%H"))
	--if ndate < 07120800 or ndate > 08011324 then
		--return 0
	--end	
	
	local nhm = tonumber(GetLocalDate("%H%M"))
	if nhm >= 800 and nhm < 920 then
		return 1
	elseif nhm >= 1000 and nhm <= 1120 then
		return 1
	elseif nhm >= 1200 and nhm <= 1320 then
		return 1
	elseif nhm >= 1400 and nhm <= 1520 then
		return 1
	elseif nhm >= 1600 and nhm <= 1720 then
		return 1
	elseif nhm >= 1800 and nhm <= 1920 then
		return 1
	elseif nhm >= 2100 and nhm <= 2220 then
		return 1
	elseif nhm >= 2200 and nhm <= 2320 then
		return 1
	elseif nhm >= 1500 and nhm <= 1620 then
		return 1
	else
		return 0
	end
end