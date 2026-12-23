-------------------------------------------------------------------------
-- FileName		:	posthouse.lua
-- Author		:	xiaoyang
-- CreateTime	:	2005-04-04 15:30:14
-- Desc			:	送信任务驿官脚本
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\tollgate\\messenger\\messenger_timeer.lua")    --调用计时器
Include("\\script\\task\\tollgate\\messenger\\messenger_losetask.lua")  --取消任务
Include("\\script\\task\\task_addplayerexp.lua")  --给玩家累加经验的公共函数
Include("\\script\\task\\tollgate\\killbosshead.lua") --包含了图象调用
Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\task\\tollgate\\messenger\\qianbaoku\\messenger_baoxiangtask.lua")--开宝箱工具函数
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\lib\\log.lua")
--Include("\\script\\lib\\awardtemplet.lua")--给奖励接口

IncludeLib("RELAYLADDER");	--排行榜


--构造各城市去其他城市的任务变量对应表        60-89级，90-119级，120以上三种
--citygo 的构造方式
--到各城市的任务变量，对应值，当前城市名字，去到城市名字，系对任务id，当前城市id，去到城市地图id，x，y
--1201 đưa tin nhiệm vụ phong chi kỵ nhiệm vụ thay đổi lượng 
--1202 đưa tin nhiệm vụ miếu sơn thần nhiệm vụ thay đổi lượng 
--1203 đưa tin nhiệm vụ thiên bảo kho nhiệm vụ thay đổi lượng

citygo = {
---- Dương Châu đi những thành thị khác (mapid:80) 
{1204,1,"Dương Châu","Biện Kinh",1201,80,37,1601,3001}, 
{1204,2,"Dương Châu","Phượng Tường ",1201,80,1,1561,3114}, 
{1204,3,"Dương Châu","Lâm An",1201,80,176,1592,2925}, 
{1204,4,"Dương Châu","Thành Đô",1201,80,11,3021,5090}, 
{1204,5,"Dương Châu","Tương Dương",1201,80,78,1596,3379}, 
{1204,6,"Dương Châu","Đại Lý",1201,80,162,1674,3132}, 

---- biện kinh đi những thành thị khác (mapid:37) 
{1204,7,"Biện Kinh","Dương Châu",1201,37,80,1676,3000}, 
{1204,8,"Biện Kinh","Phượng Tường ",1201,37,1,1561,3114}, 
{1204,9,"Biện Kinh","Lâm An",1201,37,176,1592,2925}, 
{1204,10,"Biện Kinh","Thành Đô",1201,37,11,3021,5090}, 
{1204,11,"Biện Kinh","Tương Dương",1201,37,78,1596,3379}, 
{1204,12,"Biện Kinh","Đại Lý",1201,37,162,1674,3132},

---- phượng tường đi những thành thị khác (mapid:1) 
{1204,13,"Phượng Tường","Dương Châu",1202,1,80,1676,3000}, 
{1204,14,"Phượng Tường","Biện Kinh",1202,1,37,1601,3001}, 
{1204,15,"Phượng Tường","Lâm An",1202,1,176,1592,2925}, 
{1204,16,"Phượng Tường","Thành Đô",1202,1,11,3021,5090}, 
{1204,17,"Phượng Tường","Tương Dương",1202,1,78,1596,3379}, 
{1204,18,"Phượng Tường","Đại Lý",1202,1,162,1674,3132}, 
-- 
---- trước khi an đi những thành thị khác (mapid:176) 
{1204,19,"Lâm An","Dương Châu",1202,176,80,1676,3000}, 
{1204,20,"Lâm An","Phượng Tường",1202,176,1,1561,3114}, 
{1204,21,"Lâm An","Biện Kinh",1202,176,37,1601,3001}, 
{1204,22,"Lâm An","Thành Đô",1202,176,11,3021,5090}, 
{1204,23,"Lâm An","Tương Dương",1202,176,78,1596,3379}, 
{1204,24,"Lâm An"," Đại Lý ",1202,176,162,1674,3132}, 
-- 
---- thành đô đi những thành thị khác (mapid:11) 
{1204,25,"Thành Đô","Dương Châu",1203,11,80,1676,3000}, 
{1204,26,"Thành Đô","Phượng Tường",1203,11,1,1561,3114}, 
{1204,27,"Thành Đô","Biện Kinh",1203,11,37,1601,3001}, 
{1204,28,"Thành Đô","Lâm An",1203,11,176,1592,2925}, 
{1204,29,"Thành Đô","Tương Dương",1203,11,78,1596,3379}, 
{1204,30,"Thành Đô","Đại Lý",1203,11,162,1674,3132},

---- tương dương đi những thành thị khác (mapid:78) 
{1204,31,"Tương Dương","Dương Châu",1203,78,80,1676,3000}, 
{1204,32,"Tương Dương","Phượng Tường",1203,78,1,1561,3114}, 
{1204,33,"Tương Dương","Biện Kinh",1203,78,37,1601,3001}, 
{1204,34,"Tương Dương","Lâm An",1203,78,176,1592,2925}, 
{1204,35,"Tương Dương","Thành Đô",1203,78,11,3021,5090}, 
{1204,36,"Tương Dương","Đại Lý",1203,78,162,1674,3132}, 
-- 
---- Đại Lý đi những thành thị khác (mapid:162) 
{1204,37,"Đại Lý","Dương Châu",1201,162,80,1676,3000}, 
{1204,38,"Đại Lý","Phượng tường",1201,162,1,1561,3114}, 
{1204,39,"Đại Lý","Biện kinh",1202,162,37,1601,3001}, 
{1204,40,"Đại Lý","Lâm An",1202,162,176,1592,2925}, 
{1204,41,"Đại Lý","Tương Dương",1203,162,78,1596,3379}, 
{1204,42,"Đại Lý","Thành Đô",1203,162,11,3021,5090}, 

--成都去其他城市(mapid:11)
{1204,1,"Thành Đô","Đại Lý",1203,11,162,1674,3132}, 

-- Đại Lý đi những thành thị khác (mapid:162) 
{1204,2,"Đại Lý","Thành Đô",1203,162,11,3021,5090},

}

-------------------------------------------特殊信使任务的主界面-------------------------------------------------
function especiallymessenger()
	if ( nt_getTask(1270) == 0 ) then
		nt_setTask(1270,1)
		nt_setTask(1205,0)
		Msg2Player("Xin lỗi, ngươi nhận nhiệm vụ tín sứ đã quá hạn.")
	end

	--七大主城驿官只有成都和大理有任务
	local _, _, nMapIndex = GetPos()
	--local MapId = SubWorldIdx2ID( nMapIndex )
	--if MapId ~= 11 and MapId ~= 162 then
		--Talk(1,"","Tham gia nhiệm vụ tín sứ, xin mời đi tìm Dịch Quan <color=red> Thành Đô <color> hoặc là <color=red> Đại Lý <color>!")
		--return
	--end
	nt_setTask(1211,0)
	Ladder_NewLadder(10187, GetName(),nt_getTask(1205),1);--积分排名
	Describe(DescLink_YiGuan..": triều đình quân cơ gần nhất tổng bị kim tặc biết trước, ta hoài nghi có nội gian. Nhưng là, ở phát hiện những bại hoại này trước, ta muốn để cho thế nhân cũng biết, ngươi nghĩ vì quốc gia tẫn một phần lực sao?",7,
	"Ta đồng ý!/messenger_ido",
	"Ta muốn giao nhiệm vụ tín sứ/messenger_finishtask", 
        "Ta muốn hủy nhiệm vụ tín sứ/messenger_losemytask", 
        "Ta muốn thăng cấp nhiệm vụ tín sứ danh hiệu/messenger_getlevel", 
        "Ta muốn lấy điểm tín sứ để đổi phần thưởng/messenger_duihuanprize", 
        "Ta muốn tìm hiểu nhiệm vụ tín sứ/messenger_what", 
        "Gần đây ta có chuyện bận rộn/no")
