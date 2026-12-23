--by 廖志山 [2006-09-12]
--2006中秋活动之做灯笼活动,打怪得到灯笼,灯笼换取经验和月饼.
--Illustration: 灯笼 -- lightcage au06- -- midautumn2006

Include([[\script\event\mid_autumn06\head.lua]]);
Include([[\script\lib\gb_taskfuncs.lua]]);

--中秋活动入口函数
function au06_entrance()
	if (au06_IsPayed_player() == 0) then
		Say("Chỉ có người chơi nạp thẻ mới có thể tham gia hoạt động Trung thu", 0);
		return
	end;
	
	local tab_Content = {
		"Ta muốn làm lồng đèn bươm bướm [cần 2 giấy kiếng vàng, 1 thanh tre, 1 dây cói, 1 nến  và 1000 lượng]/#determine_process( 1 )",
		"Ta muốn làm lồng đèn ngôi sao [cần 2 giấy kiếng lam, 1 thanh tre, 1 dây cói, 1 nến và 2000 lượng]/#determine_process( 2 )",
		"Ta muốn làm lồng đèn ống [cần 2 giấy kiếng lục, 1 thanh tre, 1 dây cói, 1 nến và 3000 lượng]/#determine_process( 3 )",
		"Ta muốn làm lồng đèn tròn [cần 2 giấy kiếng đỏ, 1 thanh tre, 1 dây cói, 1 nến và 4000 lượng]/#determine_process( 4 )",
		"Ta muốn làm lồng đèn cá chép [cần 1 giấy kiếng cam, 1 thanh tre, 1 dây cói, 1 nến và 5000 lượng]/#determine_process( 5 )",
		"Ta muốn làm lồng đèn kéo quân [cần 5 loại giấy kiếng, 1 thanh tre, 1 dây cói, 1 nến và 5000 lượng]/sure_colorfulcage",
		"Chỉ đến thăm ông chút thôi!/oncancel"
	};
	Say("Lồng đèn ta làm nổi danh khắp nơi, người người đều thích. Khách quan muốn làm lồng đèn gì?", getn(tab_Content), tab_Content);
end;

--确定制造(普通灯笼)
function determine_process(nIndex)
	if (nIndex < 1 or nIndex > 5) then
		return
	end;
	tab_Index = {1, 2, 3, 4, 5};
	local szCageName = tab_Lightcage[nIndex][3];
	Say("Làm "..szCageName.."cần <color=yellow>"..tab_Lightcage[nIndex][9].."Mở "..tab_Lightcage[nIndex][4]..", 1 thanh tre, 1 dây cói, 1 nến và <color=red>"..tab_Lightcage[nIndex][5].."<color> lượng tiền công, làm chứ?", 2, "Đúng! Xin lão bối trổ tài!/#process_lightcage("..tab_Index[nIndex]..")", "Ta sẽ quay lại sau!/oncancel");
	
end;

--制造灯笼(普通灯笼制造)
function process_lightcage(nIndex)
	if (nIndex < 1 or nIndex > 5) then
		return
	end;
	
	local szCageName = tab_Lightcage[nIndex][3];
	local bEnough = 1;
	--检查材料
	if (GetCash() < tab_Lightcage[nIndex][5]) then
		bEnough = 0;
	end;
	if (CalcEquiproomItemCount(6, 1, tab_Lightcage[nIndex][2], -1) < tab_Lightcage[nIndex][9]) then
		bEnough = 0;
	end

	for i = 1, getn(tab_BasicMaterial) do
		if (CalcEquiproomItemCount(6, 1, tab_BasicMaterial[i][1], -1) < 1) then
			bEnough = 0;
		end
	end;
	if (bEnough == 0) then
		Say("Khách quan không đủ vật liệu, <color=red>"..szCageName.."<color> cần <color=yellow>"..tab_Lightcage[nIndex][9].."Mở "..tab_Lightcage[nIndex][4]..", 1 thanh tre, 1 dây cói, 1 nến và <color=red>"..tab_Lightcage[nIndex][5].."<color> lượng tiền công.", 1, "Để ta đi chuẩn bị đã!/oncancel");
		return
	end;
	
	--删除材料
	if (Pay(tab_Lightcage[nIndex][5]) == 0) then
		return
	end;
	for i = 1, getn(tab_BasicMaterial) do
		if (ConsumeEquiproomItem(1, 6, 1, tab_BasicMaterial[i][1], -1) ~= 1) then
			return
		end
	end;
	if (ConsumeEquiproomItem(tab_Lightcage[nIndex][9], 6, 1, tab_Lightcage[nIndex][2], -1) ~= 1) then
		return
	end;
	
	local nSeed = random(1, 10);
	if (nSeed <= 8) then
	--给予物品
		AddItem(6, 1, tab_Lightcage[nIndex][1], 1, 0, 0, 0);
	--公告
		Say("<color=red>"..szCageName.."<color> đã làm xong, Khách quan vừa ý chứ?!", 0);
		Msg2Player("Bạn nhận được <color=yellow>"..szCageName.."(".."đặc biệt"..")<color>");
	else
	--给予物品
		local iIdx = AddItem(6, 1, tab_Lightcage[nIndex][6], 1, 0, 0, 0);
		if (iIdx > 0) then
			SetSpecItemParam(iIdx, 1, 1);
			SyncItem(iIdx);
		end;
	--公告
		Say("<color=red>"..szCageName.."<color> đã làm xong, nhưng không được như ý. Thật ngại quá!", 0);
		Msg2Player("Bạn nhận được <color=yellow>"..szCageName.."<color>");
	end;
