





local t_util = require "util/tableutil"

local pinyin_char_map = {
    a = "阿啊腌",
    e = "讹扼阿俄恶哦峨饿娥鄂遏鹅愕蛾额噩鳄",
    o = "哦",
    ai = "艾哎哀埃挨唉爱隘碍矮蔼癌",
    an = "厂广安岸按氨俺案庵暗鞍黯",
    ao = "凹拗袄傲奥熬澳懊",
    ba = "八巴扒叭坝把芭吧伯拔爸疤耙捌罢跋靶霸",
    bi = "匕比币必毕闭佛庇拂彼泌毙秘笔逼鄙痹辟碧蔽鼻弊壁避臂璧",
    bo = "卜伯佛驳拨泊波玻柏勃剥菠舶脖博跛渤搏膊播薄簸簿",
    bu = "卜不布步补怖捕哺部埠堡簿",
    ca = "拆擦",
    ce = "册厕侧栅测策",
    ci = "此次伺词刺差兹祠瓷赐辞慈磁雌",
    cu = "卒促粗趋趣醋簇",
    da = "大打达搭答瘩靼鞑",
    de = "地的底得德",
    di = "地低弟抵迪的底帝敌递涤笛第堤提蒂缔嘀滴",
    du = "杜肚妒毒独度都读堵赌渡督睹镀",
    en = "恩",
    er = "二儿尔耳而贰饵",
    fa = "乏发伐法罚阀筏",
    fo = "佛",
    fu = "夫父付弗伏负妇扶抚芙甫佛附拂咐斧肤服府赴复俘俯浮副辅符脯袱幅赋傅富辐腹福缚孵腐敷蝠覆",
    ga = "轧夹尬咖",
    ge = "个戈合各疙革阁格哥胳鸽搁葛蛤割隔歌",
    gu = "古估谷咕固股沽孤姑故骨顾菇辜雇鼓",
    ha = "虾哈蛤",
    he = "禾吓合何苛呵和河贺荷核盒喝赫褐鹤涸",
    hu = "互户乎许戏护沪虎呼和狐忽弧胡壶核唬葫湖蝴糊醐琥",
    ji = "几及己计讥击叽饥记吉圾机肌齐级纪技极系即忌际妓鸡其奇季剂挤革急迹济既给唧积疾脊继基祭寄寂绩期棘集缉辑畸嫉箕稽鲫冀激藉籍戟",
    ju = "车巨且句拒局拘柜具炬沮居驹矩举桔俱剧据菊距渠惧锯聚橘鞠焗",
    ka = "卡咖",
    ke = "可壳克坷苛刻咳科客课棵渴颗磕蝌",
    ku = "库苦挎枯哭裤窟酷骷",
    la = "垃拉啦落喇腊蜡辣",
    le = "了乐肋勒",
    li = "力历厉立礼吏李丽励里利沥例隶荔厘俐莉栗砾哩狸离理梨犁粒雳痢漓璃黎鲤篱戾",
    lu = "六卢芦卤庐陆虏炉录赂颅鹿绿鲁禄碌路露",
    lv = "吕驴侣律虑旅铝率绿氯屡缕滤履榈",
    ma = "马吗妈玛抹码蚂骂麻嘛摩蟆",
    mi = "米觅泌弥咪迷秘眯密谜蜜靡麋",
    mo = "万么末没抹茉沫陌冒脉莫摸馍漠寞摹模膜嘿墨摩蟆默磨蘑魔",
    mu = "木目母牡亩沐拇牧姆姥莫募墓幕睦慕暮模穆",
    na = "内那呐纳南哪钠娜拿捺",
    ne = "呐呢",
    ni = "尼拟你呢泥妮逆匿您腻溺疑",
    nu = "奴努怒",
    nv = "女",
    ou = "区呕欧殴鸥偶藕",
    pa = "扒帕爬怕趴耙啪",
    pi = "匹皮坏批否屁坯披疲被副啤脾辟僻劈譬霹",
    po = "朴坡迫泊泼破婆颇魄珀",
    pu = "仆扑朴圃浦菩脯葡铺堡普蒲谱暴瀑曝",
    qi = "七乞气岂迄企齐弃汽启其枝奇妻歧泣祈契砌柒起栖脐凄戚崎骑揭期欺棋缉旗漆稽器鳍淇憩蛴",
    qu = "区去曲岖驱取屈娶躯渠趋趣",
    re = "若热惹",
    ri = "日",
    ru = "入女汝如乳辱褥儒蠕",
    sa = "洒萨撒",
    se = "色涩瑟塞",
    si = "巳四司丝寺死似私伺祀饲思食斯肆撕嘶",
    su = "苏诉肃俗素速宿粟酥塑溯缩",
    ta = "他它她拓塔塌踏蹋挞獭",
    te = "特",
    ti = "体弟屉剃剔涕梯惕替提啼题踢蹄醍",
    tu = "土凸吐秃图兔突徒途涂屠",
    wa = "瓦凹挖哇洼娃袜蛙",
    wo = "我沃卧涡握窝蜗",
    wu = "亡无五午勿乌戊务伍污芜巫吾吴呜武物侮诬误屋捂恶悟梧鹉雾蜈舞",
    xi = "夕习西吸戏希系昔析细洒洗栖牺息席袭徙悉惜喜晰稀犀隙锡溪媳熙熄嘻膝蟋",
    xu = "戌邪吁休旭许序须叙恤徐畜酗虚绪续絮婿蓄墟需",
    ya = "丫牙轧亚压邪讶芽呀押鸦哑鸭崖涯雅衙",
    ye = "也业叶页邪爷冶夜拽咽射野液椰喝腋耶",
    yi = "一乙亿义已艺忆以艾仪议夷屹伊亦衣异抑医邑役译尾矣易依疙泄怡宜绎蚁贻食疫姨倚射胰益谊蛇移逸壹椅遗蛾意溢疑毅翼裔漪熠",
    yo = "哟",
    yu = "于与予玉迂芋邪吁屿宇羽吾余谷雨郁鱼育禹狱语浴娱预域欲渔淤尉隅遇喻奥御逾渝愉寓裕粥榆愚愈誉舆豫蝓",
    za = "扎杂咋咱砸",
    ze = "则责择侧泽",
    zi = "子仔自齐字吱姊咨姿籽兹资紫滋",
    zu = "足阻卒组祖租族诅",
    ang = "仰昂肮",
    bai = "白百伯败柏拜掰摆",
    ban = "办半扳扮伴拌板版绊班般颁斑搬瓣",
    bao = "包报刨抱苞饱宝保胞炮豹剥堡雹鲍暴褒薄瀑曝爆孢",
    bei = "贝北狈杯卑备勃背倍悖被辈悲惫碑臂",
    ben = "本夯体奔笨",
    bie = "别瘪憋鳖",
    bin = "份宾彬斌频滨缤濒鬓",
    cai = "才材财采菜彩猜裁睬蔡踩",
    can = "灿参残蚕掺惭惨餐",
    cao = "草曹槽操糙螬",
    cen = "参",
    cha = "叉岔刹茬茶查差插喳察",
    che = "车尺扯彻撤澈",
    chi = "尺斥吃池弛驰赤迟齿侈持耻翅匙痴炽",
    chu = "处出助初除础畜厨锄储楚触雏橱矗蜍",
    cou = "凑",
    cui = "脆崔悴催摧粹翠",
    cun = "寸存村",
    cuo = "挫措搓错撮",
    dai = "大歹代呆隶毒带贷待怠袋逮戴",
    dan = "丹石旦但担单诞胆耽淡弹蛋氮",
    dao = "刀叨导岛到捣倒盗悼祷道稻蹈",
    dei = "得",
    die = "迭爹谍跌叠碟蝶",
    dou = "斗抖豆陡都逗蚪读兜痘",
    dui = "队对兑追堆敦",
    dun = "吨囤盹钝盾顿敦墩蹲炖",
    duo = "夺朵多咄垛哆度舵隋堕惰跺躲踱",
    fan = "凡反犯帆返饭泛范矾贩烦番繁翻蕃",
    fei = "飞妃吠非肺肥废沸费匪诽菲啡鲱",
    fen = "分份坟芬吩纷奋氛忿粉焚粪愤",
    fou = "不否",
    gai = "丐芥改该钙盖溉概",
    gan = "干甘杆肝秆柑竿赶乾敢感尴橄赣",
    gao = "告高羔搞膏镐稿糕锆",
    gei = "给",
    gen = "根跟",
    gou = "勾句沟拘苟构购狗垢钩够",
    gua = "瓜卦刮挂括褂寡",
    gui = "归轨龟规柜诡贵鬼闺癸桂硅瑰跪晷傀",
    gun = "棍滚",
    guo = "过果国郭涡锅裹",
    hai = "亥还咳孩骇海害骸",
    han = "厂汉汗旱含罕函捍悍焊涵韩酣喊寒憨撼翰憾",
    hao = "号好耗浩毫皓豪嚎",
    hei = "黑嘿",
    hen = "很狠恨痕",
    hou = "后吼厚侯候喉猴瞭",
    hua = "化划华花画话哗桦猾滑",
    hui = "卉汇灰回会讳挥恢诲绘贿悔晦秽堕惠辉溃毁慧徽烩喙",
    hun = "昏荤浑混婚棍魂",
    huo = "火伙或和货活获祸惑霍豁",
    jia = "甲加夹价茄佳驾挟架贾钾家假颊嫁嘉稼荚",
    jie = "介节价阶她戒劫芥杰届姐皆界洁诫结桔借捷接秸揭街楷睫解截竭藉",
    jin = "巾仅斤今尽进近劲金津晋紧浸筋禁锦谨襟烬",
    jiu = "九久旧纠臼玖灸究疚韭酒救揪就舅鹫",
    jue = "决诀角觉绝倔掘崛脚爵嚼蕨",
    jun = "军均龟君钧俊峻骏菌竣",
    kai = "开岂凯揩慨楷",
    kan = "刊坎砍看勘堪嵌槛龛",
    kao = "考拷烤铐靠",
    ken = "肯垦恳啃",
    kou = "口叩扣抠寇",
    kua = "夸垮挎跨",
    kui = "亏盔葵馈溃愧魁窥傀",
    kun = "困坤昆捆",
    kuo = "扩括阔廓蛞",
    lai = "来莱睐赖",
    lan = "兰拦栏览烂婪揽缆蓝榄滥澜篮懒",
    lao = "老劳牢姥络捞唠烙涝落酪",
    lei = "肋泪类垒勒累雷磊擂蕾儡",
    lia = "俩",
    lie = "列劣咧烈猎裂",
    lin = "邻吝拎林临赁淋琳凛磷鳞躏",
    liu = "六刘柳浏留流琉硫碌馏溜榴瘤",
    lou = "陋娄搂楼漏篓露髅",
    lun = "仑伦论抡沦轮",
    luo = "罗洛骆络烙萝啰逻落锣裸箩骡螺",
    lve = "掠略",
    mai = "迈买麦卖脉埋",
    man = "埋曼蛮满蔓馒漫慢瞒鳗螨",
    mao = "毛卯矛茂茅冒贸猫帽锚貌髦",
    mei = "每没玫枚妹昧美眉梅媒媚煤魅霉莓",
    men = "门们闷瞒",
    mie = "灭蔑咩",
    min = "皿民闽悯敏黾",
    miu = "谬",
    mou = "某谋",
    nai = "乃奶奈耐能",
    nan = "男南难",
    nao = "闹挠恼脑瑙",
    nei = "内那哪馁",
    nen = "嫩",
    nie = "捏聂捻摄孽",
    niu = "牛扭纽拗钮",
    nuo = "挪娜诺难懦糯",
    nve = "疟虐",
    pai = "拍迫派排徘牌湃",
    pan = "判拌盼胖叛畔盘番潘攀",
    pao = "抛刨泡炮袍跑",
    pei = "妃坏沛佩胚配陪培赔",
    pen = "盆喷",
    pie = "撇",
    pin = "贫拼品聘频",
    pou = "剖",
    qia = "卡洽恰掐",
    qie = "切且茄怯契砌窃",
    qin = "芹沁钦侵亲秦琴禽勤寝擒",
    qiu = "仇囚丘求龟秋球蚯",
    que = "却缺雀确鹊瘸",
    qun = "裙群",
    ran = "冉染然燃",
    rao = "扰饶绕",
    ren = "人刃壬仁认任纫韧忍饪",
    rou = "肉柔揉蹂",
    rui = "兑锐瑞蕊",
    run = "闰润",
    ruo = "若弱",
    sai = "思腮塞赛",
    san = "三伞叁参散",
    sao = "扫搔嫂骚臊",
    sen = "森",
    sha = "杀杉沙纱刹砂啥厦傻煞鲨霎莎",
    she = "舌设折社舍拾射涉赦奢蛇摄",
    shi = "十士尸什氏示世石史矢失市式师似时识势事侍使饰泽实试诗视始驶拭拾栅柿是适食狮蚀施恃室屎逝匙殖释湿嗜誓虱",
    shu = "书术朱抒束枢述叔树竖殊恕梳庶淑暑赎舒属疏输署蜀鼠数墅漱蔬熟薯曙戍",
    sou = "搜嗽艘",
    sui = "岁尿虽祟隋随遂碎隧穗髓燧",
    sun = "孙损笋",
    suo = "些所索唆琐梭锁嗦缩莎",
    tai = "大太台汰抬苔态胎泰",
    tan = "叹坛坦贪炭谈探弹毯摊痰滩碳谭瘫潭檀",
    tao = "叨讨逃桃套涛陶掏萄淘跳滔饕",
    tie = "帖贴铁餮",
    tou = "头投透偷愉",
    tui = "弟退推蜕颓腿褪",
    tun = "屯吞囤豚褪臀",
    tuo = "托驮妥拓拖驼鸵唾脱椭陀",
    wai = "外歪",
    wan = "万丸完玩宛弯顽挽晚惋婉皖腕湾碗蔓豌",
    wei = "卫为未伟伪危违苇围位尾纬味委威畏胃萎唯帷偎惟谓尉维遗喂猬微蔚慰薇魏巍韦桅",
    wen = "文问吻纹闻蚊紊温稳瘟",
    xia = "下夹吓匣侠虾峡狭夏唬厦暇辖瞎霞瑕",
    xie = "叶写协邪血些胁泄泻契挟卸屑械斜谐谢携歇解鞋蝎懈蟹",
    xin = "心芯辛欣信衅锌新薪馨",
    xiu = "朽休秀修臭羞袖绣宿锈嗅",
    xue = "穴血学削雪靴薛鳕",
    xun = "训讯旬汛寻迅孙驯巡询勋逊殉循熏荨",
    yan = "厌延严言岩炎沿研砚咽衍艳盐唁铅殷烟宴验掩焉眼阎淹谚堰雁蜒焰演颜燕檐魇鼹腌",
    yao = "么夭尧吆约妖侥肴疟药要咬钥姚舀窑谣摇遥腰邀耀",
    yin = "引印因阴吟饮茵荫音姻蚓殷银淫寅隐瘾",
    you = "又友尤右由幼有优酉邮佑犹忧油幽诱悠游鱿",
    yue = "曰月乐约兑岳钥说阅悦跃越粤",
    yun = "云匀允孕运员陨耘晕酝韵蕴",
    zai = "仔再在灾哉栽载宰崽",
    zan = "咱暂赞",
    zao = "早皂灶枣蚤造凿遭噪澡糟燥藻躁",
    zei = "贼",
    zen = "怎",
    zha = "扎轧乍诈咋闸查栅眨炸喳渣榨",
    zhe = "折这者哲浙著蔗遮辙",
    zhi = "之支止氏只汁执芝至旨址志吱识纸拓直枝帜制知侄质肢治织指挚致秩值脂掷职趾窒植殖智滞置稚蜘",
    zhu = "术主朱竹助住拄贮注驻柱祝珠株逐烛诸著蛀猪煮蛛铸筑属嘱瞩",
    zou = "走奏揍",
    zui = "最罪醉嘴",
    zun = "尊遵",
    zuo = "左佐作坐昨座做琢撮",
    bang = "邦帮绑梆蚌旁彭棒傍谤榜膀磅镑",
    beng = "泵蚌崩绷蹦",
    bian = "边贬变便扁匾遍编蝙辨辩辫鞭",
    biao = "表标彪裱镖",
    bing = "丙冰并兵秉柄饼屏病禀",
    cang = "仓苍沧舱藏",
    ceng = "层曾蹭",
    chai = "拆差柴豺",
    chan = "产单掺崭铲阐搀馋禅缠蝉颤忏蟾",
    chao = "抄吵炒钞绰巢超朝剿嘲潮",
    chen = "臣尘辰沈沉忱陈衬称晨趁",
    chou = "仇丑抽臭绸畴酬稠愁筹瞅",
    chui = "吹垂炊捶椎锤槌",
    chun = "纯春唇淳椿醇蠢",
    chuo = "绰戳啜",
    cong = "从丛匆囱葱聪",
    cuan = "窜篡",
    dang = "当挡荡档党铛",
    deng = "邓灯等登凳澄瞪蹬",
    dian = "电佃甸典店玷垫点掂淀惦奠碘滇殿颠巅",
    diao = "刁叼吊钓调掉雕鲷",
    ding = "丁订叮盯钉顶定鼎",
    diu = "丢铥",
    dong = "东冬动冻栋洞董懂鸫",
    duan = "段断短缎锻端",
    fang = "方仿访防坊芳妨纺肪放房",
    feng = "丰风凤冯讽奉枫封疯峰逢锋蜂缝",
    gang = "冈扛刚杠岗肛纲钢缸港",
    geng = "更庚耕埂耿梗颈羹",
    gong = "工弓公功巩共红贡汞攻供拱宫恭蚣躬",
    guai = "拐乖怪",
    guan = "关观官贯冠馆惯棺管灌罐",
    hang = "夯行吭杭巷航",
    heng = "行恒哼横衡",
    hong = "弘红宏轰哄虹洪烘鸿",
    huai = "坏怀徊淮槐",
    huan = "幻欢还环宦换唤涣患焕痪缓獾浣",
    jian = "见尖件奸歼坚间拣浅肩建艰荐茧柬贱俭剑捡监健舰兼涧检减剪渐践溅鉴键简煎槛碱箭",
    jiao = "叫交角侥郊狡饺浇觉娇骄绞校轿较胶教矫脚搅椒焦窖跤剿酵蕉缴礁嚼",
    jing = "井劲茎径京净经荆竞竟惊颈敬晶景睛靖静境兢精镜鲸警阱",
    juan = "卷捐倦娟绢圈眷鹃",
    kang = "亢扛抗炕康慷糠",
    keng = "坑吭",
    kong = "孔空恐控",
    kuai = "会块快筷",
    kuan = "宽款",
    lang = "郎狼浪朗琅廊榔",
    leng = "冷棱愣",
    lian = "连怜帘练炼莲恋敛脸联链廉镰涟",
    liao = "了辽疗料聊僚寥撩嘹缭獠",
    ling = "另令伶灵岭玲铃凌陵聆菱领羚棱零龄",
    long = "龙弄拢垄咙胧聋笼隆窿",
    luan = "乱卵峦",
    mang = "芒忙盲氓茫莽",
    meng = "氓孟萌梦猛蒙盟锰檬朦黾",
    mian = "免面勉眠绵棉缅黾",
    miao = "妙苗庙秒描渺瞄藐",
    ming = "名明鸣命冥铭",
    nang = "囊",
    neng = "能",
    nian = "年念捻粘辗撵碾黏鲶",
    niao = "鸟尿溺",
    ning = "宁拧狞泞柠凝",
    nong = "农弄浓脓",
    nuan = "暖",
    pang = "乓庞胖旁膀磅螃",
    peng = "苹朋砰捧烹彭棚蓬碰鹏澎篷膨",
    pian = "片便扁偏骗篇翩",
    piao = "朴票漂飘瓢",
    ping = "平冯乒评坪苹凭屏瓶萍",
    qian = "千欠迁纤浅牵前钱钳铅乾嵌谦遣签歉潜谴黔荨茜",
    qiao = "巧乔壳侨俏桥峭悄窍雀翘跷锹敲撬憔瞧鞘",
    qing = "庆青顷轻氢亲倾卿请清情晴蜻擎",
    quan = "犬劝权全券泉拳圈痊",
    rang = "让壤嚷瓤",
    reng = "仍扔",
    rong = "冗戎茸荣绒容蓉溶榕熔融蝾",
    ruan = "软",
    sang = "丧桑嗓",
    seng = "僧",
    shai = "色晒筛",
    shan = "山闪杉删单衫陕珊栅扇掺善禅煽擅赡",
    shao = "勺少召绍捎哨烧梢稍鞘",
    shen = "什申伸身沈肾呻审参绅甚信神深渗婶慎",
    shou = "手守收寿受首授售兽瘦熟",
    shua = "刷耍",
    shui = "水说谁税睡",
    shun = "吮顺瞬",
    shuo = "烁说硕数",
    song = "讼宋松送诵耸颂悚",
    suan = "蒜酸算",
    tang = "汤倘唐烫堂淌棠塘趟躺膛糖",
    teng = "疼腾誊藤",
    tian = "天田佃甸恬甜添填舔",
    tiao = "条迢挑调跳",
    ting = "厅廷听挺亭庭停蜓艇",
    tong = "同彤统捅桐通桶铜筒痛童瞳",
    tuan = "团揣",
    wang = "亡王网妄忘汪枉旺往望",
    weng = "翁嗡瓮",
    xian = "见仙先纤县闲现贤弦限线咸显洗宪险陷掀掺衔馅羡献腺嫌鲜藓",
    xiao = "小孝肖削俏校晓哮笑效消宵萧啸淆硝销箫潇霄嚣",
    xing = "刑行兴形杏幸性姓型省星猩腥醒",
    xuan = "玄轩县券选炫宣绚悬旋喧渲癣漩",
    yang = "央扬仰羊阳杨详殃养洋样鸯氧秧痒漾",
    ying = "迎应英荧映盈莹莺萤营婴硬景颖蝇樱影鹦赢鹰",
    yong = "用永佣拥咏泳勇涌庸踊臃",
    yuan = "元远园员苑宛怨院袁原圆鸳冤渊援缘猿源愿螈",
    zang = "赃脏葬藏",
    zeng = "综曾增憎赠",
    zhai = "齐宅择侧债斋窄摘寨",
    zhan = "占斩沾栈战毡盏站展崭粘绽辗瞻颤",
    zhao = "爪召兆找招沼赵昭着朝照罩肇嘲",
    zhei = "这",
    zhen = "贞阵针诊枕侦珍振真疹填斟震镇",
    zhou = "舟州肘咒周宙帚轴洲昼皱调粥骤",
    zhua = "爪抓",
    zhui = "坠追缀揣椎锥赘",
    zhun = "屯准谆淳",
    zhuo = "灼拙茁卓浊捉酌桌著啄着琢缴",
    zong = "从纵宗总综棕踪",
    zuan = "钻赚",
    chang = "厂长场肠昌畅尝倘倡常唱偿猖淌敞裳",
    cheng = "成抢呈净诚承城逞乘秤称铛程惩撑澄橙",
    chong = "虫冲充宠种重涌崇",
    chuai = "揣啜",
    chuan = "川传串穿船喘",
    guang = "广光逛",
    huang = "荒皇恍晃黄凰谎慌惶幌煌蝗簧",
    jiang = "匠江讲降虹将奖姜桨浆蒋港强酱僵缰疆",
    jiong = "窘",
    kuang = "旷狂况矿框眶筐",
    liang = "两良俩亮凉谅辆梁量晾粮粱",
    niang = "娘酿",
    qiang = "抢呛枪腔强墙疆蔷",
    qiong = "穷琼",
    shang = "上伤汤尚晌商赏裳",
    sheng = "升生圣声甸省牲胜乘盛笙绳甥剩",
    shuai = "帅甩衰摔蟀",
    shuan = "拴栓涮",
    xiang = "乡向羊享详项巷相响香祥厢象翔湘想像橡箱镶",
    xiong = "凶兄匈汹胸雄熊",
    zhang = "丈仗杖帐张账胀涨章掌障彰樟瘴",
    zheng = "丁正争证征郑怔政挣拯狰症睁筝蒸整",
    zhong = "中仲众忠肿终钟种重蚣衷",
    zhuai = "拽",
    zhuan = "专传转砖撰",
    chuang = "创闯床疮窗幢",
    shuang = "双爽霜",
    zhuang = "壮妆庄状桩装撞幢",
}




