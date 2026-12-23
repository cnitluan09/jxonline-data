
-- Helpers
function GetTabFileData( path, tab_name, start_row, max_col ) -- Doc file txt
    if TabFile_Load(path, tab_name) ~= 1 then
		return {}, 0
    end
    if not start_row or start_row < 1 then start_row = 1 end
    if not max_col or max_col < 1 then max_col = 1 end
    local nCount = TabFile_GetRowCount(tab_name)
    local tbData = {}
    for y = start_row, nCount do
        local tbTemp = {}
        for x = 1, max_col do tinsert(tbTemp, TabFile_GetCell(tab_name, y, x)) end
        tinsert(tbData, tbTemp)
    end
    return tbData, nCount - start_row + 1
end

-- 飞沙（劈血谷）
-- ĐắýÊă
-- 苍邂逅（复制）
-- 箭塔
-- 5号事件晕眩怪
-- 薄
-- 人贩
-- 人贩首领
--黄色木棉花
--少林变身

isChinese = {"<",">","êạ","³","newboss","²","´","ồõ","Êă","ẳý","ýậ","ẳỵ","ẳỵ","Ê","º","±", "Ă", "ằ", "ÙÁ","±", "ãã", "ẩậ"}
function fixName(inp)
	local found = false 
	for i=1,getn(isChinese) do 
		if strfind(inp,isChinese[i]) ~= nil then
			return "Quái khách"
		end
	end 
	return inp
end



function GetDistanceRadius(nX,nY,oX,oY)
	return sqrt((nX-oX)*(nX-oX) + (nY - oY)*(nY - oY))		
end


function arrFlip(arr)
    local newFlipArr = {}
    local N = getn(arr)
    for i=1,N do         
        tinsert(newFlipArr, arr[N-i+1])
    end
    return newFlipArr
end


function spawnN(arr, linh, N, name) 
    N = N or 16
    for i=1,N do
        tinsert(arr, {nNpcId=linh, szName = name})
    end 
    return arr
end


function DelNpcSafe(nNpcIndex)

    if (not nNpcIndex) or (nNpcIndex <= 0 )  then
            return
    end

    PIdx = NpcIdx2PIdx(nNpcIndex)
    if (PIdx > 0) then
        return
    end

    DelNpc(nNpcIndex)
end

