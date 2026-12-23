--中原南区 襄阳府 路人9范二春对话
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")

function main(sel)
	if allbrother_0801_CheckIsDialog(184) == 1 then
		allbrother_0801_FindNpcTaskDialog(184)
		return 0;
	end
i = random(0,1)

if (i == 0) then
Say("Nhà Đặng tẩu quá khó khăn! Đợi lát nữa ta sẽ cho bà một bao gạo, nhanh lên!",0)
return
end;

if (i == 1) then
Say("Mọi người đều là tình làng nghĩa xóm, giúp đỡ nhau là chuyện phải làm!",0)
end;

end;

