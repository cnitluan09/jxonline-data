-- 风陵渡北岸船夫
Include("\\script\\event\\jiefang_jieri\\200904\\shuizei\\shuizei.lua");
Include("\\script\\lib\\common.lua");

local tbNorth_Boatman_Info	=
{
	[1]	= {szNpcname = "Thuyền phu Giáp", tbMap = {336, 1165, 3043}},
	[2]	= {szNpcname = "Thuyền phu ất", tbMap = {336, 1299, 2933}},
	[3]	= {szNpcname = "Thuyền phu Bính", tbMap = {336, 1555, 2829}},
};

function north_boatman_main(nId)
	local szNpcname = %tbNorth_Boatman_Info[nId].szNpcname;
	tbBoatmanDialog	= {format("Được thôi! Đi nào!/#tosouth(%d)", nId), "Tạm thời chưa đi!/no"};
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	if (nDate >= jf0904_act_dateS) then
		tinsert(tbBoatmanDialog, 2, "Ta đến giao nhiệm vụ tiêu diệt thủy tặc/fullfill_shuizei_act");
	end
	Say(format("%s: Ngươi muốn ngồi thuyền đến bờ nam Phong Lăng Độ? Đưa ta 200 lạng bạc là được.", szNpcname), getn(tbBoatmanDialog), unpack(tbBoatmanDialog));
end

function tosouth(nId)
	local tbMap 	= %tbNorth_Boatman_Info[nId].tbMap;
	local szNpcname	= %tbNorth_Boatman_Info[nId].szNpcname;
	
	if( GetCash() >= 200 ) then
		NewWorld(unpack(tbMap));
		Pay( 200 );
		DisabledUseTownP(0);
	else
		Talk(1,"",format("%s: Không có tiền sao ngồi thuyền được nhỉ?", szNpcname));
	end
end

function no()
end