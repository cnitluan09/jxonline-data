Include([[\script\missions\chrismas\ch_head.lua]]);

function main()
	Say("Ngươi muốn vật phẩm nào?", 8, "Gia Tốc hoàn/jiasuwan", "Huyễn Huân Hãm Tĩnh/xuanyunxianjing", "Huyền Thiên Hãm Tĩnh/xuantianxianjing", "Bẫy làm chậm/chihuanxianjing", "Băng Phong Hãm Tĩnh/bingfengxianjing", "Bạo Lôi Hiệu giác/baoleihaojiao", "Băng Sương Hiệu giác /bingshuanghaojiao", "Để ta suy nghĩ kỹ lại xem/oncancel");
end;

function jiasuwan()	
	AddSkillState(512,4,0,10*18);
end;

function xuanyunxianjing()
	CastSkill(668,1)
end;

function xuantianxianjing()
	CastSkill(668,10)
end;

function chihuanxianjing()
	CastSkill(669,1)
end;

function bingfengxianjing()
	CastSkill(669,10)
end;

function baoleihaojiao()
	CastSkill(505,1)
end;

function bingshuanghaojiao()
	CastSkill(506,1)
end;

function oncancel()
	
end;