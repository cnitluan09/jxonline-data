if (not __JOURNEYER_OFFICER_FESTIVAL2006_H__) then

__JOURNEYER_OFFICER_FESTIVAL2006_H__ = 1;
Include([[\script\missions\springfestival\festival_head.lua]]);
    
function festival2006()
	Say(FESTIVAL06_NPCNAME.."Gần đây Quái thú xuất hiện khắp nơi, loại Quái thú này thường hay nhập lên một người khác, biến họ thành quái vật đi hại người. Phải có <color=yellow>pháo<color> mới có thể đuổi chúng đi. Người của Quan phủ đang ráo riết truy tìm Quái thú, ta thấy ngươi là người học võ, có thể giúp đỡ không?", 5,
	"Không thành vấn đề!/festival06_wantjoin",
	"Ta đã đuổi được Quái thú chạy rồi!/festival06_award",
	"Liên quan đến hoạt động đánh Quái thú /festival06_knowabout",
	"Hỏi thăm tin tức./main_former",
	"Dạo này ta bận quá, tìm người khác đi!/festival06_Cancal");
end;
    
    function festival06_wantjoin()
        Say(FESTIVAL06_NPCNAME.."Ngươi đã đồng ý thì hay quá, nhưng cần chú ý khi Quái thú xuất hiện đừng để chúng bắt lũ trẻ đi!", 2,
		"Hiểu rồi! Mau dẫn ta đến chỗ Quái thú!/festival_joingame",
		"Đợi một lát! Ta phải chuẩn bị./festival06_Cancal");
    end;
    
function festival06_award()
	local nGetCount = GetTask(TK_FE_COUNT_ONETIME);
	local nRank = GetTask(TK_FE_RANK);
	if (nGetCount <= 0 or nRank <= 0) then
		Say(FESTIVAL06_NPCNAME.."Hình như ngươi chưa đánh Quái thú thì phải, thám tử của ta đang theo dõi đó! Muốn lãnh thưởng thì mau đi đánh Quái thú đi!", 1, "Kết thúc đối thoại./festival06_Cancal");
	return end;

	festival06_addaward();

	if (GetTask(TK_FE_GROUPID) > FE_SMALLMAPCOUNT) then
		Say(FESTIVAL06_NPCNAME.."Nguy hiểm quá! Ngươi mới bị Quái thú nhập vào, may mà mọi người hơp sức lại đuổi Quái thú đi rồi! Để đáp tạ lòng dũng cảm của ngươi, ta có chút lòng thành xin nhận cho!", 1, "Nhận lấy lễ vật./festival06_Cancal");
	else
		Say(FESTIVAL06_NPCNAME.."Ta đã nghe thám tử hồi báo, ngươi làm tốt lắm đã sử dụng pháo đuổi chúng đi "..nGetCount.." lần, đánh trúng Quái thú "..nRank..", đây là thù lao! Xin nhận lấy!", 1, "Nhận lấy lễ vật./festival06_Cancal");
	end;
end;
    
function festival06_knowabout()
	Say(FESTIVAL06_NPCNAME.."Hoạt động đánh Quái thú mỗi trận là <color=yellow>15<color>phút. Trong đó <color=yellow>5<color> phút chuẩn bị, sau khi báo danh bạn được đưa đến nơi chuẩn bị. Khi hoạt động bắt đầu bạn được chuyển đến chỗ Quái thú xuất hiện, sau <color=yellow>15<color> giây sẽ có từ 1~ 2 người chơi bị Quái thú nhập hồn. Lúc này người bị nhập hồn phải lập tức đi bắt <color=yellow>những đứa bé đi lạc<color>", 2,
	"Trang kế /festival06_next", 
	"Kết thúc đối thoại./festival06_Cancal");
end;
    
function festival06_next()
	Say(FESTIVAL06_NPCNAME.."Những người khác phải sử dụng '<color=yellow>pháo<color>' để đuổi đám Quái thú đi, đồng thời phải ngăn chặn đám Quái thú bắt lũ trẻ, sau khi kết thúc hoạt động '<color=yellow>Sai dịch Nha môn<color>' sẽ dựa theo <color=yellow>số lần sử dụng pháo<color> của người chơi để tính thù lao", 1, "Ta đã biết rồi. /festival06_Cancal");
end;
    
tabExp = {
	5000000,
	4000000,
	3000000,
	2000000,
	1500000,
	1000000,
	500000,
	500000,
};

tabRate = {
	{0, 0, 0, 0.12, 0.15, 0.2, 0.24, 0.15, 0.1, 0.04},
	{0, 0, 0, 0.15, 0.15, 0.2, 0.24, 0.15, 0.08, 0.03},
	{0, 0, 0, 0.16, 0.15, 0.25, 0.25, 0.12, 0.05, 0.02},
	{0.05, 0.05, 0.12, 0.08, 0.12, 0.15, 0.2, 0.15, 0.08, 0},
	{0.05, 0.06, 0.12, 0.08, 0.12, 0.15, 0.18, 0.18, 0.06, 0},
	{0.05, 0.06, 0.12, 0.08, 0.12, 0.15, 0.15, 0.24, 0.03, 0},
	{0.08, 0.08, 0.16, 0.08, 0.12, 0.15, 0.12, 0.2, 0.01, 0},
	{0.1, 0.1, 0.15, 0.1, 0.12, 0.18, 0.15, 0.1, 0, 0}
};

