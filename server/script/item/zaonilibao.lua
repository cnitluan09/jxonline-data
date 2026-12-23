--剑网三周年活动
--枣泥寿桃
--使用后获得8小时打怪经验双倍，不可与仙草露叠加
--限 80级及以上 并 冲值玩家使用

Include("\\script\\event\\jxanniversary3\\head.lua");

function main(nItemIndex)
	str=
	{	"<#>Sử dụng Đào vạn thọ, nhận được <color=red>8<color> giờ nhân đôi kinh nghiệm, nhưng không thể cùng sử dụng với Tiên Thảo Lộ.",
		"<#>Sử dụng Đào vạn thọ/#_UseZaoNiShoutao("..nItemIndex..")",
		"<#> Để ta suy nghĩ lại!/OnCancel",
	};
	Say(str[1], 2, str[2], str[3]);
	return 1;
end

function _UseZaoNiShoutao(nItemIndex)
	if (JxAn_cloud_join() ~= 1) then
		return 
	end;
	
	if RemoveItemByIndex(nItemIndex) == 1 then
		AddSkillState(440, 1, 1, 64800 * 8);
		Msg2Player("Sử dụng Đào vạn thọ, có thể nhân đôi kinh nghiệm trong 8 giờ.")
	end;
end;

function OnCancel()
end;