local pinyin_first_map = {}
local pinyin_all_map = {}
t_util:Pairs(pinyin_char_map, function(pinyin, chars)
    for i = 1, chars:utf8len() do
        local char = chars:utf8sub(i, i)
        local fchar = pinyin_first_map[char]
        if fchar then
            t_util:Add(fchar, pinyin:sub(1, 1))
        else
            pinyin_first_map[char] = {pinyin:sub(1, 1)}
        end
        local achar = pinyin_all_map[char]
        if achar then
            t_util:Add(achar, pinyin)
        else
            pinyin_all_map[char] = {pinyin}
        end
    end
end)



local PM = {}

function PM:Find(long, ori)
    if #ori == 0 or #long == 0 then
        return
    end
    if long:rfind_plain(ori) then
        return true
    else
        
        if self:IsAllLetter(ori) and not self:IsAllLetter(long) then
            
            return self:LetterFind(long, ori, pinyin_first_map) or self:LetterFind(long, ori, pinyin_all_map)
        end
    end
end

function PM:LettersGet(str, letters)
    local ret = {""}
    for i = 1, str:utf8len() do
        local c = letters[str:utf8sub(i, i)]
        local list = {}
        t_util:IPairs(ret, function(str)
            t_util:IPairs(c or {}, function(char)
                table.insert(list, str .. char) 
            end)
        end)
        ret = #list>0 and list or ret
    end
    return ret