tabGoods = {

};
function festival06_addaward()
        local nGetCount = GetTask(TK_FE_COUNT_ONETIME);
        local nRank = GetTask(TK_FE_RANK);
        if (nRank > getn(tabExp)) then
            nRank = getn(tabExp);
        end;
		
        SetTask(TK_FE_COUNT_ONETIME, 0);
        SetTask(TK_FE_RANK, 0);
        
        nRank = festival_award_rank(nRank);
        festival_expaward(nRank);
        festival_goodsaward(nRank);
        if (nRank <= 2) then
            local nSeed = random(1, 100);
            if (nSeed <= 2) then
                AddItem(0, 11, 263, 1, 0, 0, 0);
                Msg2Player("Bạn nhận được 1 <color=yellow>Mặt nạ Quái thú<color>")
            end;
        end;
end;
    
function festival_goodsaward(nRank)
	local nGroup = GetTask(TK_FE_GROUPID);
	local nGoodsType = festival_getgoodtype(nRank, nGroup);
	local strsay = "";
	if (nGoodsType == 1) then
		AddItem(6, 1, 122, 1, 0, 0, 0);
		strsay = "Bạn nhận được 1 Phúc Duyên (tiểu) "
	elseif (nGoodsType == 2) then
		AddItem(6, 1, 71, 1, 0, 0, 0);
		strsay = "Bạn nhận được 1 Tiên Thảo Lộ "
	elseif (nGoodsType == 3) then
		local szItemName = festival_addpkwan();
		strsay = "Bạn nhận được một"..szItemName;
	elseif (nGoodsType == 4) then
		AddItem(6, 1, 123, 1, 0, 0, 0);
		strsay = "Bạn nhận được 1 Phúc Duyên (trung) "
	elseif (nGoodsType == 5) then
		AddItem(6, 1, 147, 4, 0, 0, 0);
		strsay = "Bạn nhận được 1 Huyền Tinh cấp 4"
	elseif (nGoodsType == 6) then
		AddItem(6, 1, 124, 1, 0, 0, 0);
		strsay = "Bạn nhận được 1 Phúc Duyên (đại) "
	elseif (nGoodsType == 7) then
		AddItem(6, 1, 147, 5, 0, 0, 0);
		strsay = "Bạn nhận được 1 Huyền Tinh cấp 5"
	elseif (nGoodsType == 8) then
		AddItem(6, 1, 147, 6, 0, 0, 0);
		strsay = "Bạn nhận được 1 Huyền Tinh cấp 6"
	elseif (nGoodsType == 9) then
		AddItem(6, 1, 147, 7, 0, 0, 0);
		strsay = "Bạn nhận được 1 Huyền Tinh cấp 7"
	elseif (nGoodsType == 10) then
		AddItem(6, 1, 147, 8, 0, 0, 0);
		strsay = "Bạn nhận được 1 Huyền Tinh cấp 8"
	end;
	Msg2Player(strsay);
end;
    
function festival_getgoodtype(nRank, nGroup)
	local nSeed = random(100);
	local nRate = {}
	local i;
	for i = 1, 10 do
		nRate[i] = tabRate[nRank][i] * 100;
	end;
	local nBase = 0;
	for i = 1, 10 do
		nBase = nBase + nRate[i];
		if (nBase >= nSeed) then
		return i; end;
	end;
end;

function festival_expaward(nRank)
	if (nRank < 1) then
		nRank = 1;
	end;
	if (nRank > 8) then
		nRank = 8;
	end;
	local nCount = tabExp[nRank];
	AddOwnExp(nCount);
	Msg2Player("Bạn nhận được <color=yellow>"..nCount.."<color> điểm kinh nghiệm")
end;
    
    function festival_addpkwan()
        local itemidx = random(1, 10);
        AddItem(6, 0, itemidx, 1, 0, 0, 0);
        tab_pkwan_name = {"Trường Mệnh hoàn", "Gia Bào hoàn", "Đại Lực hoàn", "Cao Thiểm hoàn", "Cao Trung hoàn", "Phi Tốc hoàn", "Băng Phòng hoàn", "Lôi Phòng hoàn", "Hỏa Phòng hoàn", "Độc Phòng hoàn"};
        return tab_pkwan_name[itemidx];
    end;
    
function festival_award_rank(nRank)
	local nGroup = GetTask(TK_FE_GROUPID);
	if (nGroup > FE_SMALLMAPCOUNT) then
		if (nRank == 1) then
			nRank = 3;
		else
			nRank = 8;
		end;
	end;
return nRank; end;
    
function festival06_Cancal()
end;

end; --__JOURNEYER_OFFICER_FESTIVAL2006_H__