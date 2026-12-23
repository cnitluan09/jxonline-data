-- 文件名　：yirongmishu.lua
-- 创建者　：wangjingjun
-- 内容　　：易容秘术 包含多个面具的礼包类物品
-- 创建时间：2011-07-11 09:36:28

Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\dailogsys\\dailogsay.lua")

local tbMask = 
{
	{szName = "Mặt nạ - Bạch Doanh Doanh", tbProp = {0,11,496,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Bạch thành quận chủ", tbProp = {0,11,497,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Chung Linh Tú ", tbProp = {0,11,498,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Cổ Bách", tbProp = {0,11,499,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Đao song phụng", tbProp = {0,11,500,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Đạo Thanh Chân Nhân", tbProp = {0,11,501,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Diệu Như ", tbProp = {0,11,502,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Đoan Mộc Duệ ", tbProp = {0,11,503,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Đông tử", tbProp = {0,11,504,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Đường Bất Nhiễm", tbProp = {0,11,505,1,0,0}, nExpiredTime = 48*60},	-- 10
	{szName = "Mặt nạ - Đường thần", tbProp = {0,11,506,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Đường Thiên Tâm", tbProp = {0,11,507,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Gia Luật Tị Ly", tbProp = {0,11,508,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Hà Linh Phiêu", tbProp = {0,11,509,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Hà Nhân Ngã ", tbProp = {0,11,510,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Hạ Thành", tbProp = {0,11,511,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Heo trắng", tbProp = {0,11,512,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Hươu đốm", tbProp = {0,11,513,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Huyền Giác Đại Sư ", tbProp = {0,11,514,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Lam linh công tử", tbProp = {0,11,515,1,0,0}, nExpiredTime = 48*60},	-- 20
	{szName = "Mặt nạ - Lam Y Y", tbProp = {0,11,516,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Liễu Phi Yên", tbProp = {0,11,517,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Liễu Thanh Thanh", tbProp = {0,11,518,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Long thập tam gia", tbProp = {0,11,519,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Mạnh Thương Lương", tbProp = {0,11,520,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Mộ Dung Yến", tbProp = {0,11,521,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Nguyệt dao dao", tbProp = {0,11,522,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Phiến Khách", tbProp = {0,11,523,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Tân Niên Hiệp Khách", tbProp = {0,11,524,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Tân Niên Hiệp Nữ ", tbProp = {0,11,525,1,0,0}, nExpiredTime = 48*60},	-- 30
	{szName = "Mặt nạ - Thanh Niên Hải Đường", tbProp = {0,11,526,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Thành Niên Hải Đường", tbProp = {0,11,527,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Thanh Niên Hỏa Nhận", tbProp = {0,11,528,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Thành Niên Hỏa Nhận", tbProp = {0,11,529,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Thanh Niên Kim Phong", tbProp = {0,11,530,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Thành Niên Kim Phong", tbProp = {0,11,531,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Thanh Niên Lôi Kiếm", tbProp = {0,11,532,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Thành Niên Lôi Kiếm", tbProp = {0,11,533,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Thanh Niên Tiếu Sương", tbProp = {0,11,534,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Thành Niên Tiếu Sương", tbProp = {0,11,535,1,0,0}, nExpiredTime = 48*60},	-- 40
	{szName = "Mặt nạ - Thanh Tuyệt Sư Thái", tbProp = {0,11,536,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Thiếu Niên Hải Đường", tbProp = {0,11,537,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Thiếu Niên Hỏa Nhận", tbProp = {0,11,538,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Thiếu Niên Kim Phong", tbProp = {0,11,539,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Thiếu Niên Lôi Kiếm", tbProp = {0,11,540,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Thiếu Niên Tiếu Sương", tbProp = {0,11,541,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Tô Từ Hinh", tbProp = {0,11,542,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Trương Tông Chính", tbProp = {0,11,543,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Tử hiệp", tbProp = {0,11,544,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Tuyền Cơ Tử ", tbProp = {0,11,545,1,0,0}, nExpiredTime = 48*60},		-- 50	
	{szName = "Mặt nạ - Voi Châu á ", tbProp = {0,11,546,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Voi Hoàng Hà ", tbProp = {0,11,547,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Vương Tá ", tbProp = {0,11,548,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Yên Hiểu Trái", tbProp = {0,11,549,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ - Yến triệu", tbProp = {0,11,550,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ Chiếu Nhật Miện", tbProp = {0,11,551,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ Diệu Nhất", tbProp = {0,11,552,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ Đoạn Mộc Ly", tbProp = {0,11,553,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ Đường Hạo", tbProp = {0,11,554,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ hằng nga", tbProp = {0,11,555,1,0,0}, nExpiredTime = 48*60},		-- 60	
	{szName = "Mặt nạ Lăng Tiêu Tử", tbProp = {0,11,556,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ Lệ Chiết Mai", tbProp = {0,11,557,1,0,0}, nExpiredTime = 48*60},
	{szName = "Mặt nạ Xuân Ngưu", tbProp = {0,11,558,1,0,0}, nExpiredTime = 48*60},
}

function showMask(nIndex, nPlayerIndex, nItemIndex)
	local szTitle = "Xin hãy lựa chọn loại mặt nạ mà ngươi muốn"
	local tbOpt = {}
	local nMaskCount = getn(%tbMask)
	local nShowIndex = 0
	local nPerCount = 10
	
	nIndex = max(1, nIndex)
	nIndex = min(nIndex, nMaskCount)
	nShowIndex = nIndex
	
	for i=1,nPerCount do
		if nShowIndex > nMaskCount then
			break
		end
		tinsert(tbOpt, {%tbMask[nShowIndex].szName, queren, {nShowIndex, nPlayerIndex, nItemIndex}})
		nShowIndex = nShowIndex + 1	
	end
	
	tinsert(tbOpt, {"Trang trước", showMask, {nIndex - nPerCount, nPlayerIndex, nItemIndex}})
	if nShowIndex + 1 < nMaskCount then
		tinsert(tbOpt, {"Trang kế ", showMask, {nShowIndex, nPlayerIndex, nItemIndex}})
	end
	tinsert(tbOpt, {"Rời khỏi", cancel})
	
	CreateNewSayEx(szTitle, tbOpt)
end

function queren(nIndex, nPlayerIndex, nItemIndex)
	local nWidth = 1
	local nHeight = 1
	local nCount = 1
	if CountFreeRoomByWH(nWidth, nHeight, nCount) < nCount then
		Say(format("Để bảo đảm tài sản của đại hiệp, xin hãy để trống %d %dx%d hành trang", nCount, nWidth, nHeight))
		return 
	end
	
	if CallPlayerFunction(nPlayerIndex, IsMyItem, nItemIndex) ~= 1 then
		return 
	end
	if CallPlayerFunction(nPlayerIndex, RemoveItemByIndex, nItemIndex) ~= 1 then
		WriteLog("Hủy bỏ Dị Dung Bí Thuật thất bại")
		return 
	end
	-- 赠送选定的面具
	CallPlayerFunction(nPlayerIndex, tbAwardTemplet.GiveAwardByList, tbAwardTemplet, %tbMask[nIndex], "Sử dụng Dị Dung Bí Thuật", 1)
end

function main(nItemIndex)
	showMask(1, PlayerIndex, nItemIndex)
	return 1
end