
-- ====================== 文件信息 ======================

-- 剑侠情缘online 对话字符串处理文件
-- Edited by peres
-- 2005/09/01 PM 16:40

-- 只有他和她两个人
-- 他们相爱
-- 她记得
-- 他的手抚摩在她的皮肤上的温情
-- 他的亲吻像鸟群在天空掠过
-- 他在她身体里面的暴戾和放纵
-- 他入睡时候的样子充满纯真
-- 她记得，清晨她醒过来的一刻，他在她的身边
-- 她睁着眼睛，看曙光透过窗帘一点一点地照射进来
-- 她的心里因为幸福而疼痛

-- ======================================================


-- 字符串处理功能库
Include("\\script\\lib\\string.lua");

-- 同伴系统的支持
IncludeLib("PARTNER");


-- 用传进来的文字构造一段对话数组并执行
function CreateTaskSay(arg)

local str = arg[1];
local strGenKey = strsub(str, 1, 5);
local i=0;

	if strGenKey=="<dec>" then
		str = strsub(str, 6, strlen(str));
		str = SetTaskSayColor(str);  -- 转化关键字
		arg[1] = str;
		SelectDescribe(arg);
	else
		str = SetTaskSayColor(str);  -- 转化关键字
		arg[1] = str;
		SelectSay(arg);
	end;

end;


-- 用于处理文本内的关键字，如：性别标识、同伴图像连接标识、重点颜色标识等。
function SetTaskSayColor(str)

	local strKey = ":";
	local strKeyLeft = "{";    -- "<color=yellow>" 简化标识
	local strKeyRight = "}";   -- "<color>" 简化标识
	local strKeySex = "<sex>"; -- 性别标识
	local strKenPan = "<pan>"; -- 同伴图像连接标识
	local strKenNpc = "<npc>"; -- 对话人物 NPC 的图像和姓名连接标识
	local strPoint = strfind(str,strKey,1);
	local strName = "";
	local strColorText = str;
	
	local strSexChange = GetPlayerSex();
	
--	if strPoint~=nil and strPoint>=1 then 
--		strName = strsub(str, 1, strPoint-1);
		-- 处理人物名称颜色
--		strColorText = "<color=green>"..strName.."<color>"..strsub(str, strPoint, strlen(str));
--	end;
			
	-- 处理重点标识颜色
	strColorText = join(split(strColorText,strKeyLeft), "<color=yellow>");
	strColorText = join(split(strColorText,strKeyRight), "<color>");
	
	-- 处理性别标识
	strColorText = join(split(strColorText,strKeySex), strSexChange);
	
	-- 处理同伴标识
	strColorText = join(split(strColorText,strKenPan), CreatePartnerStringLink());
	
	-- 处理 NPC 名字标识
	strColorText = join(split(strColorText,strKenNpc), CreateNpcStringLink());
	
	str = strColorText;
	return str;
	
end;


-- 用于处理一堆选项的对话函数 Say(""...);
function SelectSay(strSay)

local strMsg,strSel = "","";
local strNum = getn(strSay);

	if strNum < 2 then
		return
	end;
	
	if strNum > 2 then
		for i=2,strNum - 1 do
			strSel = strSel..format("%q", strSay[i])..",";
		end;
		strSel = strSel..format("%q", strSay[strNum]);
		strMsg = "Say("..format("%q", SetTaskSayColor(strSay[1]))..","..(strNum - 1)..","..strSel..");";
	elseif strNum == 2 then
		strSel = format("%q", strSay[strNum]);
		strMsg = "Say("..format("%q", SetTaskSayColor(strSay[1]))..",1"..","..strSel..");";
	end;
	
	dostring(strMsg);
	
end;


-- 用于处理一堆选项的 Describe 函数
function SelectDescribe(strSay)

local strMsg,strSel = "","";
local strNum = getn(strSay);

	if strNum < 2 then
		return
	end;
	
	if strNum > 2 then
		for i=2,strNum - 1 do
			strSel = strSel..format("%q", strSay[i])..",";
		end;
		strSel = strSel..format("%q", strSay[strNum]);
		strMsg = "Describe("..format("%q", SetTaskSayColor(strSay[1]))..","..(strNum - 1)..","..strSel..");";
	elseif strNum == 2 then
		strSel = format("%q", strSay[strNum]);
		strMsg = "Describe("..format("%q", SetTaskSayColor(strSay[1]))..",1"..","..strSel..");";
	end;
	
	dostring(strMsg);


end;


-- 子函数，用于扩展对话 TALK 函数的功能
function TalkEx(fun,szMsg)

	local num = getn(szMsg);
	local szmsg = "";
	for i=1,num-1 do
		szmsg = szmsg..format("%q",szMsg[i])..",";
	end;
	szmsg = szmsg .. format("%q",SetTaskSayColor(szMsg[num]));
	szmsg = "Talk("..num..","..format("%q",fun)..","..szmsg..")";
	dostring(szmsg);
	
end;


-- 构造用以 Describe 面版显示的同伴连接图像
function CreatePartnerStringLink()

local partnerindex,partnerstate = PARTNER_GetCurPartner()       -- 获得召唤出同伴的index,同伴状态为召出或为不召出
local nSettingIdx = PARTNER_GetSettingIdx(partnerindex)         -- 获取同伴的设置 ID

local strLink = "<#><link=image[0,8]:#npcspr:?NPCSID="..tostring(nSettingIdx).."?ACTION="..tostring(0)..">";

	if partnerindex<1 or partnerstate==0 then
		return "";
	end;

	-- 最后返回带同伴姓名的图像连接字符串
	return strLink..PARTNER_GetName(partnerindex).."<link>:";

end;


-- 构造用以 Describe 面版显示的 NPC 连接图像
function CreateNpcStringLink()

local nNpcIndex = GetLastDiagNpc();  -- 得到最后对话的 NPC INDEX

local nSettingIdx = GetNpcSettingIdx(nNpcIndex);  -- 得到该 NPC INDEX 的 NPCS SETTINGS

local NpcName = GetNpcName(nNpcIndex);  -- 得到此 NPC 的姓名

local strLink = "<#><link=image[0,8]:#npcspr:?NPCSID="..tostring(nSettingIdx).."?ACTION="..tostring(0)..">";


	if nNpcIndex==0 or nNpcIndex==nil then
		return "";
	end;
	
	return strLink..NpcName.."<link>:";

end;


-- 子函数，用以获取玩家的性别，直接返回字符串
function GetPlayerSex()

local mySex -- 用以显示人物性别的字符

	if (GetSex() == 0) then
		mySex = "Công tử ";
	elseif (GetSex() == 1) then
		mySex = "Nữ hiệp";
	end
	
	return mySex;
	
end;
