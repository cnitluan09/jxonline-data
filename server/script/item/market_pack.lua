-- 奇珍阁打包物品
-- Last edited by Giangleloi WwW.ClbGamesVN.Com

Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\task\\system\\task_string.lua");
IncludeLib("ITEM")
function main(nItemIndex)
	local G,D,P,nLevel = GetItemProp(nItemIndex);
	local nExPiredTime = ITEM_GetExpiredTime(nItemIndex);
	local nLeftTime = nExPiredTime - GetCurServerTime();
	if nExPiredTime ~= 0 and nLeftTime <= 60 then
		Msg2Player("Vật phẩm đã hết hạn sử dụng!")
		return 0;
	end
	nLeftTime = floor((nLeftTime)/60);
	if (G ~= 6) then
		return 1;
	end
	if CalcFreeItemCellCount() < 6 then
		CreateTaskSay({"Cần ít nhất 6 ô trống mới có thể nhận vật phẩm",  "Để ta sắp xếp lại./Cancel",});
		return 1;
	end
	-- 岳王剑
	if P == 2340 then -- Nhạc Vương Kiếm lễ bao
		local tbAwardItem = {tbProp={4,195,1,1,0,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return 0;
	end	
	-- 血战令旗
	if P == 2401 then -- Huyết Chiến Lệnh Kỳ Lễ Hộp
		local tbAwardItem = {tbProp={6,1,2212,1,0,0},nExpiredTime=nLeftTime,}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return 0;
	end	
	-- 杀手锏 节日礼服
	if P == 2335 or P == 2336 or P == 2337 or P == 2338 or P == 2339 then -- Thanh Tuyệt Y lễ hộp, Băng Tinh Quần lễ hộp, Kinh Thiên Giáp lễ hộp, Khấp Địa Quần lễ hộp, Sát Thủ Giản lễ hộp
		SelectSeries(P)
		return 1;
	end
	-- 奔宵
	if P == 2328 then -- Mã bài - Xích thố
		local tbAwardItem = {tbProp={0,10,5,2,5,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return 0;
	end
	if P == 2329 then -- Mã bài - Đích Lô
		local tbAwardItem = {tbProp={0,10,5,4,5,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return 0;
	end
	if P == 2330 then -- Mã bài - Tuyệt ảnh
		local tbAwardItem = {tbProp={0,10,5,8,5,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return 0;
	end
	if P == 2331 then -- Mã bài - Ô Vân Đạp Tuyết
		local tbAwardItem = {tbProp={0,10,5,6,5,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return 0;
	end
	if P == 2332 then -- Mã bài - Chiếu Dạ Ngọc Sư Tử
		local tbAwardItem = {tbProp={0,10,5,10,5,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return 0;
	end
	if P == 2333 then -- Mã bài - Bôn Tiêu
		local tbAwardItem = {tbProp={0,10,6,10,5,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return 0;
	end
	if P == 2334 then -- Mã bài - Phiên Vũ
		local tbAwardItem = {tbProp={0,10,7,10,5,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return 0;
	end
	-- 飞云
	if P == 2396 then -- Mã bài - Phi Vân
		local tbAwardItem = {tbProp={0,10,8,10,5,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return 0;
	end
	if P == 3416 then -- Mã Bài - Xich long cau
		local tbAwardItem = {tbProp={0,10,15,10,5,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return 0;
	end
	if P == 3483 or P == 4064 then -- Mã Bài - Siêu Quang
		local tbAwardItem = {tbProp={0,10,13,10,5,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return 0;
	end
end
-- 选择五行
function SelectSeries(nP)
	local tbTaskSay = {"<dec>Vui lòng chọn thuộc tính:",
						format("Kim/#GetSeries(%d, %d)", nP, 0),
						format("Mộc/#GetSeries(%d, %d)", nP, 1),
						format("Thủy/#GetSeries(%d, %d)", nP, 2),
						format("Hỏa/#GetSeries(%d, %d)", nP, 3),
						format("Thổ/#GetSeries(%d, %d)", nP, 4),
					  };
	CreateTaskSay(tbTaskSay);
end

function GetSeries(nP, nSeries)
	if ConsumeItem(3, 1, 6, 1, nP, -1) ~= 1 then
		Msg2Player("Khấu trừ vật phẩm thất bại.")
		return
	end
	-- 清绝衣
	if nP == 2335 then -- Thanh Tuyệt Y lễ hộp
		local tbAwardItem = {tbProp={0,2,28,3,nSeries,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return
	end	
	-- 冰晶裙
	if nP == 2336 then -- Băng Tinh Quần lễ hộp
		local tbAwardItem = {tbProp={0,2,28,6,nSeries,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return
	end	
		
	-- 惊天甲
	if nP == 2337 then -- Kinh Thiên Giáp lễ hộp
		local tbAwardItem = {tbProp={0,2,28,2,nSeries,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return
	end	
		
	-- 泣地裙
	if nP == 2338 then -- Khấp Địa Quần lễ hộp
		local tbAwardItem = {tbProp={0,2,28,5,nSeries,0}}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return
	end	
		
	-- 杀手锏
	if nP == 2339 then -- Sát Thủ Giản lễ hộp
		local tbAwardItem = {tbProp={6,1,400,90,nSeries,0}, nCount = 1}
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận được vật phẩm!");
		return
	end	
end
