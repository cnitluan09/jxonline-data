IncludeLib("PARTNER");
function OnLevelUp(uplevel,nPartnerIdx)
	local partnerlevel = PARTNER_GetLevel(nPartnerIdx);
	local requirlevel = 30 + (uplevel - 1) * 1;
	if(partnerlevel < requirlevel) then
		Msg2Player("Hiện nay <color=yellow>'Hải Thiên Nhất Tuyến' của <color=blue>đồng hành<color> đã luyện đến 100%, nhưng cần đồng hành<color=blue>"..requirlevel.."<color> mới có thể thăng cấp.");
		return	
	end
	PARTNER_AddSkill(nPartnerIdx,1,555,uplevel);
	Msg2Player("Hiện nay <color=yellow>'Hải Thiên Nhất Tuyến' của <color=blue>đồng hành<color> đã luyện đến 100%, đã tăng lên cấp<color=blue>"..uplevel.."<color>");
end