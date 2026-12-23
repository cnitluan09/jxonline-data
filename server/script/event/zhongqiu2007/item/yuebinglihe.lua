--中秋节2007 月饼礼盒
--by 小浪多多
--2007-09-07

Include("\\script\\event\\zhongqiu2007\\head.lua")

function mainzhongqiu2007_entry()
	Describe("Lễ Quan: Vân Du và Tiên Vũ là hai bức danh họa vốn được cất giữ tại hoàng cung, do chiến tranh liên miên nên bị vỡ thành nhiều mảnh và thất lạc khắp nơi. Nghe nói <color=yellow>Hoa viên ngoại tại Lâm An (169/194)<color> và <color=yellow>Quách viên ngoại thành Tương Dương (198/208) <color>đang cất công tìm kiếm 2 bức tranh này, ai có thể giúp họ tìm được hai bức tranh này sẽ nhận được phần thưởng xứng đáng. Trung Thu sắp đến rồi, trong hoàng cung cũng cần làm nhiều bánh Trung Thu. Từ <color=red>22-09-2007<color> đến <color=red>24h00 ngày 31-10-2007<color>, mỗi hộp bánh đều có xác suất nhận được <color=red>mảnh tranh Vân Du<color> hoặc <color=red>mảnh tranh Tiên Vũ<color>, đại hiệp muốn đổi gì?",2,"Đây là hộp bánh Trung Thu, xin hãy nhận lấy./zhongqiu2007_getlihe","Ta sẽ quay lại sau!/NoChoice")
end

function zhongqiu2007_getlihe()
	if check_level() == 0 then
		Say(tb_content["szlevel"],0)
		return 1
	end
	if check_pay() == 0 then
		Say(tb_content["szpay"],0)
		return 1
	end
	if CalcEquiproomItemCount(6,1,1514,-1) < 1 then
		Say("Lễ Quan: Đại hiệp không mang theo hộp bánh Trung Thu, có phải đã để quên trong rương rồi không?",0)
		return 1
	end
	if CalcFreeItemCellCount() < 4 then
		Say("Lễ Quan: Hành trang không đủ chỗ trống, hãy sắp xếp lại hành trang.",0)
		return 1
	end

	local ncurexp = GetTask(TSK_ZHONGQIU2007_LIHE)
	local nexp = 8000000
	if ncurexp >= NZHONGQIU2007_MAX then
		Msg2Player("Điểm kinh nghiệm nhận được đã vượt giới hạn.")
		return 1
	else
		if(ncurexp + nexp) >= NZHONGQIU2007_LIHE_MAX then
			nexp = NZHONGQIU2007_LIHE_MAX - ncurexp
		end
		SetTask(TSK_ZHONGQIU2007_LIHE,(ncurexp+nexp))
		AddOwnExp(nexp)
		Msg2Player(format("Nhận được <color=yellow>%s<color> điểm kinh nghiệm",nexp))
		WriteLog(format("[zhongqiu2007_lihe]\t Date:%s\t Account:%s\t Name:%s\t GetExp:%s",GetLocalDate("%y-%m-%d %H:%M:%S"),GetAccount(),GetName(),nexp));
	end
	ConsumeEquiproomItem(1,6,1,1514,-1)
	local nrate = random(1,tb_Mareial_LIHE[1]);
	local nsum = 0
	for nkey,nitem in tb_Mareial_LIHE[2] do
			nsum = nsum + (nitem["nrate"] * tb_Mareial_LIHE[1])
			if (nsum > nrate) then
				local g = nitem["G"];
				local d = nitem["D"];
				local p = nitem["P"];
				local nidx = AddItem(g,d,p,1,0,0)
				Msg2Player(format("Bạn nhận được 1 <color=yellow>%s<color>",GetItemName(nidx)))
				WriteLog(format("[zhongqiu2007]\t Date:%s\t Account:%s\t Name:%s\t GetItem:%s",GetLocalDate("%y-%m-%d %H:%M:%S"),GetAccount(),GetName(),GetItemName(nidx)));
				return 0
			end
	end
end
