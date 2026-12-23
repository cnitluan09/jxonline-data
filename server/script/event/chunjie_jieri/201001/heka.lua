Include("\\script\\activitysys\\playerfunlib.lua");
Include("\\script\\misc\\taskmanager.lua");
IncludeLib("LEAGUE")

tbColor = 
{
	"green", 
	"cyan", 
	"pink", 
	"violet", 
	"orange", 
	"gold", 
	"white",
}

tbBless = 
{
	"An Khang Thịnh Vượng", 
	"Niềm Vui Bất Tận", 
	"Tài Lộc gặt hoài không hết", 
	"Thọ dữ thiên tề ", 
	"Vạn sự như ý", 
	"Bách sự Đại Cát", 
	"Nạp Phúc Nghênh Đường",
	"Không còn kẻ say, chỉ còn người ngay, lúc nào cũng may",
	"Quà cáp bao la, cả nhà no đủ",
	"Vàng bạc đầy tủ, gia chủ phát tài",
	"Già trẻ gái trai, vui vầy sum họp",
	"Tiền nhiều như kẹo, tình chặt như keo",
	"Tự tin, kiên nhẫn, can đảm hòa quyện vào bạn",
	"Quyết đoán, lạc quan, hài hước luôn luôn kề bên",
	"Xui xẻo, đắng cay tránh xa hằng cây số",
	"Có được vũ trụ tình thương, đại dương tình cảm",
	"Điệp khúc tình yêu, người yêu lý tưởng",
	"Vàng xây tổ ấm và lắm con ngoan",
}

TSK_HECA_COUNT = TaskManager:GetTaskId(1, 8);

function main()

	local ndate = tonumber(GetLocalDate("%Y%m%d"));
	if (ndate >= 20100322) then
		Msg2Player("Vật phẩm này đã quá hạn.");
		return 0;
	end
	
	local nTeamSize = GetTeamSize();
	if (nTeamSize ~= 2) then
		lib:ShowMessage("Không thỏa mãn điều kiện của tổ đội!");
		return 1;
	end
	
	for i=1,nTeamSize do
		local nLv = doFunByPlayer(GetTeamMember(i), GetLevel);
		local nExPoint = doFunByPlayer(GetTeamMember(i), GetExtPoint, 0);
		
		if (nLv < 50 or nExPoint < 1) then
			lib:ShowMessage(format("%s%s","Thành viên tổ đội tất cả phải là", format("Cấp <color=green>%d<color> trở lên và đã nộp thẻ mới có thể %s",50,"Sử dụng ")));
			return 1;
		end
	end
	
	for i=1,nTeamSize do
		local nIdx = GetTeamMember(i);
		
		if (doFunByPlayer(nIdx, PlayerFunLib.CheckTask, PlayerFunLib,TSK_HECA_COUNT,"6000",format("Thông qua sử dụng [%s] nhiều nhất chỉ được %s kinh nghiệm","Thiệp chúc xuân","<color=green>600000000<color=green>"),"<") == 1) then
			doFunByPlayer(nIdx, PlayerFunLib.AddExp, PlayerFunLib, 5000000, 0, format("%s phần thưởng","Thiệp chúc xuân"));
			doFunByPlayer(nIdx, PlayerFunLib.AddTask, PlayerFunLib, TSK_HECA_COUNT, 50);
		end
		
		if (nIdx ~= PlayerIndex) then
			local szMsg = format("<color=yellow>%s <color> chúc <color=yellow>%s<color> <color=%s>%s<color>",GetName(), doFunByPlayer(nIdx, GetName), tbColor[random(1,getn(tbColor))], tbBless[random(1,getn(tbBless))]);
			LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", szMsg , "", "");
		end
	end

	return 0;
end