end


-------------------------------------------接受特殊信使任务的主界面-----------------------------------------------


function messenger_ido()
	local _, _, nMapIndex = GetPos()
	
	local Uworld1204 = nt_getTask(1204)  --记⒓玩家的任务变量，每次任务结束时清空
	local Uworld1028 = nt_getTask(1028)  --任务链任务变量
	local MapId = SubWorldIdx2ID( nMapIndex )
	if ( GetLevel() < 120 ) then
		Describe(DescLink_YiGuan..": Thật xin lỗi, trước mắt cấp bậc của ngươi không đủ 120 cấp. Tiếp tục luyện tập sau đó tới thấy ta.",1,"Kết thúc đối thoại/no")	
	elseif ( Uworld1204 ~= 0 )  then
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Ngươi nhiệm vụ tín sứ không hoàn thành, không thể nhận giống nhau nhiệm vụ, xin mời hoàn thành nhiệm vụ trước, cám ơn!",1,"Kết thúc đối thoại/no")
	elseif (  messenger_givetime() == 10 ) then  --查看今日是否还有关卡时间
		Describe(DescLink_YiGuan.."Thật xin lỗi , ngài hôm nay ở nhiệm vụ tín sứ, thời gian đã hao hết, xin mời ngày mai trở lại",1,"Kết thúc đối thoại/no")
	else
    	        local nTaskFlag = check_daily_task_count()--检查还有没有任务机会
    	if nTaskFlag == 0 then
    		Describe(DescLink_YiGuan..":Thật xin lỗi, hôm nay ngươi đã rất mệt mỏi, ngày mai trở lại đi",1,"Kết thúc đối thoại/no")
    		return
    	elseif nTaskFlag == -1 then
    		Describe(DescLink_YiGuan..": hôm nay ngươi đã rất mệt mỏi. Nếu như ngươi có <color=yellow> thiên bảo kho làm <color>, ta đem phá lệ cho ngươi tham gia nữa một lần.",1,"Kết thúc đối thoại/no")
    		return
    	elseif nTaskFlag == 2 then
    		Msg2Player("Ngươi chỉ để ý cầm thiên bảo kho làm tham gia nhiệm vụ <color=yellow> nhiệm vụ hoàn thành <color> ta đem thu hồi lệnh bài")
    	end
    	
    	WriteLog(format("Account:%s[Name:%s] Nhận nhiệm vụ tín sứ, hôm nay đã hoàn thành [%d] lần",
				GetAccount(),
				GetName(),
				nTaskFlag
				)
			);
	if nTaskFlag == 2 then
		tbLog:PlayerActionLog("TinhNangKey","NhanNhiemVuTinSuSuDungThienBaoKhoLenh")		
	else
		tbLog:PlayerActionLog("TinhNangKey","NhanNhiemVuTinSu")
	end
		if ( MapId == 80 ) then
			local CityId = random(1,6)
			for i=1,6 do
				if ( messenger_choice(CityId,i) == 10 ) then
					break
				end
			end
		elseif ( MapId == 37 ) then
			local CityId = random(7,12)
			for i=7,12 do
				if ( messenger_choice(CityId,i) == 10 ) then
					break
				end
			end
		elseif ( MapId == 1 ) then
			local CityId = random(13,18)
			for i=13,18 do
				if ( messenger_choice(CityId,i) == 10 ) then
					break
				end
			end	
		elseif ( MapId == 176 ) then
			local CityId = random(19,24)
			for i=19,24 do
				if ( messenger_choice(CityId,i) == 10 ) then
					break
				end
			end		
		elseif ( MapId == 11 ) then
			

			local CityId = random(25,30)
			for i=25,30 do
				if ( messenger_choice(CityId,i) == 10 ) then
					break
				end
			end		
		elseif ( MapId == 78 ) then
			local CityId = random(31,36)
			for i=31,36 do
				if ( messenger_choice(CityId,i) == 10 ) then
					break
				end
			end
		elseif ( MapId == 162 ) then
			
			local CityId = random(37,42)
			for i=37,42 do
				if ( messenger_choice(CityId,i) == 10 ) then
					break
				end
			end
		else
			Msg2Player("Thật xin lỗi ! Không hiểu tại sao ngươi không thể nhận nhiệm vụ tín sứ, xin liên lạc GM!")
		end
	end
end

--前往千宝库
function messenger_storewagoner()
	SetRevPos(11,10)
	
	NewWorld(395,1417,3207)
end

-----------------------------------------------给符合要求的玩家一个特殊信使任务，并改变其信使任务变量和到达关卡变量------------------------
function messenger_choice(CityIdTwo,j)
	if ( CityIdTwo == citygo[j][2] ) then	
		--设置由此地去彼地的任务变量	
		nt_setTask( 1204,citygo[j][2] )
		--设置去到哪个关卡的任务变量   
		nt_setTask( citygo[j][5],10) --设置信使任务的步骤
		local name = GetName()
		Talk(1,"","Đại nhân đã nhận được nhiệm vụ Tín Sứ từ "..citygo[j][3].." đến "..citygo[j][4]..", hãy khởi hành tại Dịch Trạm "..citygo[j][3]..". Xin bảo trọng "..name.." đại nhân!")		
		return 10
	end
end


---------------------------------------------------升级信使称号----------------------------------------------------------------------
function messenger_getlevel()
	local Uworld1205 = nt_getTask(1205)
	local Uworld1206 = nt_getTask(1206)
	local messenger_reallevelname = ""
	if ( Uworld1206 == 1 ) then
		messenger_reallevelname = "Mộc bài tín sử"
	elseif ( Uworld1206 == 2 ) then
		messenger_reallevelname = "Đồng bài tín sử"
	elseif ( Uworld1206 == 3 ) then
		messenger_reallevelname = "Ngân bài tín sử"
	elseif ( Uworld1206 == 4 ) then
		messenger_reallevelname = "Kim bài tín sử"
	elseif ( Uworld1206 == 5 ) then
		messenger_reallevelname = "Ngự tứ kim bài tín sử"
	else	
		messenger_reallevelname = "Không có bất kì tín sứ nào"
	end 
	Describe(DescLink_YiGuan.."Ngài trước mắt là "..messenger_reallevelname.." , ngài tích lũy điểm tín sứ vì "..Uworld1205.." điểm, ngài muốn thăng cấp làm loại nào tín sứ khiến cho đây",6,
		"Mộc bài tín sử[50àó]/messenger_levelmu",
		"Đồng bài tín sử[150àó]/messenger_leveltong",
		"Ngân bài tín sử[450àó]/messenger_levelyin",
		"Kim bài tín sử[800àó]/messenger_leveljin",
		"Ngự tứ kim bài tín sử[1500àó]/messenger_levelyuci",
		"Ta chẳng qua là tùy tiện xem một chút/no")
