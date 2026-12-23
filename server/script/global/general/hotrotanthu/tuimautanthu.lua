--
IncludeLib("SETTING");
Include("\\script\\lib\\awardtemplet.lua");
Include("\\script\\dailogsys\\dailogsay.lua");

function main(nItemIndex)
	dofile("script/global/general/hotrotanthu/tuimautanthu.lua")
	if (ST_GetTransLifeCount() > 5) then
		Talk(1, "", "Chỉ hỗ trợ người chơi chuyển sinh 5 lần trở xuống!");
	return 1 end;
	if (CalcFreeItemCellCount() < 20) then
		Talk(1, "", "Hành trang không đủ 20 ô trống để nhận máu hỗ trợ");
	return 1 end;
	tbAwardTemplet:GiveAwardByList({tbProp={1,8,0,4,0,0}, nCount=30, nBindState=-2}, "Túi máu tân thủ")
return 1 end;