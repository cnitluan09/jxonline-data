--Include("\\script\\global\\lbadmin.lua")
-------------------------------------------------Script*By* ThongHOnPro-----------------------------------------
IncludeLib("LEAGUE");
Include("\\script\\global\\skills_table.lua")
Include("\\script\\task\\lv120skill\\head.lua")
-- [stripped post-SHXT] Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\misc\\daiyitoushi\\toushi_function.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\global\\translife.lua")
function main()
dofile("script/ff/langtu_chuyenphai.lua")
ChuyenPhai()
end

function myplayersex()
	if GetSex() == 1 then 
		return "Nữ hiệp";
	else
		return "Đại hiệp";
	end
	--      "..myplayersex().."
end

function ChuyenPhai()
	local tbDialog = 
{ 
"<dec><npc> Các hạ muốn chuyển phái ..!", 
" Giao nộp tín vật chuyển phái/toushiApplyMenPaiXinWu", 
--" Giao nộp tín vật môn phái cho Chưởng Môn/nop_tinvat", 
" Đái nghệ đầu sư gia nhập môn phái/chon_phai", 
--" Fix skill 150 -Hoa Sơn ko chuyển được phái khác /chuyen_hoason_fix",
" Kết thúc đối thoại /thonghonafk", 
} 
CreateTaskSay(tbDialog) 
end

function nop_tinvat()
	if GetCurCamp() == 0 then
		Talk(1, "", "<color=green>"..myplayersex().."<color> vẫn chưa gia nhập môn phái ?")
	else if GetLastFactionNumber() == 0 then  ------thieu lam
		local tbDialog = 
			{	"<dec><npc> "..myplayersex().." muốn chuyển phái phải giao nộp cho ta <color=red>Tín Vật Môn Phái<color> ..!", 
				" Giao nộp tín vật Thiếu Lâm/#daiyitoushi_main(0)", 
				" Ta quên mang theo rồi, lần sau nhé /thonghonafk", 
			} 
			CreateTaskSay(tbDialog)
	else if GetLastFactionNumber() == 1 then --------thien vuong vuong
			local tbDialog = 
			{	"<dec><npc> "..myplayersex().." muốn chuyển phái phải giao nộp cho ta <color=red>Tín Vật Môn Phái<color> ..!", 
				" Giao nộp tín vật Thiên Vương/#daiyitoushi_main(1)", 
				" Ta quên mang theo rồi, lần sau nhé /thonghonafk", 
			} 
			CreateTaskSay(tbDialog) 
	else if GetLastFactionNumber() == 2 then ---------duong mon
		local tbDialog = 
			{	"<dec><npc> "..myplayersex().." muốn chuyển phái phải giao nộp cho ta <color=red>Tín Vật Môn Phái<color> ..!", 
				" Giao nộp tín vật Đường Môn/#daiyitoushi_main(2)", 
				" Ta quên mang theo rồi, lần sau nhé /thonghonafk", 
			} 
			CreateTaskSay(tbDialog)
	else if GetLastFactionNumber() == 3 then  ----------ngu doc
		local tbDialog = 
			{	"<dec><npc> "..myplayersex().." muốn chuyển phái phải giao nộp cho ta <color=red>Tín Vật Môn Phái<color> ..!", 
				" Giao nộp tín vật Ngũ Độc/#daiyitoushi_main(3)", 
				" Ta quên mang theo rồi, lần sau nhé /thonghonafk", 
			} 
			CreateTaskSay(tbDialog)
	else if GetLastFactionNumber == 4 then  -------nga my		
	--else if GetFaction() == "emei" then  ----nga my
		local tbDialog = 
			{	"<dec><npc> "..myplayersex().." muốn chuyển phái phải giao nộp cho ta <color=red>Tín Vật Môn Phái<color> ..!", 
				" Giao nộp tín vật Nga my/#daiyitoushi_main(4)", 
				" Ta quên mang theo rồi, lần sau nhé /thonghonafk", 
			} 
			CreateTaskSay(tbDialog)
	else if GetLastFactionNumber == 5 then  -------thuy yen
		local tbDialog = 
			{	"<dec><npc> "..myplayersex().." muốn chuyển phái phải giao nộp cho ta <color=red>Tín Vật Môn Phái<color> ..!", 
				" Giao nộp tín vật Thúy Yên/#daiyitoushi_main(5)", 
				" Ta quên mang theo rồi, lần sau nhé /thonghonafk", 
			} 
			CreateTaskSay(tbDialog)
	elseif GetFaction() == "cuiyan" then -----thuy yen
					local tbDialog = 
			{	"<dec><npc> "..myplayersex().." muốn chuyển phái phải giao nộp cho ta <color=red>Tín Vật Môn Phái<color> ..!", 
				" Giao nộp tín vật Thúy Yên/#daiyitoushi_main(5)", 
				" Ta quên mang theo rồi, lần sau nhé /thonghonafk", 
			} 
			CreateTaskSay(tbDialog)
	else if GetLastFactionNumber() == 6 then -----gaibang
		local tbDialog = 
			{	"<dec><npc> "..myplayersex().." muốn chuyển phái phải giao nộp cho ta <color=red>Tín Vật Môn Phái<color> ..!", 
				" Giao nộp tín vật Cái Bang/#daiyitoushi_main(6)", 
				" Ta quên mang theo rồi, lần sau nhé /thonghonafk", 
			} 
			CreateTaskSay(tbDialog)
	else if GetLastFactionNumber() == 7 then -----thien nhan
		local tbDialog = 
			{	"<dec><npc> "..myplayersex().." muốn chuyển phái phải giao nộp cho ta <color=red>Tín Vật Môn Phái<color> ..!", 
				" Giao nộp tín vật Thiên Nhẫn/#daiyitoushi_main(7)", 
				" Ta quên mang theo rồi, lần sau nhé /thonghonafk", 
			} 
			CreateTaskSay(tbDialog)
	else if GetLastFactionNumber() == 8 then -------vo dang
		local tbDialog = 
			{	"<dec><npc> "..myplayersex().." muốn chuyển phái phải giao nộp cho ta <color=red>Tín Vật Môn Phái<color> ..!", 
				" Giao nộp tín vật Võ Đang/#daiyitoushi_main(8)", 
				" Ta quên mang theo rồi, lần sau nhé /thonghonafk", 
			} 
			CreateTaskSay(tbDialog)	
	else if GetLastFactionNumber() == 9 then ------con luon
		local tbDialog = 
			{	"<dec><npc> "..myplayersex().." muốn chuyển phái phải giao nộp cho ta <color=red>Tín Vật Môn Phái<color> ..!", 
				" Giao nộp tín vật Côn Lôn/#daiyitoushi_main(9)", 
				" Ta quên mang theo rồi, lần sau nhé /thonghonafk", 
			} 
			CreateTaskSay(tbDialog)
	else if GetLastFactionNumber() == 10 then ------hoa son
		local tbDialog = 
			{	"<dec><npc> "..myplayersex().." muốn chuyển phái phải giao nộp cho ta <color=red>Tín Vật Môn Phái<color> ..!", 
				" Giao nộp tín vật Hoa Sơn /#daiyitoushi_main(10)", 
				" Ta quên mang theo rồi, lần sau nhé /thonghonafk", 
			} 
			CreateTaskSay(tbDialog)
	else if GetFaction() == "emei" then  ----nga my
		local tbDialog = 
			{	"<dec><npc> "..myplayersex().." muốn chuyển phái phải giao nộp cho ta <color=red>Tín Vật Môn Phái<color> ..!", 
				" Giao nộp tín vật Nga my/#daiyitoushi_main(4)", 
				" Ta quên mang theo rồi, lần sau nhé /thonghonafk", 
			} 
			CreateTaskSay(tbDialog)
		else  ----nga my
		local tbDialog = 
			{	"<dec><npc> "..myplayersex().." muốn chuyển phái phải giao nộp cho ta <color=red>Tín Vật Môn Phái<color> ..!", 
				" Giao nộp tín vật Nga my/#daiyitoushi_main(4)", 
				" Ta quên mang theo rồi, lần sau nhé /thonghonafk", 
			} 
			CreateTaskSay(tbDialog)		
