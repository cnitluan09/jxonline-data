Include( "\\script\\item\\checkmapid.lua" )
IncludeLib("BATTLE")

function EatMedicine()
	for j = 1, getn(tbCD_MAP) do
		if ( nMapId == tbCD_MAP[j] ) then
			Msg2Player("Vật phẩm này chỉ có thể sử dụng ở Chiến trường Tống Kim");
			return -1
		end
	end
	nowmissionid = BT_GetData(PL_RULEID);	--获取当前MISSIONID
	curcamp = GetCurCamp();
	X = floor( X / 8 );
	Y = floor( Y / 16 );
	string = "<#><color=yellow>"..GetName().."<#> <color><color=pink>: 'Tọa độ hiện tại của ta là <color=yellow> ("..X.."<#>, "..Y.."<#> )<color>. Hãy đến giúp ta một tay.'";
	Msg2MSGroup( nowmissionid, string, curcamp );
	Msg2Player("Bạn sử dụng bồ câu thông báo cho chiến hữu tọa độ hiện tại của bạn.");
end
