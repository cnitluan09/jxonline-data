Include("\\script\\event\\funv_jieri\\200903\\class.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\missions\\basemission\\lib.lua")

Include("\\script\\lib\\string.lua")
local tbExpAward = 
{
	--[nSex] = {nExp = nExp}
	[0] = {nExp = 2000000},
	[1] = {nExp = 3000000},
	
}


local tbBless = 
{
	"Nụ cười thân thương, trong vắt, thơ ngây luôn giữ mãi trên môi",
	"Luôn luôn vui vẻ và hạnh phúc",
	"Luôn gặp nhiều may mắn và hạnh phúc",
	"Đã đẹp, ngày càng đẹp hơn, khiến hoa phải ghen, trăng phải thẹn",
	"Những điều tốt đẹp luôn đi kề bên",
	"Luôn luôn mạnh mẽ, tự tin trong cuộc sống",
	"Con đường đi luôn tươi thắm như được rải đầy hoa hồng",
	"Dễ dàng vượt qua những khó khăn trong cuộc sống",
	"Thời gian sẽ không làm phai mờ nhan sắc",
	"Luôn cảm thấy vui vẻ và thoải mái",
	"Luôn giữ vững niềm tin vào cuộc sống",
	"Luôn mãi xinh đẹp, dịu dàng như cô Tấm",
	"Luôn mãi đẹp như đồng cỏ với ngàn hoa khoe sắc",
	"Luôn được sống trong tình cảm của bạn bè và những người thân yêu",
	"Vững tin và thành công trong sự nghiệp",
	"Mãi luôn đẹp dịu dàng và đầy quyến rũ",
	"Luôn đứng lên mỗi khi vấp ngã, đầy đủ dũng khí vượt qua gian khó",
	"Một ngày 8-3 thật vui và nhiều ý nghĩa",
	"Sớm tìm được chỗ dựa để luôn vững bước trong đường đời",
	"Cả gia đình luôn luôn vui vẻ, hạnh phúc, khỏe mạnh",
}
local _AddRoseCardExp = function (nItemIndex)
	local nSex = GetSex()
	if tbFunv0903.tbTask:CheckExpFromRose() ~= 1 then
		Msg2Player(format("Mỗi nhân vật chỉ nhận được tối đa %u kinh nghiệm từ thiệp hoa hồng", tbFunv0903.tbTask.nMaxExpFromRose))	
	else
		local tbExp = %tbExpAward[nSex]
		tbAwardTemplet:GiveAwardByList(tbExp, "use "..GetItemName(nItemIndex))
		tbFunv0903.tbTask:AddCurExpFromRose(tbExp.nExp)
	end
	
end

function main(nItemIndex)
	
	if GetItemParam(nItemIndex, 1) ~= 0 and GetItemParam(nItemIndex, 1) <= tonumber(GetLocalDate("%Y%m%d")) then
		Talk(1,"", "Vật phẩm này đã hết hạn")
		return 0
	end
	
	local nTeamSize = GetTeamSize()
	if GetSex() ~= 0 then
		Talk(1, "", "Vật phẩm này chỉ có nhân vật nam mới sử dụng được")
		return 1
	end
	if nTeamSize ~= 2 then
		Talk(1, "", "Phải tổ đội 2 người 1 nam 1 nữ mới sử dụng được.")
		return 1
	end
	local nSexFlag = 0
	local szName_Male = GetName()
	local szName_Female = ""
	for i=1, nTeamSize do
		local nPlayerIndex = GetTeamMember(i)
		local nSex = doFunByPlayer(nPlayerIndex, GetSex)
		local szName = doFunByPlayer(nPlayerIndex, GetName)
		local bRet, szFailMsg = doFunByPlayer(nPlayerIndex, tbFunv0903.IsPlayerEligible, tbFunv0903)
		if bRet ~= 1 then
			local szMsg = format("<color=yellow>%s<color>%s",szName, szFailMsg)
			Msg2Team(szMsg)
			Talk(1, "", szMsg)
			
			return 1
		end
		
		nSexFlag = nSexFlag + nSex
		if szName ~= szName_Male then
			szName_Female = szName
		end
	end
	
	if nSexFlag ~= 1 then --2人组队的情况下，同性别相加必定为0+0=0或者1+1=2，异型为0+1=1
		Talk(1, "", "Phải tổ đội 2 người 1 nam 1 nữ mới sử dụng được.")
		return 1
	end
	local nColor = toColor(random(0,255), random(0,255), random(0,255)) 
	local szBless = format("<color=%s>%s<color>", tostring(nColor), %tbBless[random(1, getn(%tbBless))])
	local szMsg = format("<color=yellows>%s<color>Chúc<color=yellows>%s<color>: %s", szName_Male, szName_Female, szBless)
	AddGlobalNews(szMsg)
	Msg2SubWorld(szMsg)
	for i=1, nTeamSize do
		local nPlayerIndex = GetTeamMember(i)
		doFunByPlayer(nPlayerIndex, %_AddRoseCardExp, nItemIndex)
	end
	
	
	
	
	
end