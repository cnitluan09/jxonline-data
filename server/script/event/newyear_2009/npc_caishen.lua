Include("\\script\\event\\newyear_2009\\lucky_bag\\hongbaohecheng.lua");
Include("\\script\\event\\newyear_2009\\lucky_bag\\wuguohecheng.lua");
Include("\\script\\event\\newyear_2009\\xinnianyanhua\\xinnianyanhua.lua");
Include("\\script\\event\\qingren_jieri\\200902\\event.lua");

function main()
	local arytalk = {"<dec><npc>Hiện tại đang ở thời gian tết, đại hiệp còn chần chừ gì nữa?"};
	
	if (newyear0901_hongbao_IsActDate() == 1) then
		arytalk[getn(arytalk)+1]	= "Hoạt động bao lì xì may mắn/#newyear0901_hongbao_dialogmain()";
	end
	
	if (newyear0901_wuguo_IsActDate() == 1) then
		arytalk[getn(arytalk)+1]	= "Hoạt động mâm ngũ quả/#newyear0901_wuguo_dialogmain()";
	end
	
	if (newyear0901_yanhua_IsActDate() == 1) then
		arytalk[getn(arytalk)+1]	= "Hoạt động pháo hoa mừng xuân/#newyear0901_yanhua_dialogmain()";
	end
	
	if (valentine2009_isCarryon() == 1) then
		arytalk[getn(arytalk)+1]	= "Hoạt động lễ tình nhân/#valentine2009_main()";
	end
	
	arytalk[getn(arytalk)+1]	= "Bây giờ ta đang có việc bận, hãy đến vào dịp khác nhé./OnCancel";
	
	CreateTaskSay(arytalk);
end