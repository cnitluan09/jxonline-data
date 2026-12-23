Include ("\\script\\event\\eventhead.lua")
TSK_REVIVAL_AWARD = 2306
TSK_REVIVAL_Nmsg = 2307
function onRevival_Player()
	local tbOpp = {"<#> Tìm hiểu hoạt động giang hồ /OnHelp_Revival", "<#> Ta chỉ đến chơi thôi/OnCancel"}
	if (GetTask(TSK_REVIVAL_AWARD) > 0) then
		tinsert(tbOpp, 1, "<#> Nhận quà hoạt động giang hồ /revival_want2takegift")
	end
	Say("<#> Độc Cô minh chủ muốn tri ân các hiệp khách giang hồ, đã chuẩn bị nhiều tặng phẩm nhờ ta đi tặng. Nội dung chi tiết có thể xem trên trang chủ <color=yellow>www.volam.com.vn<color>.", getn(tbOpp), tbOpp)
end

function revival_want2takegift()
	if (GetTask(TSK_REVIVAL_AWARD) == 1) then
		Say("<#> Độc Cô minh chủ muốn tặng ngươi <color=yellow>tăng đôi điểm kinh nghiệm trong 48 giờ<color>, nhận bây giờ chứ?",2, "Đúng, Ta muốn lấy./revival_sure2takegift", "Chưa nhận! Sẽ quay lại sau!/OnCancel")
	elseif (GetTask(TSK_REVIVAL_AWARD) == 2) then
		Say("<#> Độc Cô minh chủ đã chuẩn bị cho ngươi <color=yellow>một thần bí hồng bao, 200 vạn kinh nghiệm, nhân đôi điểm kinh nghiệm trong 48 giờ<color>, nhận bây giờ chứ?",2, "Đúng, Ta muốn lấy./revival_sure2takegift", "Chưa nhận! Sẽ quay lại sau!/OnCancel")
	elseif (GetTask(TSK_REVIVAL_AWARD) == 3) then
		Say("<#> Độc Cô minh chủ đã chuẩn bị cho ngươi <color=yellow>một mảnh trang bị Hoàng Kim, 500 vạn kinh nghiệm, nhân đôi điểm kinh nghiệm trong 48<color>, nhận bây giờ chứ?",2, "Đúng, Ta muốn lấy./revival_sure2takegift", "Chưa nhận! Sẽ quay lại sau!/OnCancel")
	else
		print("task error!! revival_player event")
	end
end

function revival_sure2takegift()
	if (GetTask(TSK_REVIVAL_AWARD) == 1) then
		SetTask(TSK_REVIVAL_AWARD, 0)
		AddSkillState(440, 1, 1, 48 * 60 * 60 * 18)
	elseif (GetTask(TSK_REVIVAL_AWARD) == 2) then
		SetTask(TSK_REVIVAL_AWARD, 0)
		AddSkillState(440, 1, 1, 48 * 60 * 60 * 18)
		AddItem(6,1,402,1,0,0,0)	--神秘大红包
		AddOwnExp(2000000)
	elseif (GetTask(TSK_REVIVAL_AWARD) == 3) then
		SetTask(TSK_REVIVAL_AWARD, 0)
		AddSkillState(440, 1, 1, 48 * 60 * 60 * 18)
		AddEventItem(random(540, 942))	--黄金碎片
		AddOwnExp(5000000)
	end
	Say("<#> Quà của ngươi hãy cất kỹ, xin tiếp tục tìm hiểu các hoạt động khác trên trang chủ!", 0)
end

function OnHelp_Revival()
	revival_onhelp_1()
end
function revival_onhelp_1()
	Say("<#> Đẳng cấp người chơi dưới cấp 80, một tuần không lên mạng, sau khi lên mạng đến Võ lâm minh chủ nhận quà tăng đôi điểm kinh nghiệm trong 48 giờ.", 2, "Trang kế /revival_onhelp_2", "Hiểu rồi/OnCancel")
end
function revival_onhelp_2()
	Say("<#> Đẳng cấp người chơi từ 80~120, một tháng không lên mạng, sau khi lên mạng có thể đến Võ lâm minh chủ nhận một thần bí hồng bao, 200 vạn kinh nghiệm, nhân đôi kinh nghiệm trong 48 giờ.", 2,"Trang kế /revival_onhelp_3", "Hiểu rồi/OnCancel")
end
function revival_onhelp_3()
	Say("<#> Đẳng cấp người chơi trên 120 cấp, trong một tháng không lên mạng, sau khi lên mạng có thể đến Võ lâm minh chủ nhận quà tặng ngẫu nhiên một mảnh trang bị Hoàng Kim, 500 vạn kinh nghiệm, nhân đôi điểm kinh nghiệm trong 48 giờ.",1, "Hiểu rồi/OnCancel")
end

function revival_login()
	local nday = tonumber(date("%d"))
	local pre_login_day = GetByte(GetTask(1075), 2)
	if (nday ~= pre_login_day) then
		SetTask(TSK_REVIVAL_Nmsg, 0)
	end
	if (GetTask(TSK_REVIVAL_Nmsg) > 3) then
		return
	end
	SetTask(TSK_REVIVAL_Nmsg, GetTask(TSK_REVIVAL_Nmsg) + 1)
	
	if (GetTask(TSK_REVIVAL_AWARD) == 1) then
		Msg2Player("Độc Cô minh chủ muốn tri ân các hiệp khách giang hồ, tặng <color=yellow>tăng đôi điểm kinh nghiệm trong 8 giờ<color>. Xin nhanh chóng tại<color=yellow>Lễ Quan<color> để nhận!")
	elseif (GetTask(TSK_REVIVAL_AWARD) == 2) then
		Msg2Player("Độc Cô minh chủ muốn tri ân các hiệp khách giang hồ, tặng <color=yellow>một thần bí hồng bao, 200 vạn kinh nghiệm, nhân đôi kinh nghiệm trong 48 giờ<color>. Xinh nhanh chóng đến <color=yellow>Lễ Quan<color> để nhận!")
	elseif (GetTask(TSK_REVIVAL_AWARD) == 3) then
		Msg2Player("Độc Cô minh chủ muốn tri ân các hiệp khách giang hồ, tặng <color=yellow>một mảnh trang bị Hoàng Kim, 500 vạn kinh nghiệm, tăng đôi điểm kinh nghiệm trong 48 giờ<color>. Xin nhanh chóng tại<color=yellow>Lễ Quan<color> để nhận!")
	end
end

function revival_player(key)
	if REVIVAL_PLAYER then
		if (key >= 7 and GetLevel() < 80) then
			SetTask(TSK_REVIVAL_AWARD, 1)
		elseif (key >= 30 and GetLevel() >= 80 and GetLevel() <= 120) then
			SetTask(TSK_REVIVAL_AWARD, 2)
		elseif (key >= 30 and GetLevel() > 120) then
			SetTask(TSK_REVIVAL_AWARD, 3)
		end
	else
		SetTask(TSK_REVIVAL_AWARD, 0)
	end
end
function OnCancel()
end

if REVIVAL_PLAYER then
	if login_add then login_add(revival_login, 2) end
end