end

function messenger_levelmu()
	local Uworld1205 = nt_getTask(1205)
	local Uworld1206 = nt_getTask(1206)
	local name = GetName()
	if ( Uworld1205 >= 50 ) then
		if ( Uworld1206 < 1 ) then
			nt_setTask(1206,1)
			nt_setTask(1205,Uworld1205-50)
			Describe(DescLink_YiGuan..": Chúc mừng "..name.." đại nhân trở thành tín sứ cho - mộc !",1,"Kết thúc đối thoại/no")
		elseif ( Uworld1206 == 1 ) then
			Describe(DescLink_YiGuan..":"..name.."! Ngươi đã là tín sứ - mộc, không cần thăng cấp , xin cố gắng!",1,"Kết thúc đối thoại/no")		
		else
			Describe(DescLink_YiGuan..":"..name.."! Cấp bậc của ngươi vượt qua tín sứ - mộc , xin/mời lựa chọn những khác tin/thơ khiến cho.",2,"Trở về/messenger_getlevel","Kết thúc đối thoại/no")				
		end
	else
		Describe(DescLink_YiGuan..":Thật xin lỗi ! Ngươi không phù hợp thăng cấp tín sứ - mộc đủ điều kiện, xin cố gắng, cám ơn !!",2,"Trở về/messenger_getlevel","Kết thúc đối thoại/no")
	end
end

function messenger_leveltong()
	local Uworld1205 = nt_getTask(1205)
	local Uworld1206 = nt_getTask(1206)
	local name = GetName()
	if ( Uworld1205 >= 150 )  then
		if ( Uworld1206 < 2 ) then
			nt_setTask(1206,2)
			nt_setTask(1205,Uworld1205-150)
			Describe(DescLink_YiGuan..": Chúc mừng "..name.." đại nhân đã là tín sứ - đồng !!",1,"Kết thúc đối thoại/no")
		elseif ( Uworld1206 == 2 ) then
			Describe(DescLink_YiGuan..":"..name.."! Ngươi đã là tín sứ - đồng, không cần thăng cấp, xin tiếp tục cố gắng !",1,"Kết thúc đối thoại/no")				
		else
			Describe(DescLink_YiGuan..":"..name.."! Cấp bậc của ngươi vượt qua tín sứ - đồng, xin mời lựa chọn những loại tín sứ khác.",2,"Trở về/messenger_getlevel","Kết thúc đối thoại/no")				
		end
	else
		Describe(DescLink_YiGuan..":Thật xin lỗi ! Ngươi không đủ  điều kiện phù hợp thăng cấp tín sứ - đồng, xin tiếp tục cố gắng, cám ơn!",2,"Trở về/messenger_getlevel","Kết thúc đối thoại/no")
	end
end

function messenger_levelyin()
	local Uworld1205 = nt_getTask(1205)
	local Uworld1206 = nt_getTask(1206)
	local name = GetName()
	if ( Uworld1205 >= 450 ) then
		if ( Uworld1206 < 3 ) then
			nt_setTask(1206,3)
			nt_setTask(1205,Uworld1205-450)
			Describe(DescLink_YiGuan..": Chúc mừng "..name.." người của thăng cấp làm ngân tín sứ",1,"Kết thúc đối thoại/no")
		elseif ( Uworld1206 == 3 ) then
			Describe(DescLink_YiGuan..":"..name.."! Ngươi đã là ngân tín sứ, không cần thăng cấp, xin tiếp tục cố gắng !!",1,"Kết thúc đối thoại/no")				
		else
			Describe(DescLink_YiGuan..":"..name.."! Cấp bậc của ngươi đã qua ngân tín sứ, xin mời lựa chọn những tín sứ khác !",2,"Trở về/messenger_getlevel","Kết thúc đối thoại/no")				
		end
	else
		Describe(DescLink_YiGuan..":Thật xin lỗi ! Ngươi không đủ điều kiện phù hợp thăng cấp ngân tín sứ, xin tiếp tục cố gắng !",2,"Trở về/messenger_getlevel","Kết thúc đối thoại/no")
	end
end

function messenger_leveljin()
	local Uworld1205 = nt_getTask(1205)
	local Uworld1206 = nt_getTask(1206)
	local name = GetName()
	if ( Uworld1205 >= 800 ) then
		if ( Uworld1206 < 4 ) then
			nt_setTask(1206,4)
			nt_setTask(1205,Uworld1205-800)
			Describe(DescLink_YiGuan..": Chúc mừng "..name.." đại nhân đã là tín sứ - kim !",1,"Kết thúc đối thoại/no")
		elseif ( Uworld1206 == 4 ) then
			Describe(DescLink_YiGuan..":"..name.."! Ngươi đã là tín sứ - kim, không cần thăng cấp, xin tiếp tục cố gắng !",1,"Kết thúc đối thoại/no")		
		else
			Describe(DescLink_YiGuan..":"..name.."! Cấp bậc của ngươi đã qua tín sứ - kim, xin mời lựa chọn những tín sứ khác !",2,"Trở về/messenger_getlevel","Kết thúc đối thoại/no")				
		end
	else
		Describe(DescLink_YiGuan..":Thật xin lỗi ! Ngươi không đủ điều kiện phù hợp thăng cấp tín sứ - kim, xin tiếp tục cố gắng !",2,"Trở về/messenger_getlevel","Kết thúc đối thoại/no")
	end
end

function messenger_levelyuci()
	local Uworld1205 = nt_getTask(1205)
	local Uworld1206 = nt_getTask(1206)
	local name = GetName()
	if ( Uworld1205 >= 1500 ) then
		if ( Uworld1206 < 5 ) then
			nt_setTask(1206,5)
			nt_setTask(1205,Uworld1205-1500)
			Describe(DescLink_YiGuan..": Chúc mừng "..name.." đại nhân thăng cấp vi ngự tứ tín sử yêu bài!",1,"Kết thúc đối thoại/no")
		elseif ( Uworld1206 == 5 ) then
			Describe(DescLink_YiGuan..":"..name.."Ngươi đã là ngự tứ tín sử yêu bài, không cần thăng cấp, xin tiếp tục cố gắng!",1,"Kết thúc đối thoại/no")				
		end
	else
		Describe(DescLink_YiGuan..":Thật xin lỗi ! Ngươi không đủ điều kiện phù hợp thăng cấp ngự tứ tín sử yêu bài, xin tiếp tục cố gắng !",2,"Trở về/messenger_getlevel","Kết thúc đối thoại/no")
	end
end