end
end
end
end
end
end
end
end
end
end
end
end
end
end

function chon_phai()
	local tbDialog = 
{ 
"<dec><npc> Bạn muốn chuyển sang phái nào?", 
" Thiếu Lâm/#daiyitoushi_main(0)",
" Thiên Vương/#daiyitoushi_main(1)",
" Đường Môn/#daiyitoushi_main(2)",
" Ngũ Độc/#daiyitoushi_main(3)",
" Nga Mi/#daiyitoushi_main(4)",
" Thúy yên/#daiyitoushi_main(5)",
" Cái Bang/#daiyitoushi_main(6)",
" Thiên Nhẫn/#daiyitoushi_main(7)",
" Võ Đang/#daiyitoushi_main(8)",
" Côn Lôn/#daiyitoushi_main(9)",
--" Hoa Sơn/#daiyitoushi_main(10)",
--" Hoa Sơn + Nga My/#daiyitoushi_main(10)",
--" Hoa Sơn + thêm 1 cơ hội chuyển phái/chuyen_hs",
" Kết thúc đối thoại /thonghonafk", 
} 
CreateTaskSay(tbDialog) 
end

function chuyen_hoason_fix()
if GetFaction() == "huashan" then 
Talk(2,""," Ta cho phép người xuống núi tìm con đường võ học mới..! Khi nào muốn làm <color=yellow>Lệnh Hồ Xung<color> thì quay lại gặp ta..!")
return end
if GetLastFactionNumber() == 10 then
	SetFaction("huashan") 
	SetTask(11,10*256)	--mac dinh		
	SetCamp(3)
	SetCurCamp(3)
	SetLastFactionNumber(10)
	SetRank(89)
	for i=1,1122 do
		DelMagic(i,0)
	end
	add_hs(150)
	AddMagic(1368,20) --Skill Hoa son --------Doc Co Cuu Kiem
	SetSex(0) ---nu 1
	KickOutSelf()
