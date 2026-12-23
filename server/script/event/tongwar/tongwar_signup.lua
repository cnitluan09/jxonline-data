
function tongwar_want2signup()
	local tongname, mytongid = GetTongName();
	if (FALSE(tongname)) then
		CreateTaskSay({"<dec><npc>Chưa gia nhập bang, không thể đi vào Khu vực chuẩn bị!", "Kết thúc đối thoại/OnCancel"});
		return
	end
	local n_lid = LG_GetLeagueObjByRole(TONGWAR_LGTYPE, tongname)
	if (FALSE(n_lid)) then
		CreateTaskSay({"<dec><npc>Bang <color=red>"..tongname.."<color> không có liên minh với các bang hội chiếm thành, không thể đi vào Đấu trường chuẩn bị.", "Kết thúc đối thoại/OnCancel"})
		return
	end
	--VLDNB 10- điều kiện tham gia: đã vào bang đủ 1 ngày - Modified By DinhHQ - 20111013	
	if (GetJoinTongTime() < 1440) then
		Say("Thời gian gia nhập bang chưa đủ <color=red>1 ngày<color>, không thể vào đấu trường.", 0)
		return
	end
	--VLDNB 10 kiểm tra các loại mặt nạ tăng điểm TK - Modified By DinhHQ - 20111013	
	local tbEquip = GetAllEquipment()
	for i=1, getn(tbEquip) do
		local nG, nD, nP = GetItemProp(tbEquip[i])
		if nP == 447 or nP == 450 or nP == 482 then
			CreateTaskSay({format("<dec><npc>Không được phép mang vật phẩm <color=red>[%s]<color> vào đấu trường!", GetItemName(tbEquip[i])), "Kết thúc đối thoại/OnCancel"});
			return
		end
	end
	
	local cityname = LG_GetLeagueInfo(n_lid)
	local matchmap = LG_GetLeagueTask(n_lid, TONGWAR_LGTASK_MAP)
	local matchcamp = LG_GetLeagueTask(n_lid, TONGWAR_LGTASK_CAMP)
	
	if (LG_GetLeagueTask(n_lid, TONGWAR_LGTASK_TONGID) == 0) then
		LG_ApplySetLeagueTask(TONGWAR_LGTYPE, cityname, TONGWAR_LGTASK_TONGID, mytongid);
	end;
	
	if (FALSE(matchmap) or GetGlbValue(850) ~= 1) then
		CreateTaskSay({"<dec><npc>"..cityname.."Chưa đến thời điểm vào đấu trường, hãy đợi trong giây lát.", "Kết thúc đối thoại/OnCancel"});
		return
	end
	if (FALSE(matchcamp)) then
		print("error the city"..cityname.." no camp!!!!!")
		return
	end
	local signmap, posx, posy = tongwar_getsignpos(matchmap, matchcamp)
	if (FALSE(signmap)) then
		print("error the city "..cityname.." matchmap"..matchcamp.." have no signmap")
		return
	end
	Msg2Player("Bạn đã vào"..cityname.." khu vực chuẩn bị")
	NewWorld(signmap, posx, posy)
end

tbTONGWAR_SIGNMAP_POS = {
					{ 1582,3174 },
					{ 1588,3160 },
					{ 1604,3147 },
				}
	
tbTONGWARMAP = {
									{605, 608, 609},
									{606, 610, 611},
									{607, 612, 613},
							}
							
function tongwar_getsignpos(matchmap, camp)
	for i = 1, getn(tbTONGWARMAP) do
		if (matchmap == tbTONGWARMAP[i][1]) then
			signmap = tbTONGWARMAP[i][camp + 1]
			break
		end
	end
	local ranm = random(getn(tbTONGWAR_SIGNMAP_POS))
	return signmap, tbTONGWAR_SIGNMAP_POS[ranm][1], tbTONGWAR_SIGNMAP_POS[ranm][2]
end