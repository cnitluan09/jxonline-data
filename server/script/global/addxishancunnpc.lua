-- 西山村npc加载脚本
-- 李欣 2005-01-26

xishancunnpc = {
	{306,1,4,175,1641,3191,0,"Bất Tỉnh Nhân Sĩ",0,"\\script\\ẵưÄẽầứ\\ẻữẫẵ´ồ\\npc\\npc_buxingrenshi.lua"},
	{242,1,4,175,1716,3124,0,"Tây Sơn Tiểu Nhị",0,"\\script\\ẵưÄẽầứ\\ẻữẫẵ´ồ\\npc\\npc_xishanxiaoer.lua"},
	{750,1,4,175,1624,3138,0,"Nguyệt Lượng Thỏ",0,"\\script\\ẵưÄẽầứ\\ẻữẫẵ´ồ\\npc\\npc_yueliangtu.lua"},
	{749,1,4,175,1623,3139,0,"Kỳ Kỳ",0,"\\script\\ẵưÄẽầứ\\ẻữẫẵ´ồ\\npc\\npc_tuziqiqi.lua"},
	{307,1,4,175,1620,3149,0,"Câu Tẫn Thiên hạ Độc Cô Khách",0,"\\script\\ẵưÄẽầứ\\ẻữẫẵ´ồ\\npc\\npc_diaosou.lua"},
	{77,1,4,175,1701,3190,0,"Biên Thành Lãng Tử",0,"\\script\\ẵưÄẽầứ\\ẻữẫẵ´ồ\\npc\\npc_bianchenglangzi.lua"},
	{662,1,4,175,1698,3205,0,"Giáo Luyện Trần Lộ Sinh",0,"\\script\\ẵưÄẽầứ\\ẻữẫẵ´ồ\\npc\\npc_jiaolian.lua"},
	{181,1,4,175,1697,3110,0,"Vĩ Chỉ Cầm Ma",0,"\\script\\ẵưÄẽầứ\\ẻữẫẵ´ồ\\npc\\npc_weizhiqinmo.lua"},
	{135,1,4,175,1657,3208,0,"Bất Thị Ngã Thị Phong",0,"\\script\\ẵưÄẽầứ\\ẻữẫẵ´ồ\\npc\\npc_bushiwoshifeng.lua"},
	{133,1,4,175,1665,3214,0,"Thủy Tinh Bình Quả",0,"\\script\\ẵưÄẽầứ\\ẻữẫẵ´ồ\\npc\\npc_pingguo.lua"},
}

function add_xishancunnpc(Tab2)
	for i = 1 , getn(Tab2) do
		Mid = SubWorldID2Idx(Tab2[i][4]);
		if (Mid >= 0 ) then
			TabValue5 = Tab2[i][5] * 32
			TabValue6 = Tab2[i][6] * 32
			newtasknpcindex = AddNpcEx(Tab2[i][1],Tab2[i][2],Tab2[i][3],Mid,TabValue5,TabValue6,Tab2[i][7],Tab2[i][8],Tab2[i][9]);
			SetNpcScript(newtasknpcindex, Tab2[i][10]);
		end;
	end;
end;