--------------------------------------------交信使任务------------------------------------------------------
function messenger_finishtask()
	local Uworld1201= nt_getTask(1201)	--送信任务风之骑任务变量
	local Uworld1202= nt_getTask(1202)	--送信任务山神庙任务变量
	local Uworld1203= nt_getTask(1203)	--送信任务千宝库任务变量
	local Uworld1204= nt_getTask(1204)	--送信任务所到地点任务变量
	local Uworld1205= nt_getTask(1205)	--信使积分
	local Uworld1206= nt_getTask(1206)	--信使称号
	local Uworld1208= nt_getTask(1208)	--风之骑杀怪记数器
	local Uworld1209= nt_getTask(1209)	--山神庙杀怪记数器
	local Uworld1210= nt_getTask(1210)	--千宝库杀怪记数器
	local Uworld1218= nt_getTask(1218)  --信使任务完成次数记数器

	if ( Uworld1201 == 30 ) then
		if ( messenger_gettime() == 10 ) then
			Describe(DescLink_YiGuan.."Thật xin lỗi, ngươi không có ở hoàn thành tín sư tới nhận lấy phần thưởng, nhiệm vụ này xem thất bại !",1,"Kết thúc đối thoại/no")
		else
			nt_setTask(1218,Uworld1218+1)
			Describe(DescLink_YiGuan.."Chúc mừng ngài đã hoàn thành nhiệm vụ hiện tại !",1,"Nhận lấy phần thưởng/messenger_flyprize")
		end
	elseif ( Uworld1202 == 30 ) then
		if ( messenger_gettime() == 10 ) then
			Describe(DescLink_YiGuan.."Thật xin lỗi, ngươi không có ở hoàn thành tín sư tới nhận lấy phần thưởng, nhiệm vụ này xem thất bại ",1,"Kết thúc đối thoại/no")
		else
			nt_setTask(1218,Uworld1218+1)
			Describe(DescLink_YiGuan.."Chúc mừng ngài đã hoàn thành nhiệm vụ hiện tại",1,"Nhận lấy phần thưởng/messenger_templeprize")
		end
	elseif ( Uworld1203 == 30 or Uworld1203 == 25 ) then
		if ( messenger_gettime() == 10 ) then
			Describe(DescLink_YiGuan..":Thật xin lỗi, ngươi không có ở hoàn thành tín sư tới nhận lấy phần thưởng, nhiệm vụ này xem thất bại!",1,"Kết thúc đối thoại/no")
		else
			nt_setTask(1218,Uworld1218+1)
			Describe(DescLink_YiGuan..": Chúc mừng ngài đã hoàn thành nhiệm vụ hiện tại",1,"Nhận lấy phần thưởng/messenger_treasureprize")
		end
	elseif ( Uworld1201 == 25 ) or ( Uworld1202 == 25 ) or ( Uworld1203 == 25 ) then   --完成了简单信使任务
		if ( messenger_gettime() == 10 ) then
			Describe(DescLink_YiGuan.."Thật xin lỗi, ngươi không có ở hoàn thành tín sư tới nhận lấy phần thưởng, nhiệm vụ này xem thất bại",1,"Kết thúc đối thoại/no")
		else
			nt_setTask(1218,Uworld1218+1)
			Describe(DescLink_YiGuan.." Chúc mừng ngài đã hoàn thành nhiệm vụ hiện tại",1,"Nhận lấy phần thưởng/messenger_simpleprize")	
		end
	elseif ( Uworld1201 ~= 0 or Uworld1202 ~= 0 or Uworld1203 ~= 0 ) then
		Describe(DescLink_YiGuan..": Nhiệm vụ tín sứ của ngài chưa hoàn thành, xin hãy tiếp tục cố gắng",1,"Kết thúc đối thoại/no")
	elseif Uworld1203 ~= 0 then
		Describe(DescLink_YiGuan..": Thật xin lỗi, ngươi còn chưa hoàn thành nhiệm vụ. Bên cạnh ta có lão phu xe có thể giúp ngươi đến nhiệm vụ bản đồ !",1,"Kết thúc đối thoại/no")
	else
		Describe(DescLink_YiGuan..": Không tiếp nhận vụ, ngươi còn tới hủy nhiệm vụ ! ngươi tới, đem người nầy cho ta làm thành thịt người bánh bao !",1,"Kết thúc đối thoại/no")
	end
end

function messenger_flyprize()
tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4092,0,0,0}, nExpiredTime=43200, nBindState=-2}, "test", 1);
	Ladder_NewLadder(10187, GetName(),nt_getTask(1205),1);
	local Uworld1207 = nt_getTask(1207)
	local i = random(1,5)
	AddRepute(i)
	Msg2Player("Chúc mừng ngươi thu được "..i.." điểm danh vọng. ")
	if ( nt_getTask(1224) ~= 1 ) then
		if ( GetLevel()>=60 and GetLevel()<=89 ) then
			if ( nt_getTask(1223) >= 150 ) then
				messenger_giveplayerexp(1500000)
			end
		elseif ( GetLevel()>=90 and GetLevel()<=119 ) then
			if ( nt_getTask(1223) >= 200 ) then
				messenger_giveplayerexp(2000000)
			end			
		elseif ( GetLevel()>=120 and GetLevel()<=129 ) then
			if ( nt_getTask(1223) >= 300 ) then
				messenger_giveplayerexp(3000000)
			end		
		elseif ( GetLevel()>=130 ) then
			if ( nt_getTask(1223) >= 600 ) then
				messenger_giveplayerexp(6000000)
			end		
		end
	end
	
	nt_setTask(1201,0)	--送信任务风之骑任务变量
	nt_setTask(1204,0)	--送信任务所到地点任务变量
	nt_setTask(1207,0)	--送信任务当前杀怪记数
	nt_setTask(1211,0)
end

function messenger_templeprize()

tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4092,0,0,0}, nExpiredTime=43200, nBindState=-2}, "test", 1);
 	Ladder_NewLadder(10187, GetName(),nt_getTask(1205),1);
	local Uworld1207 = nt_getTask(1207)
	local i = random(1,5)
	AddRepute(i)
	Msg2Player("Chúc mừng ngươi thu được "..i.." điểm danh vọng. ")
	if ( nt_getTask(1224) ~= 1 ) then
		if ( GetLevel()>=60 and GetLevel()<=89 ) then
			if ( nt_getTask(1223) >= 150 ) then
				messenger_giveplayerexp(1500000)
			end
		elseif ( GetLevel()>=90 and GetLevel()<=119 ) then
			if ( nt_getTask(1223) >= 200 ) then
				messenger_giveplayerexp(2000000)
			end			
		elseif ( GetLevel()>=120 and GetLevel()<=129 ) then
			if ( nt_getTask(1223) >= 300 ) then
				messenger_giveplayerexp(3000000)
			end		
		elseif ( GetLevel()>=130 ) then
			if ( nt_getTask(1223) >= 600 ) then
				messenger_giveplayerexp(6000000)
			end		
		end
	end
	
	nt_setTask(1202,0)	--送信任务山神庙任务变量
	nt_setTask(1204,0)	--送信任务所到地点任务变量
	nt_setTask(1207,0)	--送信任务当前杀怪记数
	nt_setTask(1211,0)
end