end

function PM:LetterFind(long, ori, letters)
    local list = self:LettersGet(long, letters)
    return #(list[1]) > 0 and t_util:IGetElement(list, function(long)
        return long:rfind_plain(ori:lower())
    end)
end



function PM:IsAllLetter(str)
    
    return str:match("^[a-zA-Z]+$")
end





function PM:Check()
    local ss = {}
    local function check(t)
        t_util:Pairs(t, function(k, v)
            if type(v) == "string" then
                for i = 1, v:utf8len() do
                    local char = v:utf8sub(i, i)
                    if not pinyin_first_map[char] and not ss[char] then
                        ss[char] = true
                    end
                end
            elseif type(v) == "table" then
                check(v)
            end
        end)
    end
    check(STRINGS.NAMES)
    local str = ""
    t_util:Pairs(ss, function(k)
        str = str .. k
    end)
    print(str)
end

function PM:print()
    local pinyin_len_list = {}
    t_util:Pairs(pinyin_char_map, function(pinyin, chars)
        local len = #pinyin
        if not pinyin_len_list[len] then
            pinyin_len_list[len] = {}
        end
        table.insert(pinyin_len_list[len], pinyin)
    end)
    t_util:Pairs(pinyin_len_list, function(len, list)
        table.sort(list)
        t_util:IPairs(list, function(pinyin)
            print(subfmt('{pinyin} = "{chars}",', {pinyin=pinyin, chars=pinyin_char_map[pinyin]}))
        end)
    end)
end

return PM