return end
Talk(2,""," Nhìn ngươi có vẻ lắm la lắm lút..! Có thể xác định rõ người không phải<color=yellow> Lệnh Hồ Xung<color> rồi..!")
end

function chuyen_hs()
local nFlag	= GetTask(TSK_TOUSHI_FLAG);
if (nFlag == 0) then	
	local tbDialog = 
	{ 
		"<dec><npc> Trước tiên phải giao nộp tín vật môn phái?", 
		" Giao Nộp Tín Vật Môn Phái/#daiyitoushi_main(10)",
		" Kết thúc đối thoại /thonghonafk", 
	} 
	CreateTaskSay(tbDialog)
elseif (nFlag == 1) then
	local tbDialog = 
	{ 
		"<dec><npc> <dec><npc>Thiên hạ đại loạn như  ngày hôm nay, các đại môn phái trong võ lâm ai cũng chỉ biết lo cho cái lợi của mình, tùy theo chiến sự mà bế quan,  trung nhân võ lâm thì bị tổn thất hơn quá nửa. Vị kế võ lâm hương hỏa, trùng tân chấn hưng võ lâm. Tôn mệnh võ lâm minh chủ, kể từ hôm nay các đại môn phái xóa bỏ các quy tắc, mở rộng môn quy, cho phép các đệ tử gia nhập các môn phái khác, để cùng nhau ấn chứng võ học, sáng lập ra những tuyệt học võ công mới lạ, trung hưng ngã võ lâm.", 
		" Gia Nhập Phái Hoa Sơn/chuyen_hsz",
		" Kết thúc đối thoại /thonghonafk", 
	}
	CreateTaskSay(tbDialog)
	elseif (nFlag == 2 and GetLastFactionNumber() == 10) then
	local tbDialog = 
	{ 
		"<dec><npc> <dec><npc>Nếu như ngươi đã muốn gia nhập bổn phải, sau này phải chuyên tâm mà khổ luyện, sớm có ngày ngộ ra được tuyệt kỹ võ học", 
		" Kết thúc đối thoại /thonghonafk", 
	}
	else
	local tbDialog = 
	{ 
		"<dec><npc>Xem ra, vị <sex> này mang gánh nặng trên vai trùng tân chấn hưng võ lâm.", 
		" Kết thúc đối thoại /thonghonafk", 
	}
	end	
end

function chuyen_hszzzzzzzzzz()
--if GetFaction() == "huashan" then 
if GetLastFactionNumber() == 10 then
Talk(2,""," Ta cho phép người xuống núi tìm con đường võ học mới..! Khi nào muốn làm <color=yellow>Lệnh Hồ Xung<color> thì quay lại gặp ta..!")
--Msg2Player(""..GetName().." <color=yellow>đã nhận thành công Skill Phổ Độ Chúng Sinh MaxSpeed !!!")
return end
--Talk(2,""," Muốn gia nhập môn phái..! Trưởng môn của người đã đồng ý chưa?")
--return end
	SetTask(11,10*256)	--mac dinh			-- 直接入门
	SetFaction("huashan")       			--玩家加入门派
	SetCamp(3)
	SetCurCamp(3)
	SetLastFactionNumber(10)
	SetRank(89)
	Msg2Player("Chúc mừng bạn gia nhập thành công Hoa Sơn Phái!")
	Msg2Faction("huashan",GetName().."Đã gia nhập Hoa Sơn phái, từ hôm nay mong các sư huynh chiếu cố.!",GetName())
	--Ms2Global("huashan",GetName().."Đã gia nhập Hoa Sơn Phái , các sư Huynh, sư Tỷ cùng nâng chén chúc mừng nào!",GetName())	
	for i=1,5000 do
	DelMagic(i)
	end
	add_hs(150)
	AddMagic(1368,20) --Skill Hoa son --------Doc Co Cuu Kiem
	--SetTask(TSK_TOUSHI_FLAG,GetTask(TSK_TOUSHI_FLAG)+1)
local n_solan = ST_GetTransLifeCount();
if n_solan < 1 then
	--AddMagicPoint(50)
	KickOutSelf()
elseif 	n_solan >= 1 then
	AddMagicPoint(100)
	KickOutSelf()
end
end

function ChuyenPhaix()
	 Talk(3,"nop_tinvat",
			"<color=pink>Chuyển Phái:<color>\nBước 1: Mua Tín Vật Môn Phái Tại Kỳ Trân Các giá <color=green>300 xu <color>\nBước 2: Về gặp Trưởng Môn <color=yellow> Môn Phái <color> của bạn...! ",
			"\nBước 3: Giao nộp Tín Vật Môn Phái \nBước 4: Sau khi giao nộp Tín Vật Môn Phái xong trở về gặp Trưởng Môn <bclr=blue> Môn phái cần gia nhập <bclr>", 
			"Nhận skill 150x và 180x tại <color=green>Lệnh Bài Tân Thủ <color>\n <color=yellow>Lưu ý:<color> <color=red>Hoa Sơn không thể chuyển phái..!")
end

