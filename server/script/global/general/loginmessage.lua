Include("\\script\\global\\login_head.lua")
Include("\\script\\task\\task_addplayerexp.lua");
Include("\\script\\lib\\awardtemplet.lua");

function LoginMessage()
	local nLevel = GetLevel();
	if (nLevel == 1) then
		Msg2Player("<color=green>Chào mừng <color=yellow>"..GetName().."<color> đã đến với thế giới Võ Lâm Truyền Kỳ")
	end
	
	if (nLevel > 1) then		
		Msg2Player("<color=green>Server cày cuốc giành cho các bạn nào đam mê game Võ Lâm Truyền Kỳ phiên bản HKMP. Chúc các bạn có nhiều sức khỏe và có những giây phút thư giãn vui vẽ trong game.")
	end
	if GetTask(5751) == 0 then 
	tbAwardTemplet:GiveAwardByList({tbProp = {6,1,1266,0,0,0}, nBindState=-2,nExpiredTime=43200}, "test", 1);
	tbAwardTemplet:GiveAwardByList({tbProp = {6,1,438,0,0,0}, nBindState=-2,nExpiredTime=43200}, "test", 1);
	tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4851,0,0,0}, nBindState=-2}, "test", 1);
	SetTask(5751,1)
	end
end

if login_add then login_add(LoginMessage, 1) end