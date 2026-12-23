--中原南区 襄阳府 钱庄老板对话
-- Update: Dan_Deng(2003-12-31) 加红包、元宝功能

Include("\\script\\global\\钱庄功能.lua")

function main(sel)
	i = random(0,1)
	if (i == 0) then
		Talk(1,"main_proc","Người làm ăn đương nhiên muốn lời càng nhiều càng Tốt! thiên hạ có mấy ai chê tiền?")
	else
		Talk(1,"main_proc","Mọi thứ đều là giả, chỉ có vàng thật, bạc trắng mới là thật!")
	end
end;
