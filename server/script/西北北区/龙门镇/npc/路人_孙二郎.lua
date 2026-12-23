-- 龙门镇　路人　孙二郎(救小娟任务)
-- byÊºDan_Deng(2003-09-16)

Include("\\script\\global\\repute_head.lua")
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main()
	if allbrother_0801_CheckIsDialog(199) == 1 then
		allbrother_0801_FindNpcTaskDialog(199)
		return 0;
	end
	Uworld41 = GetByte(GetTask(41),1)
	if (GetLevel() >= 40) and (GetReputeLevel(GetRepute()) >= 5) then		-- 符合任务条件
		if (Uworld41 == 0) then					-- 任务不能直接从孙二郎处启动
			if (random(0,1) == 0) then
				Talk(1,"","Ôi!...")
			else
				Talk(1,"","Tôn Nhị Lang:............ ")
			end
		elseif (Uworld41 == 5) then			-- 任务正式启动
			Talk(1,"U41_get","Chuyện gì khiến huynh phiền não vậy? Vị đại tẩu bên cạnh huynh sao khóc thương tâm vậy?")
		elseif (Uworld41 == 100) then			-- 任务完成
			Talk(2,"U41_prise","Thật cảm tạ ân nhân! Đại ân đại đức này ta sẽ không nbao giờcquên! Trong này là linh dược của một vị sư Thiếu Lâm đã tặng ta. Có thể hỗ trợ tiềm năng.Xin đừng từ chối!","Đã như vậy, ta từ chối cũng không được!")
		elseif (Uworld41 == 255) then			-- 任务完成后
			Talk(1,"","Lúc này ta không dám cho Tiểu Quyên ra khỏi nhà, nhưng cứ như vậy thì không là cách lâu dài. Có lẽ phải gả nó thôi.")
		else											-- 任务进行中
			Talk(1,"","Hôm qua, Tiểu Quyên đã bị Đại vương của Cổ Âm Động cướp đi, ép làm áp trại phu nhân. Bây giờ nói không chừng thì mọi sự đã quá muộn.! ")
		end
	else							-- 否则转缺省对话
		Talk(1,"","Có người nói Long Môn Trấn chúng ta chỉ tòan trộm cướp, đúng là không biết gì! Ta dám cuộc là không quá hai ba năm nữa, Long Môn Trấn sẽ xuất hiện một nhân vật đỉnh thiên lập địa")
	end
end;

function U41_get()
	Say("Ôi! Tiểu Quyên nhà ta mấy ngày trước bị Đại vương Cổ Âm Trại để ý, nói là muốn con bé làm áp trại phu nhân gì đó. Hôm qua đã đến cướp đi",2,"Hăng hái đi cứu người /U41_get_yes","An ủi vài câu cho xong /U41_get_no")
end

function U41_get_yes()
	Talk(2,"","Đại Vương gì? Giữa thanh thiên bạch nhật lại cướp dân nữ? Ta sẽ đi cứu cô ấy về!","Xin hiệp khách giúp cho! Cổ Âm Trại nằm trong Cổ Dương động!")
	Uworld41 = random(1,15)*256*256 + 10			-- 第三字节为（二进制的0001 - 1111），第一字节为10
	SetTask(41,Uworld41)
	Msg2Player("Tiếp nhận nhiệm vụ, mang Tiểu Quyên trở về từ Cổ Âm Trại. ")
	AddNote("Tiếp nhận nhiệm vụ, mang Tiểu Quyên trở về từ Cổ Âm Trại. ")
end

function U41_prise()
	AddProp(5)											-- 奖励1点潜能
	add_repute = ReturnRepute(30,50,3)			-- 声望奖励：最大30点，从50级起每级递减3%
	AddRepute(add_repute)
	Uworld41 = SetByte(GetTask(41),1,255)
	SetTask(41,Uworld41)
	Ubonus86 = GetTask(86) + 1					-- 记录任务奖励了1点潜能(第一字节+1)
	if (GetByte(Ubonus86,1) >= 250) then		-- 容错：上限为250点
		Ubonus86 = 250
	end
	SetTask(86,Ubonus86)
	AddNote("Cứu Tiểu Quyên mang về, nhiệm vụ hoàn thành. ")
	Msg2Player("<#> Nhiệm vụ hoàn thành, danh vọng của bạn tăng thêm "..add_repute.."<#> điểm.")
	Talk(1,"KickOutSelf","Uống xong linh dược, vận công nửa buổi. Bạn cảm thấy tiềm năng tăng thêm một điểm.")
end

function U41_get_no()
	Talk(2,"","Thật quá đáng! Bọn giặc cướp này thật chẳng xem vương pháp ra gì mà!","Thời buổi này còn có ai nói vương pháp sao?")
end

function no()
end
