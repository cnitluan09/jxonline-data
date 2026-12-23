-------------------------------------------------------------------------
-- FileName		:	honor_tianzi.lua
-- Author		:   zhangyifan
-- CreateTime	:	2009-05-12
-- Desc			:   天子npc
-------------------------------------------------------------------------

Include( "\\script\\honor\\honor_head.lua" )
Include( "\\script\\lib\\say.lua" );

function main()
	tbHonor_Sys_2009:tianzi_main()
end

function tbHonor_Sys_2009:tianzi_main()
    saypage(getn(self.tbHonor_Tianzi_List.tbHistory), 3, "tbHonor_Sys_2009:page_gen", -1);
end

tbHonor_Sys_2009.tbScoreTitle = 
{
    [1] = {nValue = -3000, strTitle = "Hôn quân"},
    [2] = {nValue = -1001, strTitle = "Dung quân"},
    [3] = {nValue = -101, strTitle = "Vô vị"},
    [4] = {nValue = 100, strTitle = "Thanh tịnh"},
    [5] = {nValue = 1000, strTitle = "Hữu vị"},
    [6] = {nValue = 3000, strTitle = "Minh quân"},
    [7] = {nValue = 3000, strTitle = "Thánh Quân"},
}


tbHonor_Sys_2009.tbCapital = 
{
    [0] = "Biện Kinh",
    [1] = "Lâm An",
}

function tbHonor_Sys_2009:page_gen(tb_pageinfo, str_parameter)
    local strContent;
    local tbOption = {"Rời khỏi/#tbHonor_Sys_2009:tianzi_onCancel()",};
    local tbContent = {};
	
	for i = tb_pageinfo.from, tb_pageinfo.to do
	    local strGeneration;
	    
	    local tbTianzi = self.tbHonor_Tianzi_List.tbHistory[i];
	    local strEmperor;
	    local strBeginTime;
	    local strEndTime;
	    local strTitle;
	    local strTong;
	    local strScore;
	    local strCapital;
	    
	    if (i == 1) then
	        strGeneration = "Đương kim thánh thượng";
	    else
	        strGeneration = format("Thiên tử đời thứ %d", tb_pageinfo.total - i + 1);
	    end
	    
	    if(tbTianzi.szEmperor == nil or tbTianzi.szEmperor == "") then
            strEmperor = "Vô hệ ";
	        strTitle = "Vô hệ ";
	        strBeginTime = "<color=yellow>Vô<color>";
	        strEndTime = "<color=yellow>Vô<color>";
	        strTong = "Vô hệ ";
	        strScore = "Vô hệ "
	        
	        strCapital = "Vô hệ "
	    else
	        strEmperor = tbTianzi.szEmperor;
	        strTitle = tbTianzi.szTitle;
	        strBeginTime = format("<color=green>%d<color> năm <color=green>%02d<color> tháng <color=green>%02d<color> ngày", floor(tbTianzi.nBeginTime/10000), floor(mod(tbTianzi.nBeginTime,10000)/100), mod(tbTianzi.nBeginTime,100));

	        if (tbTianzi.nEndTime == 0) then
	            strEndTime = "<color=yellow>Vô<color>";
	        else
	            strEndTime = format("<color=green>%d<color> năm <color=green>%02d<color> tháng <color=green>%02d<color> ngày", floor(tbTianzi.nEndTime/10000), floor(mod(tbTianzi.nEndTime,10000)/100), mod(tbTianzi.nEndTime,100));
	        end

	        strTong = tbTianzi.szTong;
	        for j = 1, getn(self.tbScoreTitle) do
                if ((strScore == nil or strScore == "") and tbTianzi.nScore <= self.tbScoreTitle[j].nValue) then
                    strScore = self.tbScoreTitle[j].strTitle;
                end
            end
            if (strScore == nil or strScore == "") then
                strScore = self.tbScoreTitle[getn(self.tbScoreTitle)].strTitle;
            end
            strCapital = self.tbCapital[tbTianzi.nSide];
	    end
	   tbContent[getn(tbContent) + 1] = 
        {
            format("%s: <color=yellow>%s<color>", strGeneration, strEmperor),
        }
        tbContent[getn(tbContent) + 1] = 
        {
			format("Quốc hiệu: <color=yellow>%s<color>", strTitle),
        }
        tbContent[getn(tbContent) + 1] = 
        {
            format("Đăng quang: %s", strBeginTime),
        }   
        tbContent[getn(tbContent) + 1] = 
        {
			format("Bang hội: <color=yellow>%s<color>", strTong),
        }      
        tbContent[getn(tbContent) + 1] = 
        {
            format("Thoái vị: %s", strEndTime),
        }
        tbContent[getn(tbContent) + 1] = 
        {
            format("Hoàng thành: <color=yellow>%s<color>", strCapital),
        }
        tbContent[getn(tbContent) + 1] = 
        {
            format("Người đời đánh giá: <color=yellow>%s<color>", strScore),
        }
        tbContent[getn(tbContent) + 1] = 
        {
            "--------------------------------------------",
        }
	end
   
    local var_width = {50}
    local var_align = 1
	
	strContent = maketable(tbContent, var_width, var_align);
	
    return strContent, tbOption;
end

function tbHonor_Sys_2009:tianzi_onCancel()
end