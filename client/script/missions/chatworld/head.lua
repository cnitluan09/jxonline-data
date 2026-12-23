-- AEXP - Auto Experience
FRAME2TIME 		= 18;	--18帧游戏时间相当于1秒钟
AEXP_FREQ		= 5;	-- 5分钟
AEXP_UPDATETIME		= AEXP_FREQ * 60 * FRAME2TIME; --300秒(5分钟)调整一次经验值
AEXP_MISSIONID		= 9;
AEXP_TIMERID		= 19;
AEXP_TASKID			= 136;

AEXP_NEEDLEVEL		= 50;  		-- 挂机等级需求

AEXP_HOUR_MAX		= 24;		-- 最多可同时使用24小时

AEXP_POINT_ONE		= 60;		-- 一粒的点数(可用一小时，1分钟一点)
AEXP_POINT_UPDATE	= AEXP_POINT_ONE * AEXP_FREQ / 60;  -- 每调整一次所扣的点(根据调整时间间隔)
AEXP_POINT_MAX		= AEXP_POINT_ONE * AEXP_HOUR_MAX;  -- 最多可同时使用24小时

AEXP_TICKET			= 1800; -- 进入桃花岛的门票费用
