--南方解放纪念日活动
--by小浪多多
--2007-04-13
XINGYUNLIBAO = 2556 --Byte:1.年 2.月 3.日 4.次数

function nanfangjiefangri_main()
	local aryTalk = {
		"<dec><npc>Những năm gần đây, chiến sự Tống Kim ngày càng kịch liệt. Võ lâm nhân sỹ các nơi đã hội tụ tham chiến. Họ đã hi sinh thân mình để đánh đuổi kẻ thù bảo vệ tổ quốc. Để ca ngợi tinh thần hiệp nghĩa này, Võ lâm minh chủ quyết định tặng thưởng cho những anh hùng lập được nhiều công trạng trên chiến trường Tống Kim.",
		"Ta muốn tìm hiểu hoạt động này./about",
		"Ta muốn nhận Công trạng lệnh./getGongLaoLin",
		"Ta muốn nhận phần thưởng anh hùng chiến trường./getXingYunLiBao",
		"Thật ngại quá, ta sẽ quay lại sau./no",
	}
	CreateTaskSay(aryTalk)
	
end
function getGongLaoLin()
	if (GetCash()<300000) then
		CreateTaskSay({"<dec><npc>Cần phải nộp vào 30 vạn lượng lệ phí đăng ký, đại hiệp không đủ tiền rồi!","Biết rồi/no"});
		return 0;
	end
	if (GetExtPoint(0) == 0) then
		CreateTaskSay({"<dec><npc>Chỉ có người chơi đã nạp thẻ mới có thể nhận.","Biết rồi/no"});
		return 0;
	end
	if ( GetLevel()< 50 ) then
		CreateTaskSay({"<dec><npc>Chỉ có người chơi cấp từ 50 trở lên mới có thể nhận.","Biết rồi/no"});
		return 0;
	end
	if ( CalcFreeItemCellCount() < 1 ) then
		CreateTaskSay({"<dec><npc>Hãy chuẩn bị 1 ô trống để đặt vào 1 <color=yellow>Công trạng lệnh<color>.","Biết rồi/no"});
		return 0;
	end
	Pay(300000);
	local nidx = AddItem(6,1,1411,1,0,0);
	WriteLog(format("[GetZhanGongXunZhang]\t date:%s \t Account:%s \t Name:%s \t GetItem:%s\t",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(),GetItemName(nidx)));
	CreateTaskSay({"<dec><npc>Bạn đã nhận thành công 1 <color=yellow>Công trạng lệnh<color>.","Biết rồi/no"});
end

function getXingYunLiBao()
	if (GetExtPoint(0) == 0) then
		CreateTaskSay({"<dec><npc>Chỉ có người chơi đã nạp thẻ mới có thể nhận.","Biết rồi/no"});
		return 0;
	end
	if ( GetLevel()< 50 ) then
		CreateTaskSay({"<dec><npc>Chỉ có người chơi cấp từ 50 trở lên mới có thể nhận.","Biết rồi/no"});
		return 0;
	end
	if ( CalcFreeItemCellCount() < 1 ) then
		CreateTaskSay({"<dec><npc>Hãy chuẩn bị 1 ô trống để đặt vào 1 <color=yellow>Công trạng lệnh<color>.","Biết rồi/no"});
		return 0;
	end
	local ndate = tonumber(tonumber(GetLocalDate("%y"))..tonumber(GetLocalDate("%m"))..tonumber(GetLocalDate("%d")));
	local nlibao = GetTask(XINGYUNLIBAO);
	local olddate = tonumber(GetByte(nlibao,1)..GetByte(nlibao,2)..GetByte(nlibao,3));
	local num = GetByte(nlibao,4);
	if num == nil then
		SetTask(XINGYUNLIBAO,SetByte(GetTask(XINGYUNLIBAO),2,0));
		num = 0;
	end
	if ndate == olddate then 
		CreateTaskSay({"<dec><npc> Mỗi ngày chỉ có thể nhận tối đa 50 cái, ngày mai hãy đến nhé.","Biết rồi/no"});
		return 0;
	end
	local ngonglao = CalcEquiproomItemCount(6,1,1411,-1)
	local nxunzhang = CalcEquiproomItemCount(6,1,1412,-1)
	if ngonglao < 1 then
		CreateTaskSay({"<dec><npc> Đại hiệp không mang theo <color=yellow>Công trạng lệnh<color>.","Biết rồi/no"});
		return 0;
	end
	if nxunzhang < 1 then
		CreateTaskSay({"<dec><npc> Đại hiệp không mang theo <color=yellow>Huy chương Tống Kim<color>. Hãy dùng điểm tích lũy để đổi lấy Huy chương Tống Kim ","Biết rồi/no"});
		return 0;
	end	
	num = num + 1;
	if num >= 50 then
		SetTask(XINGYUNLIBAO,SetByte(GetTask(XINGYUNLIBAO),1,tonumber(GetLocalDate("%y"))));
		SetTask(XINGYUNLIBAO,SetByte(GetTask(XINGYUNLIBAO),2,tonumber(GetLocalDate("%m"))));
		SetTask(XINGYUNLIBAO,SetByte(GetTask(XINGYUNLIBAO),3,tonumber(GetLocalDate("%d"))));
		SetTask(XINGYUNLIBAO,SetByte(GetTask(XINGYUNLIBAO),4,0));
	else
		SetTask(XINGYUNLIBAO,SetByte(GetTask(XINGYUNLIBAO),4,num));
	end
	ConsumeEquiproomItem(1, 6, 1, 1411, -1)
	ConsumeEquiproomItem(1, 6, 1, 1412, -1)
	local nidx = AddItem(6,1,1413,1,0,0);
	WriteLog(format("[XINGYUNLIBAO]\t Date:%s\t Account:%s\t Name:%s\t GetItem:%s",GetLocalDate("%y-%m-%d %H:%M:%S"),GetAccount(),GetName(),GetItemName(nidx)));
	CreateTaskSay({"<dec><npc>Đã nhận thành công 1 <color=yellow>Túi quà may mắn<color>.","Biết rồi/no"});
end

function about()
	CreateTaskSay({"<dec><npc>Từ ngày 28/4/2007 đến 13/5/2007, người chơi cấp 50 đã nạp thẻ có thể đến chỗ ta dùng 1 <color=yellow>Công trạng lệnh<color> (đóng 30 vạn phí đăng ký cho ta để nhận) và 1 <color=yellow>Huy chương Tống Kim<color> (dùng 500 điểm tích lũy để đổi tại Quân Nhu Quan) để đổi lấy ","Biết rồi/no"})
end