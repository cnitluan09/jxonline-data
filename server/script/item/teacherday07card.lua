Include("\\script\\event\\teacher_day_200711\\head.lua");
Include("\\script\\event\\teacher_day_200711\\card.lua");
TeacherDay200711_IntervalTime = 60*10;--十分钟

function main(nItemIndex)
	if (GetTask(TSK_TeacherDay200711_CardUseTime) + TeacherDay200711_IntervalTime > GetCurServerTime()) then
		Say("Mỗi lần sử dụng thiệp chúc phải đợi 10 phút mới có thể sử dụng tiếp.",0)
		return 1;
	end
	local _, _, nParti = GetItemProp(nItemIndex);
	TeacherDay200711_card_main(nParti);
	return 1
end