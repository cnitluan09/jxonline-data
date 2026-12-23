--剑网三周年活动
--豆沙寿桃
--使用后获得300w经验
--最多可获得1亿
--限 80级及以上 并 冲值玩家使用

Include("\\script\\event\\jxanniversary3\\head.lua");

function main(nItemIndex)
	str=
	{	"<#>Ăn một trái đào vạn thọ, có thể nhận được <color=red>"..tostring(JXANNIVERSARY3_ONCEEXP).."<color> điểm kinh nghiệm, điểm kinh nghiệm tối đa đạt được là <color=red>"..tostring(JXANNIVERSARY3_MAXOWNEXP).."<color>.",
		"<#>Sử dụng Đào vạn thọ/#_UseDoushaShoutao("..nItemIndex..")",
		"<#> Để ta suy nghĩ lại!/OnCancel",
	};
	Say(str[1], 2, str[2], str[3]);
	return 1;
end

function _UseDoushaShoutao(nItemIndex)
	if (JxAn_cloud_join() ~= 1) then
		return 
	end;
	
	if (GetTask(TASKID_DOUSHASHOUTAO_EXP) >= JXANNIVERSARY3_MAXOWNEXP) then 
		Msg2Player("Bạn đã ăn quá nhiều Đào vạn thọ, không thể tiếp tục ăn để tăng kinh nghiệm.");
		return
	end 
	
	if (RemoveItemByIndex(nItemIndex) == 1 ) then
		local nAddExp = 0;
		if ( (GetTask(TASKID_DOUSHASHOUTAO_EXP) + JXANNIVERSARY3_ONCEEXP) > JXANNIVERSARY3_MAXOWNEXP) then
			nAddExp = JXANNIVERSARY3_MAXOWNEXP - GetTask(TASKID_DOUSHASHOUTAO_EXP);
		else
			nAddExp = JXANNIVERSARY3_ONCEEXP;
		end
		
		--增加经验
		SetTask(TASKID_DOUSHASHOUTAO_EXP, GetTask(TASKID_DOUSHASHOUTAO_EXP) + nAddExp);
		AddOwnExp(nAddExp);
		Msg2Player("Ăn một trái đào vạn thọ, nhận được "..JXANNIVERSARY3_ONCEEXP.."kinh nghiệm ");
	else
		Msg2Player("Không có Đào vạn thọ nào!");
	end
end

function OnCancel()
	return 0;
end