function messenger_treasureprize()
  local nTaskFlag = check_daily_task_count()--检查还有没有任务机会
  if nTaskFlag == 0 then
  	Describe(DescLink_YiGuan..": Thật xin lỗi, hôm nay ngươi đã rất mệt mỏi. Ngày mai trở lại đổi nhiệm vụ đi",1,"Kết thúc đối thoại/no")
  	return
  elseif nTaskFlag == -1 then
  	Describe(DescLink_YiGuan..": Ngươi có phải hay không cầm <color=yellow> thiên bảo khố lênh <color> bị mất ? Tìm về lệnh bài mới có thể cho ngươi nhận thưởng",1,"Kết thúc đối thoại/no")
  	return
  end
  
  --检查背包空间
  local nTodayTaskCount = %get_task_daily(1205)
  local nBagCellNeed = 1
  if nTodayTaskCount == 0 then
  	nBagCellNeed = 2
  end
  if (CalcFreeItemCellCount() < nBagCellNeed) then
		Talk(1, "", format("<#>Hành trang của ngươi chưa đủ chỗ trống, xin sắp xếp lại trang bị lưu lại %d chỗ trống, sau đó tới nhận thưởng",nBagCellNeed))
		return
	end
	local n_level = GetLevel();
	G_ACTIVITY:OnMessage("FinishMail", 1, n_level);	
	--扣除千宝库令
	if nTaskFlag == 2 then
	--Fix bug 不能在帮会箱子内扣除千宝库令- Modifiec by DinhHQ - 20110502
	    	if ConsumeEquiproomItem(1, 6, 1, 2813, -1) == 1 then--扣除千宝库令
	    		Msg2Player("Ngươi đã nộp lên thiên bảo khố lệnh")
	    	else
	    		Talk(1, "", "Ngươi thiên bảo khố lênh đi nơi nào, thế nào ta không thấy?")
	    		return
	    	end
    end
    
   	%add_task_daily(1205, 1)
	nt_setTask(1201,0)	--
	nt_setTask(1202,0)
	nt_setTask(1203,0)
	nt_setTask(1204,0)
	
	nTodayTaskCount = %get_task_daily(1205)--获取交任务后的计数值
	WriteLog(format("Account:%s[Name:%s] Nhận lấy phần thưởng nhiệm vụ tín sứ, hôm nay đã hoàn thành [%d] lần.",
			GetAccount(),
			GetName(),
			nTodayTaskCount
			)
		);
		
	--每天第一次完成任务奖励3个行侠令
	if nTodayTaskCount == 1 then
		for i = 1, 3 do
			--Fix bug sai level 行侠令- Modified by DinhHQ - 20110921
			AddItem(6,1,2566,1,0,0)--获取的行侠令为不绑定状态
		end;
		Msg2Player("Ngươi đạt được 3 cái hành hiệp lệnh")
	end
	
	--每次交任务奖励2个信使宝箱
	for i = 1, 2 do
		AddItem(6,1,2812,0,0,0)
tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4092,0,0,0}, nExpiredTime=43200, nBindState=-2}, "test", 1);
	end;
	Msg2Player("Ngươi đạt được 2 cái tín sứ bảo rương")
end

function messenger_simpleprize()
tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4092,0,0,0}, nExpiredTime=43200, nBindState=-2}, "test", 1);

	Ladder_NewLadder(10187, GetName(),nt_getTask(1205),1);
	local i = random(1,5)
	AddRepute(i)
	Msg2Player("Chúc mừng ngươi thu được "..i.." điểm danh vọng.")
	nt_setTask(1201,0)	
	nt_setTask(1202,0)	
	nt_setTask(1203,0)	
	nt_setTask(1204,0)
	nt_setTask(1207,0)
	nt_setTask(1211,0)
		
end

--------------------------------------------积分换奖励-----------------------------------------------------
function messenger_duihuanprize()
	Describe(DescLink_YiGuan..": Phần thưởng bao gồm : tín sứ yêu bài cùng trang bị hoàng kim. Yêu bài có thể gia tăng nhân vật kháng tính, hoàng kim trang bị có thể gia tăng kinh nghiệm. Ngươi nghĩ chọn loại nào ?",3,
		"Tín sử yêu bài /messenger_prize_yaopai",
		"Hoàng kim trang bị/messenger_prize_huangjin",
		"Đồng bạn tương quan/messenger_prize_partner",
		"Những vật phẩm khác/messenger_prize_other",
		"Để ta suy nghĩ lại!/no")
end

function messenger_prize_partner()
	Describe(DescLink_YiGuan..": Thủ lĩnh Long Năm mới vừa mang về một ít <color=red> thần bí đồng hành mặt nạ <color>, ngươi nghĩ dùng thử sao?",5,
		"Đồng hành kỹ năng/no",
		"Đồng hành mặt nạ/messenger_prize_mianju",
		"Đồng hành vật phẩm/no",
		"Trở về/messenger_duihuanprize",
		"Để ta suy nghĩ lại!/no")
end

function messenger_prize_mianju()
	Describe(DescLink_YiGuan..": Đồng hành mặt nạ chia làm 2 loại : 1 lần sử dụng cùng 10 lần sử dụng. muốn đổi cái đó?",4,
	"Đổi mặt nạ 1 lần/prize_mianju_dan",
	"Đổi mặt nạ 10 lần/prize_mianju_shi",
	"Trở về/messenger_prize_partner",
	"Kết thúc đối thoại !/no")

end

function prize_mianju_shi()
	Describe(DescLink_YiGuan..": Ngươi nghĩ đổi mặt nạ (10 lần) thiếu niên võ sĩ lôi kiếm còn là thanh niên võ sĩ lôi kiếm ? thấy rõ ràng liễu sao ??",4,
	"Đổi mặt nạ thiếu niên võ sĩ /prize_mianju_shi_shaonian", 
        "Đổi mặt nạ thanh niên vũ /prize_mianju_shi_qingnian", 
        "Trở về /messenger_prize_mianju", 
        "Tạm thời không thể đổi !/no")
end

function prize_mianju_shi_shaonian()
	Describe(DescLink_YiGuan..": bắt đầu đổi !",7, 
       "Mặt nạ (10 lần ) - thiếu niên lôi kiếm [40000 phút ]/prize_mianju_shi_shaolin_leijian", 
       "Mặt nạ (10 lần ) - thiếu niên cười sương [40000 phút ]/prize_mianju_shi_shaolin_xiaoshuang", 
       "Mặt nạ (10 lần ) - ngàn năm lửa nhẫn [40000 phút ]/prize_mianju_shi_shaolin_huoren", 
       "Mặt nạ (10 lần ) - thiếu niên hải đường [40000 phút ]/prize_mianju_shi_shaolin_haitang", 
       "Mặt nạ (10 lần ) - thiếu niên kim phong [40000 phút ]/prize_mianju_shi_shaolin_jinfeng", 
       "Trở về /prize_mianju_shi", 
       "Tạm thời không thể đổi !/no")
end