end;

--确定制造(五彩灯笼)
function sure_colorfulcage()
	Say("<color=red>lồng đèn Ngũ sắc<color><color> cần có <color=yellow>5 loại giấy kiếng, 1 thanh tre, 1 dây cói, 1 nến<color> và <color=red>5000 lượng<color> tiền công, làm chứ?", 2, "Đúng! Xin lão bối trổ tài!/make_colorfulcage", "Ta sẽ quay lại sau!/oncancel");
end;

--制造五彩灯笼
function make_colorfulcage()
	local szCageName = "Lồng đèn kéo quân";
	--检查是否已经做了300个
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	local w = GetWorldPos();
	local szCityLGName = "midautumn2006_city_"..tostring(w);
	local n_wc_Count = gb_GetTask(szCityLGName, 2);
	if (gb_GetTask(szCityLGName, 1) ~= nDate) then
		gb_SetTask(szCityLGName, 1, nDate);
		n_wc_Count = 0;
	end;
	
	if (n_wc_Count >= AU06_COLORED_LIMITED) then
		Say("Hôm nay ta đã làm<color=yellow>3000 cái lồng đèn kéo quân<color> rồi, ta đã quá mệt, hôm khác quay lại nhé.", 0);
		return
	end;
	
	--检查材料
	local bEnough = 1;
	if (GetCash() < 5000) then
		bEnough = 0;
	end;
	for i = 1221, 1225 do
		if (CalcEquiproomItemCount(6, 1, i, -1) < 1) then
			bEnough = 0;
		end
	end;
	for i = 1, getn(tab_BasicMaterial) do
		if (CalcEquiproomItemCount(6, 1, tab_BasicMaterial[i][1], -1) < 1) then
			bEnough = 0;
		end
	end;
	if (bEnough == 0) then
		Say("Khách quan không đủ vật liệu, <color=red>"..szCageName.."<color> cần <color=yellow>5 loại giấy kiếng, 1 thanh tre, 1 dây cói, 1 nến<color> và <color=red>5000 lượng<color> tiền công.", 1, "Để ta đi chuẩn bị đã!/oncancel");
		return
	end;
	
	--删除材料
	if (Pay(5000) == 0) then
		return
	end;
	for i = 1221, 1225 do
		if (ConsumeEquiproomItem(1, 6, 1, i, -1) ~= 1) then
			return
		end
	end;
	for i = 1, getn(tab_BasicMaterial) do
		if (ConsumeEquiproomItem(1, 6, 1, tab_BasicMaterial[i][1], -1) ~= 1) then
			return
		end
	end;
	
	local nSeed = random(1, 10);
	if (nSeed <= 8) then
		gb_SetTask(szCityLGName, 2, n_wc_Count + 1);
	--给予物品
		AddItem(6, 1, 1234, 1, 0, 0, 0);
	--公告
		Say("<color=red>"..szCageName.."<color> đã làm xong, Khách quan vừa ý chứ?!", 0);
		Msg2Player("Bạn nhận được <color=yellow>"..szCageName.."(".."đặc biệt"..")<color>");
	else
	--给予物品
		local iIdx = AddItem(6, 1, 1246, 1, 0, 0, 0);
		if (iIdx > 0) then
			SetSpecItemParam(iIdx, 1, 1);
			SyncItem(iIdx);
		end;
	--公告
		Say("<color=red>"..szCageName.."<color> đã làm xong, nhưng không được như ý. Thật ngại quá!", 0);
		Msg2Player("Bạn nhận được <color=yellow>"..szCageName.."<color>");
	end;
end;