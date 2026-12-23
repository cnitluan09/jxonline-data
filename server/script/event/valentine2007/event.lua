Include("\\script\\event\\valentine2007\\head.lua");

function isValentine2007()
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	if (nDate >= 20070213 and nDate <= 20070215) then
		return 1;
	else
		return 0;
	end;
end;

function Valentine2007_main()
	Say("Nguyệt Lão: Không biết từ bao giờ, Giang Tân Thôn lại bắt đầu một bầu không khí ngọt ngào đến thế. Để chúc cho ngày lễ đặc biệt này, lão phu sẽ tặng cho các vị đại hiệp một ít <color=yellow>Hạt hoa hồng<color>. Các vị có thể cùng 'người ấy' đến những nơi sơn thanh thủy tú, tự tay trồng <color=yellow>cây hoa hồng<color> cho riêng mình.", 3,
			"Vâng, ta muốn nhận hạt hoa hồng/want_take_roseseed",
			"Ta muốn tìm hiểu hoạt động Lễ Tình Nhân/about_valentine2007", 
			"Ta sẽ quay lại sau/no");
end;

function want_take_roseseed()
	if (checkValentine2007Limit() ~= 1) then
		Say("Nguyệt Lão: Thật ngại quá, lão phu chỉ tặng Hạt hoa hồng cho những người chơi <color=yellow>cấp trên 80 đã nạp thẻ<color>.", 0);
		return 0;
	end;
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	if (GetTask(TSK_VALENTINE_ROSE_DATE) ~= nDate) then
		Say("Nguyệt Lão: <color=yellow>Từ 13/02/2007 đến hết 15/02/20007<color>, các nhân sỹ võ lâm cấp trên 80 đã nạp thẻ mới có thể tìm lão phu để nhận <color=yellow>1<color> hạt hoa hồng, bạn muốn nhận không?", 2, 
		"Vâng, ta muốn nhận hạt hoa hồng/sure_task_roseseed",
		"Ta có việc phải đi/no");
	else
		Say("Nguyệt Lão: Mỗi ngày chỉ có thể nhận được <color=yellow>1<color> hạt hoa hồng. Hôm nay chẳng phải ngươi đã nhận rồi hay sao?", 0);
	end;
end;

function sure_task_roseseed()
	if (isValentine2007() == 1) then
		local nDate = tonumber(GetLocalDate("%Y%m%d"));
		if (GetTask(TSK_VALENTINE_ROSE_DATE) ~= nDate) then
			AddItem(6,1,1361,1,0,0);
			SetTask(TSK_VALENTINE_ROSE_DATE, nDate)
			WriteLog(format("[Lễ Tinh Nhân 2007]\t%sName:%s\tAccount:%s\t đã nhận 1 hạt hoa hồng.", GetLocalDate("%Y-%m-%d %H:%M:%S"), GetName(), GetAccount()));
			Say("Nguyệt Lão: Hạt hoa hồng đây, hãy mau tìm một nữa kia để trồng cây hoa hồng đi.", 0);
		end;
	end;
end;

function about_valentine2007()
	Say("Nguyệt Lão: Trong thời gian hoạt động, người chơi cấp trên 80 đã nạp thẻ mỗi ngày có thể nhận được 1 hạt hoa hồng. Cùng tổ đội với một người chơi khác phái để cùng nhau trồng hoa. Trong khi trồng, trên ngọn cây sẽ xuất hiện 'dấu chấm than', nhấp vào cây hoa hồng để nhận được một nhiệm vụ Tưới nước, Bón phân, Cắt cỏ dại, Diệt sâu bọ. Nếu đôi bạn hoàn thành nhiệm vụ trên trong thời gian quy định, thao tác càng chính xác, hoa hồng sẽ càng rực rỡ. Hãy mau chóng tham gia!", 0);
end;