function prize_mianju_shi_qingnian()
	Describe(DescLink_YiGuan..": bắt đầu đổi !",7, 
        "Mặt nạ (10 lần ) - thanh niên lôi kiếm [40000 phút ]/prize_mianju_shi_qinglin_leijian", 
        "Mặt nạ (10 lần ) - thanh niên cười sương [40000 phút ]/prize_mianju_shi_qinglin_xiaoshuang", 
        "Mặt nạ (10 lần ) - thanh niên lửa nhẫn [40000 phút ]/prize_mianju_shi_qinglin_huoren", 
        "Mặt nạ (10 lần ) - thanh niên hải đường [40000 phút ]/prize_mianju_shi_qinglin_haitang", 
        "Mặt nạ (10 lần ) - thanh niên kim phong [40000 phút ]/prize_mianju_shi_qinglin_jinfeng", 
        "Trở về /prize_mianju_shi", 
        "Tạm thời không  thể đổi!/no")
end

function prize_mianju_shi_qinglin_leijian()
	if ( nt_getTask(1205) >= 40000 ) then
		AddItem(0,11,112,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 40000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 đồng hành mặt nạ.")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm ngươi tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_shi_qinglin_xiaoshuang()
	if ( nt_getTask(1205) >= 40000 ) then
		AddItem(0,11,113,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 40000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Bạn nhận được một mặt nạ thân thiện")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm ngươi tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_shi_qinglin_huoren()
	if ( nt_getTask(1205) >= 40000 ) then
		AddItem(0,11,114,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 40000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 đồng hành mặt nạ")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm ngươi tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_shi_qinglin_haitang()
	if ( nt_getTask(1205) >= 40000 ) then
		AddItem(0,11,115,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 40000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 đồng hành mặt nạ")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm ngươi tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_shi_qinglin_jinfeng()
	if ( nt_getTask(1205) >= 40000 ) then
		AddItem(0,11,116,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 40000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 đồng hành mặt nạ")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm ngươi tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_shi_shaolin_leijian()
	if ( nt_getTask(1205) >= 40000 ) then
		AddItem(0,11,102,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 40000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 đồng hành mặt nạ")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm ngươi tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_shi_shaolin_xiaoshuang()
	if ( nt_getTask(1205) >= 40000 ) then
		AddItem(0,11,103,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 40000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 đồng hành mặt nạ")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm ngươi tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_shi_shaolin_huoren()
	if ( nt_getTask(1205) >= 40000 ) then
		AddItem(0,11,104,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 40000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 đồng hành mặt nạ")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm ngươi tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_shi_shaolin_haitang()
	if ( nt_getTask(1205) >= 40000 ) then
		AddItem(0,11,105,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 40000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 đồng hành mặt nạ")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm ngươi tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_shi_shaolin_jinfeng()
	if ( nt_getTask(1205) >= 40000 ) then
		AddItem(0,11,106,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 40000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 đồng hành mặt nạ")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm ngươi tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_dan()
	Describe(DescLink_YiGuan..": Ngươi nghĩ đổi mặt nạ (1 lần ) thiếu niên võ sĩ lôi kiếm còn là thanh niên võ sĩ lôi kiếm ? thấy rõ ràng nhận sao?",4,
	"Đổi mặt nạ thiếu niên võ sĩ /prize_mianju_dan_shaonian", 
        "Đổi mặt nạ thanh niên Võ sĩ/prize_mianju_dan_qingnian", 
        "Trở về /messenger_prize_mianju", 
        "Tạm thời không thể đổi !/no")
end

function prize_mianju_dan_qingnian()
	Describe(DescLink_YiGuan..": bắt đầu đổi.",7, 
        "Mặt nạ (1 lần ) - thanh niên lôi kiếm [10000 phút ]/prize_mianju_dan_qinglin_leijian", 
        "Mặt nạ (1 lần ) - thanh niên cười sương [10000 phút ]/prize_mianju_dan_qinglin_xiaoshuang", 
        "Mặt nạ (1 lần ) - thanh niên lửa nhẫn [10000 phút ]/prize_mianju_dan_qinglin_huoren", 
        "Mặt nạ (1 lần ) - thanh niên hải đường [10000 phút ]/prize_mianju_dan_qinglin_haitang", 
        "Mặt nạ (1 lần ) - thanh niên kim phong [10000 phút ]/prize_mianju_dan_qinglin_jinfeng", 
        "Trở về /prize_mianju_dan", 
        "Tạm thời không thể đổi !/no")
end

function prize_mianju_dan_shaonian()
	Describe(DescLink_YiGuan..": bắt đầu đổi.",7, 
        "Mặt nạ (1 lần ) - thiếu niên lôi kiếm [10000 phút ]/prize_mianju_dan_shaolin_leijian", 
        "Mặt nạ (1 lần ) - thiếu niên cười sương [10000 phút ]/prize_mianju_dan_shaolin_xiaoshuang", 
        "Mặt nạ (1 lần ) - ngàn năm lửa nhẫn [10000 phút ]/prize_mianju_dan_shaolin_huoren", 
        "Mặt nạ (1 lần ) - ngàn năm hải đường [10000 phút ]/prize_mianju_dan_shaolin_haitang", 
        "Mặt nạ (1 lần ) - ngàn năm kim phong [10000 phút ]/prize_mianju_dan_shaolin_jinfeng", 
        "Trở về /prize_mianju_dan", 
        "Tạm thời không thể đổi !/no")
end

function prize_mianju_dan_shaolin_leijian()
	if ( nt_getTask(1205) >= 10000 ) then
		AddItem(0,11,97,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 10000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 mặt nạ đồng hành")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_dan_shaolin_xiaoshuang()
	if ( nt_getTask(1205) >= 10000 ) then
		AddItem(0,11,98,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 10000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 mặt nạ đồng hành")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_dan_shaolin_huoren()
	if ( nt_getTask(1205) >= 10000 ) then
		AddItem(0,11,99,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 10000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 mặt nạ đồng hành")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_dan_shaolin_haitang()
	if ( nt_getTask(1205) >= 10000 ) then
		AddItem(0,11,100,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 10000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 mặt nạ đồng hành")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_dan_shaolin_jinfeng()
	if ( nt_getTask(1205) >= 10000 ) then
		AddItem(0,11,101,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 10000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 mặt nạ đồng hành")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_dan_qinglin_leijian()
	if ( nt_getTask(1205) >= 10000 ) then
		AddItem(0,11,107,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 10000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 mặt nạ đồng hành")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_dan_qinglin_xiaoshuang()
	if ( nt_getTask(1205) >= 10000 ) then
		AddItem(0,11,108,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 10000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 mặt nạ đồng hành")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_dan_qinglin_huoren()
	if ( nt_getTask(1205) >= 10000 ) then
		AddItem(0,11,109,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 10000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 mặt nạ đồng hành")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_dan_qinglin_haitang()
	if ( nt_getTask(1205) >= 10000 ) then
		AddItem(0,11,110,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 10000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 mặt nạ đồng hành")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_mianju_dan_qinglin_jinfeng()
	if ( nt_getTask(1205) >= 10000 ) then
		AddItem(0,11,111,0,0,0,0)
		local Uworld1205 = nt_getTask(1205) - 10000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 mặt nạ đồng hành")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end


function messenger_prize_yaopai()
	Describe(DescLink_YiGuan..": Tín sứ yêu bài cùng ngươi đạt tới tín sứ cho danh hiệu tương đối ứng. Tỷ như ngươi là kim tín sứ, đem có thể đổi bất kỳ tín sứ, nếu như ngươi là mộc tín sứ, thì không thể đổi kim tín sứ. Hiểu không ? bắt đầu đổi đi . .",7, 
        "Tín sứ lệnh - mộc [50 điểm ]/prize_yaopai_mu", 
        "Tín sứ lệnh - đồng [150 điểm ]/prize_yaopai_tong", 
        "Tín sứ lệnh - ngân [450 điểm ]/prize_yaopai_yin", 
        "Tín sử lệnh bài [800 điểm ]/prize_yaopai_jin", 
        "Ngự tứ lệnh bài - kim [1500 điểm ]/prize_yaopai_yuci", 
        "Trở về /messenger_duihuanprize", 
        "Tạm thời không thể đổi !/no")
end

function prize_yaopai_mu()
	if ( nt_getTask(1205) >= 50 ) then
		AddItem(6,1,885,1,0,0)
		local Uworld1205 = nt_getTask(1205) - 50
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được tín sứ - mộc.")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Ngươi không đủ điểm tích lũy.",1,"Kết thúc! /no")
	end 
end

function prize_yaopai_tong()
	if ( nt_getTask(1205) >= 150 ) then
		AddItem(6,1,886,2,0,0)
		local Uworld1205 = nt_getTask(1205) - 150
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được tín sứ - đồng.")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Ngươi không đủ điểm tích lũy.",1,"Kết thúc! /no")
	end 
end

function prize_yaopai_yin()
	if ( nt_getTask(1205) >= 450 ) then
		AddItem(6,1,887,3,0,0)
		local Uworld1205 = nt_getTask(1205) - 450
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được tín sứ - ngân.")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Ngươi không đủ điểm tích lũy.",1,"Kết thúc! /no")
	end
end

function prize_yaopai_jin()
	if ( nt_getTask(1205) >= 800 ) then
		AddItem(6,1,888,4,0,0)
		local Uworld1205 = nt_getTask(1205) - 800
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được tín sứ - kim.")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Ngươi không đủ điểm tích lũy.",1,"Kết thúc! /no")
	end 
end

function prize_yaopai_yuci()
	if ( nt_getTask(1205) >= 1500 ) then
		AddItem(6,1,889,5,0,0)
		local Uworld1205 = nt_getTask(1205) - 1500
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt được 1 tín sứ lệnh bài")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Ngươi không đủ điểm tích lũy.",1,"Kết thúc! /no")
	end 
end

function messenger_prize_huangjin()
	Describe(DescLink_YiGuan..": Triều đình muốn nhận thưởng ngươi, cho nên cho ngươi chuẩn bị một bộ trang bị hoàng kim, khi ngươi giết địch lúc đem đạt được gấp đôi kinh nghiệm. Ngươi nghĩ đổi cái đó ?",6, 
        "Hồng ảnh trầm viên vãn túy [100000 điểm]/prize_huangjin_shenyuan", 
        "Hồng ảnh kiếm quải tây phương [70000 điểm]/prize_huangjin_guajian", 
        "Hồng ảnh mục túc tương vong [70000 điểm]/prize_huangjin_muxu", 
        "Hồng ảnh hồng tụ chiêu [50000 điểm]/prize_huangjin_hongxiu", 
        "Trở về/messenger_duihuanprize", 
        "Tạm thời không đổi /no")
end

function messenger_prize_other()
	Describe(DescLink_YiGuan..": Triều đình có rất nhiều nhận thưởng, trước mắt ngươi vật phẩm có thể đổi :",3, 
       "Thần bí đại hồng bao [2000 phút]/prize_other_hongbao", 
       "Trở về/messenger_duihuanprize", 
       "Tạm thời không đổi /no")
end

function prize_other_hongbao()
	if ( nt_getTask(1205) >= 2000 ) then
		local Uworld1205 = nt_getTask(1205) - 2000 
		nt_setTask(1205,Uworld1205)
		AddItem(6,1,402,0,0,0)
		Msg2Player("Ngươi đã đổi 1 thần bí đại hồng bao.")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_huangjin_shenyuan()
	if ( nt_getTask(1205) >= 100000 ) then
		AddGoldItem(0,204)
		local Uworld1205 = nt_getTask(1205) - 100000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt đươc 1 trang bị hoàng kim hồng ảnh.")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_huangjin_guajian()
	if ( nt_getTask(1205) >= 70000 ) then
		AddGoldItem(0,205)
		local Uworld1205 = nt_getTask(1205) - 70000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt đươc 1 trang bị hoàng kim hồng ảnh.")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_huangjin_muxu()
	if ( nt_getTask(1205) >= 70000 ) then
		AddGoldItem(0,206)
		local Uworld1205 = nt_getTask(1205) - 70000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt đươc 1 trang bị hoàng kim hồng ảnh.")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end

function prize_huangjin_hongxiu()
	if ( nt_getTask(1205) >= 50000 ) then
		AddGoldItem(0,207)
		local Uworld1205 = nt_getTask(1205) - 50000
		nt_setTask(1205,Uworld1205)
		Msg2Player("Ngươi đạt đươc 1 trang bị hoàng kim hồng ảnh.")
	else
		Describe(DescLink_YiGuan..": Thật xin lỗi ! Điểm tích lũy không đủ.",1,"Kết thúc! /no")
	end 
end
-------------------------------------------取消信使任务----------------------------------------------------
function messenger_losemytask()
	if ( GetTask(1204) == 0 ) then
		Describe(DescLink_YiGuan..": Ngươi không tiếp nhận nhiệm vụ tín sứ không thể hủy",1,"Kết thúc đối thoại/no")
	else
		Describe(DescLink_YiGuan..": Ngươi muốn hủy nhiệm vụ ",2,"Hủy !/messenger_lostall","Kết thúc đối thoại!/no")
	end
end
--------------------------------------------解释什么是信使任务----------------------------------------------
function messenger_what()
	Describe(DescLink_YiGuan..": Nhiệm vụ tín sứ là trợ giúp triều đình đưa tin cho các thành phố đích dịch quan nhiệm vụ, bởi vì gần nhất tại triều đình xuất hiện phản tặc, cho nên, ở đưa tin đích thời điểm gặp phải không ít nguy hiểm. Không có trí dũng song toàn người cùng với đoàn kết hợp tác tinh thần người đem rất khó hoàn thành nhiệm vụ. Chỉ có đạt tới <color=red> 120 cấp trở lên <color> mới có thể tham gia. Trước mắt ngươi gặp đến như sau cửa khẩu đích trở ngại : <color=red> thiên bảo kho <color>. ? nơi này chút quan bên trong , có vô số giống nhau địch nhân và kỳ quái cơ quan, ngươi cần dùng thông minh cùng trí khôn đi chính xác lựa chọn . ta chỉ có thể chúc ngươi thành công, cố gắng , chiến hữu !!",4, 
       "Giới thiệu cấp bậc bản đồ /messenger_levelmap", 
       "Giới thiệu phong chi kỵ quan/messenger_flyhorse", 
       "Giới thiệu Sơn thần miếu quan tạp /messenger_mountaindeity", 
       "Giới thiệu thiên bảo khố/messenger_storehouse", 
       "Giới thiệu tín sử yêu bài/messenger_orderlevel", 
       "Giới thiệu nhiệm vụ hạn lúc/messenger_limittotask", 
       "Kết thúc đối thoại /no")
end

function messenger_levelmap()
	Describe(DescLink_YiGuan..": Dựa theo cấp bậc người chơi, chúng ta phân chia ba loại bất đồng cường độ đích bản đồ cho ngài. Cấp bậc khu phân là <color=red>60-89 cấp, 90-119 cấp, 120<color> trở lên ba loại. ",2,"Trở về/messenger_what","Kết thúc đối thoại /no")
	--Describe(DescLink_YiGuan..": Trước mắt chỉ có <color=red> 120 cấp trở lên <color> nhiệm vụ trình độ ",2," trở về /messenger_what"," kết thúc đối thoại /no")
end

function messenger_flyhorse()
	Describe(DescLink_YiGuan..": ? phong kỵ quan bên trong, ngươi có thể kế tiếp đến xuất khẩu, như vậy coi như là hoàn thành nhiệm vụ, nhưng là, chỉ tưởng thưởng danh vọng trị giá. ? quan bên trong, chúng ta có một ít đơn giản nhiệm vụ : dọc theo đường đi, ngươi đem thấy rất nhiều quân ta lưu lại ký hiệu, đồng thời có rất nhiều kim quốc gián điệp. Ngươi chỉ cần tiếp xúc 5 cá tọa độ liền có thể đến xuất khẩu tìm bạch dực tướng quân vượt qua kiểm tra. Nhưng là biểu hiện của ngươi đều tại ta cửa phái đi đích điều tra viên trong mắt. Đối với ngươi đích yêu bài thăng cấp rất có lợi . .",2,"Trở về /messenger_what","Kết thúc đối thoại /no")
end

function messenger_mountaindeity()
	Describe(DescLink_YiGuan..": ? miếu sơn thần quan bên trong, ngươi có thể kế tiếp trực tiếp đến đại môn, như vậy coi xong thành nhiệm vụ, nhưng là, chỉ tưởng thưởng danh vọng trị giá. ? quan bên trong, chúng ta có một ít đơn giản nhiệm vụ : ở trong núi xuất hiện thần đao doanh kinh sư phản đồ bọn họ ở trong núi ngăn trở tin/thơ khiến cho. Bọn họ đầu lĩnh gọi là đao yêu . ngươi chỉ cần đánh bại 2 cá đao yêu là có thể đến lớn cửa tìm kia lang khuynh thành vượt qua kiểm tra. Nếu như hoàn thành nhiệm vụ, đối với ngươi thăng cấp rất có trợ giúp.",2,"Trở về/messenger_what","Kết thúc đối thoại /no")
end

function messenger_storehouse()
	Describe(DescLink_YiGuan..": Ngươi sống ngươi đội trưởng nhận thiên bảo kho xông quan nhiệm vụ lúc, hệ thống đem ngẫu nhiên phân phối, đạt được 5 cái số đếm , căn cứ <color-red> dựa theo số đếm trật tự <color> mở ra <color=red> bảo rương <color> liền có thể xông quan. Dĩ nhiên, cần mở ra bảo rương, ngươi muốn đánh bại <color=red> bảo rương bên cạnh thiên bảo kho người bảo vệ boss<color>. <color=red> Ngũ hành phù <color> ở kỳ trân các có bán, mở ra có thể đạt được rút lui kim phù, rút lui mộc phù, rút lui nước phù, rút lui lửa phù , rút lui đất phù, sử dụng sau có thể giúp ngươi dễ dàng đánh bại thiên bảo kho người bảo vệ boss",2," Trở về /messenger_what","Kết thúc đối thoại /no")
end

function messenger_orderlevel()
	Describe(DescLink_YiGuan..": Căn cứ ngươi ở đây quan bên trong đích biểu hiện, chúng ta đem phong cho ngươi một ít quan hàm, ngươi đem đạt được rất nhiều phần thưởng. Trước mắt , yêu bài chia làm tín sứ lệnh - mộc, tín sứ lệnh - đồng, tín sứ lệnh - ngân, tín sứ lệnh - kim cùng với tín sứ lệnh - kim. Đồng thời, ngươi theo như <color=red>F12<color>, nhìn bảng bên trong <color=red> tích lũy <color> tín sứ lệnh cho nhiệm vụ , biết mình chức năng vị trí. Ngươi có thể dùng tích phân đổi thủ tín khiến cho danh hiệu. Sau đó, có thể dùng tín sứ lệnh cho tích điểm đổi lấy lệnh bài. Những thứ này yêu bài đem gia tăng năng lực <color=red> khôi phục <color> ngươi, tác dụng của nó vì <color=red>1 giờ <color>, sử dụng số lần vì <color=red>5 lần <color>.",2,"Trở về /messenger_what","Kết thúc đối thoại /no")
end

function messenger_limittotask()
	Describe(DescLink_YiGuan..": Nhận nhiệm vụ tín sứ, ngươi có lúc đang lúc <color=red>2 giờ <color> để hoàn thành. Mỗi ngày làm nhiệm vụ thời gian là <color=red>2 giờ <color>. Chú ý, khi ở quan bên trong lúc, ngươi bị giết hoặc là tang cửa coi như là <color=red> nhiệm vụ thất bại <color>!",2,"Trở về /messenger_what","Kết thúc đối thoại /no")
end

function messenger_giveplayerexp(playerexp)

	local j =random(1,3)

	if ( j == 1 ) then
		tl_addPlayerExp(playerexp-500000)
	elseif ( j == 2 ) then
		tl_addPlayerExp(playerexp)
	elseif ( j == 3 ) then
		tl_addPlayerExp(playerexp+500000)
	end
	Msg2Player("Bởi vì ngươi làm nhiệm vụ tín sứ biểu hiện hoàn hảo, dịch trạm cho ngươi một kinh nghiệm nhận thưởng!")
	nt_setTask(1224,1)  --设置当天奖励开关为开  
	nt_setTask(1223,0)
end

function messenger_lostall()
	nt_setTask(1201,0)
	nt_setTask(1202,0)
	nt_setTask(1203,0)
	nt_setTask(1204,0)
	nt_setTask(1207,0)
	nt_setTask(1212,0)
	nt_setTask(1213,0)
	nt_setTask(1214,0)
	nt_setTask(1215,0)
	Msg2Player("Bạn bỏ một nhiệm vụ tín sứ thành công")
	WriteLog(format("Account:%s[Name:%s] Từ bỏ nhiệm vụ",
			GetAccount(),
			GetName()
			)
		);
end

function no()
end

function check_daily_task_count()
	local nNormalTaskLimit = 2--一天最兜只允许两次普通任务
	local nIBTaskLimit = 1--一天最兜只允许1次IB任务
	local nTodayCnt = %get_task_daily(1205)
	if nTodayCnt < nNormalTaskLimit then
		return 1--还有普通任务机会
	elseif  nTodayCnt < (nNormalTaskLimit + nIBTaskLimit) then
		local nCountIb = CalcItemCount(-1, 6, 1, 2813, -1)
		if nCountIb >= 1 then
			return 2--可以使用道具报名
		else
			return -1--可以使用道具但是身上没有
		end
	end
	return 0--没有任务机会了
end
