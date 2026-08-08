return {
    ID = "时光", 
    NAME = "时光宣告", 
    TIP = "时间就是生命！", 
    DEFAULT = { 
        
        COOKPOT = {
            HE = {
                ING = {"等待出餐！",
                       "饭点时间！", "生火做饭！"},
                ED = "{FOOD} 新鲜出炉！{ADJ}"
            },
            FIRE = {"", "", "", ""},
            WAY = {"", "", "", "", "", "", "", ""},
            ME = {"{FIRE}{WAY}{FOOD}已经出锅了,有人要尝尝吗？{ADJ}",
                  "{COOKPOT}里{WAY}的 {FOOD}再不吃就凉。{ADJ}",
                  "大老远就闻到了{FOOD}的味道，不枉浪费了那么多时间。{ADJ}",}
        },
        
        SKILLTREE = {
            I = "我",
            XP = "{PLAYER}余有 {XP} 的洞察点。",
            ACTIVATED = "{PLAYER}已经习得『{SKILL_NAME}』的能力。\n    ({SKILL_DESC})",
            ACTIVATABLE = "{PLAYER}的『{SKILL_NAME}』能力正待领悟。\n    ({SKILL_DESC})",
            UNACTIVATABLE = "{PLAYER}还未悟出『{SKILL_NAME}』的真谛。\n    ({SKILL_DESC})"
        },
        DEFEAT = "{NAME} 已被击败！",
        
        TREE = {
            SOME = "喏,这有 {COUNT} 个{NAME},不过有 {NUM} 个已经进入了成熟期。",
            ALL = "喏,这有 {COUNT} 个{NAME},他们已经进入了成熟期。"
        },
        
        PAPER = "喏,这里有 {COUNT} 个{NAME},这个不就是 {ITEM_NAME}吗？",
        
        COUNT = {
            ADJ = {
                ON = "『已激活』",
                OFF = "『未激活』"
            },
            ONE = {"喏,这里有{NAME} ", "喏,这不是{NAME}吗？"},
            MANY = "喏,我这边有 {COUNT} 个 {NAME}。",
            HERE = "喏,有 {COUNT} 个 {NAME}在我这。",
            MANY_HEA = "喏,这有 {COUNT} 个 {NAME}, 这个{NAME}还有 {HP} 生命呢。",
            ONE_HEA = "喏,这不是[{STAT}:{HP}/{MP}] {NAME} 吗？",
            ONE_BUNDLE = "喏,这里有{NAME},『{BUNDLE}』不是在里面吗？",
            MANY_BUNDLE = "喏,这边有 {COUNT} 个{NAME}, 『{BUNDLE}』不是在里面吗？",
            BUNDLE = "{COUNT}个{NAME}"
        },
        
        MEATRACK = {
            ADJ = {
                FULL = "已经完成了岁月的风化",
                FRESH = "还在等待时间的洗礼"
            },
            SOME = "看吧,这有 {COUNT} 个{NAME},其中 {NUM} 个{ADJ}。",
            ALL = "看吧,这有 {COUNT} 个{NAME},上面的食物都{ADJ}。"
        },
        
        HONEY = {
            ADJ = {
                FULL = "溢满了",
                HAVE = "有少许"
            },
            SOME = "看吧,这有 {COUNT} 个{NAME},有 {NUM} 个上面已经{ADJ}蜂蜜。",
            ALL = "看吧,这有 {COUNT} 个{NAME},上面都{ADJ}蜂蜜。"
        },
        
        CROP = {
            ADJ = {
                SEED = "刚刚种下。",
                GROW = "正在成长。",
                FULL = "步入成熟了。",
                OVER = "大得出奇！",
                ROT = "进入轮回了。"
            },
            DESCRIBE = "喏,这有 {COUNT} 颗{NAME},而有 {NUM} 颗{ADJ}",
            EQUAL = "喏,这有 {COUNT} 颗{NAME},它们全都{ADJ}"
        },
        
        PLANT = {
            ADJ = {
                IDLE = "待采集",
                DEAD = "待施肥"
            },
            DESCRIBE = "喏,这栽有 {COUNT} 个{NAME},且有 {NUM} 个{ADJ}。",
            EQUAL = "喏,这栽有 {COUNT} 个{NAME},且{ADJ}。",
            DEFAULT = "喏,这栽有 {COUNT} 个 {NAME}。"
        },
        
        SPIDERDEN = {
            ADJ = "三级",
            ONLY = "嘿,这里有个{ADJ}{NAME}！",
            EQUAL = {"嘿,这 {COUNT} 个{NAME}都到 {ADJ} 了！",
                     "嘿,这有 {COUNT} 个{ADJ}{NAME}呀！"},
            GREATER = "喏,这有 {COUNT} 个{NAME}, 且有 {NUM} 个 {NAME}是{ADJ}的。",
            LESS = "喏,这有 {COUNT} 个 {NAME}。"
        },
        
        DEER = "瞧我发现了 {COUNT} 只{NAME}, 还有 {NUM} 只长过鹿角呢！",
        
        PORTAL = {
            ON = "{NAME}已经启动,抓紧时间！",
            OFF = "快来启动这个{NAME}！"
        },
        
        FIRE = "咱家{NAME}燃起来了！ ",
        BURNT = "这个烧焦的{NAME} 没能挺过来......",
        
        PLAYER = {
            
            GREET = {"哟,这不是{PLAYER} 吗?", "{PLAYER}赫然出现在我身边。", "我与{PLAYER}在时间中相逢。",
                     "{PLAYER},你也在追赶时间吗？", "噢,我看到了{PLAYER}！",
                     "我遇到了这个时间线的{PLAYER}。 ", "很高兴能再次见到你,{PLAYER}"},
            
            GHOST = {
                WE = {"{PLAYER}, 我们来到了时间的终点！", "要准备重启时间线吗,{PLAYER}？",
                      "你还留有后手吗,{PLAYER}？"},
                ME = {"{PLAYER},能将我从逝去的时间中拉回来吗？", " {PLAYER},靠你来拯救时间了。",
                      "抱歉,{PLAYER},我被时间追上了。"},
                ENT = {"{PLAYER},你也没能逃脱时间的追逐吗？", "稍等, {PLAYER},我会重塑你的时间线的！",
                       "{PLAYER},没想到你的时间已经用光了。", "{PLAYER}现在是鬼魂时间。"}
            },
            
            ITEM = {"喏,{PLAYER},先别走, 这个 {ITEM_NAME} 给你。",
                    "等等, {PLAYER}, 不要忘了 {ITEM_NAME} ！",
                    "等等, {PLAYER},把这个 {ITEM_NAME}  带上呀！", " {PLAYER}等等,你还没拿 {ITEM_NAME}呢！"},
            
            ITEMS = {"喏,{PLAYER}, 先别走,这 {COUNT} 个 {ITEM_NAME} 给你拿着。",
                     "等等 {PLAYER}, 不要忘了这 {COUNT} 个 {ITEM_NAME} ！",
                     "等等,{PLAYER}, 把这 {COUNT} 个 {ITEM_NAME} 带上呀！ ",
                     " {PLAYER}等等,你还没拿这 {COUNT} 个 {ITEM_NAME} 呢！"}
        },
        
        HEATROCK = {"冻手的", "冰凉的", "常温的", "暖和的", "烫手的"},
        
        EQUIP = {
            SLOT = {
                HEAD = "头上戴的是",
                BODY = "身上穿着",
                HANDS = "正拿着",
                NECK = "佩戴了",
                BACK = "在背着",
                DEFAULT = "装备着",
                BODY_SKIN = "的衣服可是",
                HAND_SKIN = "手上还戴着",
                LEGS_SKIN = "穿了件",
                FEET_SKIN = "脚上穿着",
                BASE_SKIN = "拥有"
            },
            AVATAR = "{PLAYER}{ADJ}『{ITEM_NAME}』呢！"
        },
        
        SKIN = "这个 {RECIPE_NAME} 的『{SKIN}』皮肤我有呢。",
        
        RECIPE = {
            BUFFERED = "我已经打包好了 {RECIPE_NAME} 。", 
            PROTO = "我没有 {PROTOTYPER} 没有解锁 {RECIPE_NAME} 。", 
            HAVE = "我可以做 {RECIPE_NAME}。", 
            NEED = "我需要做个 {RECIPE_NAME}。" 
        },
        
        BUILD = {
            ONE = "这时候的我还需要{ITEM_NAME}才能{ACT}{CONTAINER_NAME}。",
            MANY = "这时候的我还需要 {NEED} / {COUNT} 个{ITEM_NAME}才能{ACT}{CONTAINER_NAME}。",
            OK = "我已经准备好{ACT}{CONTAINER_NAME}所需的 {COUNT} 个{ITEM_NAME}了。"
        },
        
        ITEM = {
            PAPER = {
                BLUEPRINT = "蓝图",
                SKETCH = "草图",
                TACKLESKETCH = "广告",
                ANNOUNCE = "喏,我这有 {COUNT} 个 {PAPER_NAME}, 这不是 {ITEM_NAME}吗？"
            },
            RECHARGE = {
                OVER = "喏，我的 {ITEM_NAME} 已经在等你了。",
                SOON = "喏，我的 {ITEM_NAME} 马上就好了。",
                LEFT = "喏，我的{ITEM_NAME}还有 {TIME} 的cd。"
            },
            I = {
                ONE = {
                    PERFECT = "喏,我有一个上好的 {ITEM_NAME}。",
                    PERCENT = {
                        FRESH = "喏,我有一个上好的 {ITEM_NAME}, 新鲜度还有 {PERCENT}。 ",
                        DURABILITY = "喏,我有一个上好的 {ITEM_NAME}, 耐久度还有 {PERCENT} 。"
                    },
                    BUNDLE = "喏,我有一个上好的 {ITEM_NAME} ,『{BUNDLE}』就在里面。 "
                },
                MANY = {
                    PERFECT = "喏,我有 {COUNT} 个 {ITEM_NAME}呢。",
                    PERCENT = {
                        FRESH = "喏,我有 {COUNT} 个 {ITEM_NAME}, 这个的新鲜度还有 {PERCENT} 。",
                        DURABILITY = "喏,我有 {COUNT} 个 {ITEM_NAME}, 这个的耐久度还有 {PERCENT} 。"
                    },
                    BUNDLE = "喏,我有 {COUNT} 个 {ITEM_NAME}, 『{BUNDLE}』就在这个里面。"
                }
            },
            WE = {
                ONE = {
                    PERFECT = "喏,这有个上好的 {ITEM_NAME} 就在在这个{CONTAINER_NAME}里。",
                    PERCENT = {
                        FRESH = "喏,这有个新鲜度 {PERCENT} 的 {ITEM_NAME} 就在这个{CONTAINER_NAME}里。",
                        DURABILITY = "喏,这有个耐久度 {PERCENT} 的 {ITEM_NAME}就在这个{CONTAINER_NAME}里。"
                    },
                    BUNDLE = "喏,这个{CONTAINER_NAME}里的{ITEM_NAME}包有『{BUNDLE}』。"
                },
                MANY = {
                    PERFECT = "喏,这有 {COUNT} 个 {ITEM_NAME} 就在这个{CONTAINER_NAME}里。",
                    PERCENT = {
                        FRESH = "喏,这有 {COUNT} 个 {ITEM_NAME} 在这个{CONTAINER_NAME}里,而这个的新鲜度是  {PERCENT} 。",
                        DURABILITY = "喏,这有 {COUNT} 个 {ITEM_NAME} 在这个{CONTAINER_NAME}里, 而这个的耐久度是 {PERCENT} 。"
                    },
                    BUNDLE = "喏,这个{CONTAINER_NAME}里有 {COUNT} 个 {ITEM_NAME} , 而『{BUNDLE}』就在这一个里。"
                }
            }
        },
        
        SPACE = {
            PLAYER = "我身上的空间还有 {COUNT} 格了。",
            INV = "我 {CONTAINER_NAME} 的空间还有 {COUNT} 格了。",
            CONTAINER = "我 {CONTAINER_NAME} 的空间还有 {COUNT} 格了。"
        },
        
        INGREDIENTS = {
            ONE = "{COUNT}个{ING_NAME}", 
            HAVE = { 
                MANY = { 
                    PROTO = "我做 {COUNT} 个{RECIPE_NAME}的{ING_NAME}足够了 , 但还需要{PROTOTYPER}来建立原型。", 
                    KNOWN = {"我做 {COUNT} 个{RECIPE_NAME}的 {ING_NAME} 足够了。",
                             "我的 {ING_NAME} 足够制作出 {COUNT} 个{RECIPE_NAME}了。"} 
                },
                ZERO = {
                    PROTO = "我做 {RECIPE_NAME} 的 {ING_NAME} 足够了,但还需要{PROTOTYPER}来建立原型。",
                    KNOWN = {"我做 {RECIPE_NAME} 的 {ING_NAME} 足够了。",
                             "我的 {ING_NAME} 足够制作出 {RECIPE_NAME}了。"}
                }
            },
            NEED = { 
                MANY = { 
                    PROTO = "这时候的我还要 {COUNT}个{ING_NAME} 才能在{PROTOTYPER}建立 {RECIPE_NAME} 的原型。", 
                    KNOWN = "这时候的我还要 {COUNT}个{ING_NAME} 才能制作 {RECIPE_NAME}。" 
                },
                ZERO = {
                    PROTO = "这时候的我还要 {ING_NAME} 才能在{PROTOTYPER}建立 {RECIPE_NAME} 的原型。",
                    KNOWN = "这时候的我还要 {ING_NAME} 才能制作 {RECIPE_NAME}。"
                },
                MORE = { 
                    PROTO = "这时候的我还要 {INGS_NAME} 才能在{PROTOTYPER}建立 {RECIPE_NAME} 的原型。",
                    KNOWN = "我需要 {INGS_NAME} 来制造 {RECIPE_NAME}。" 
                }
            }
        },
        
        GIFT = {
            CAN_OPEN = "希望这个礼物不是在浪费我的时间。",
            CANT_OPEN = "我上哪花时间找个科技来开礼物？"
        },
        
        PIN_OPEN = "要做什么？快抓紧时间！",
        
        DATE = "今昔且是 %Y年%m月%d日, 北京时间 %H:%M:%S ",
        
        SECOND = {
            ONLY = "距离明天到来还有 {TIME_TODAY} 秒。",
            TOTAL = "距离{PHASE_NAME}结束还要 {TIME_PHASE} 秒,距离明天到来还有 {TIME_TODAY} 秒。"
        },
        
        FPS = "我的分辨率：{WIDTH}x{HEIGHT} 刷新率：{FPS}帧。",
        
        POS = "我的空间坐标且是: ({X} , {Z})",
        
        WORLD_DAY = "这个服务器经历了 {DAY1} 天的时光,而我的时光只有 {DAY2} 天！",
        
        PING = {
            BEST = "(无延迟)时间不会为我停顿。",
            GOOD = "(低延迟:{PING}ms) 一切尽在掌控中。",
            NORMAL = "(普通延迟:{PING}ms) 时间并非一成不变。",
            BAD = "(高延迟:{PING}ms) 这里的时间并不通畅......",
            WORST = "(超高延迟:{PING}ms) 我的时间近乎停止了！"
        },
        
        MOON = {
            
            NEW = "新月,是否惦记着三影杰？",
            WAXINGCRESCENT = "娥眉月",
            FIRSTQUARTER = "上弦月",
            WAXINGGIBBOUS = "盈凸月",
            FULL = "月圆，是否惦记着格罗姆？",
            WANINGGIBBOUS = "亏凸月",
            LASTQUARTER = "下弦月",
            WANINGCRESCENT = "晦眉月",
            
            PREFIX = {"【也许是】", "【应该是】", "【肯定是】"},
            
            FIRST_NEW = "初来乍到,当心黑夜查理的爱抚哟！",
            FIRST_FULL = {"今晚可是月圆之夜,是否记得格罗姆呢？", "今晚可是月圆,是否惦记着格罗姆？"},
            
            ALTER_STRING = {"化月当空,启示大地。", "月神的目光注视着今晚的大地。",
                            "今晚的月光,将为地面带来不断的启迪。",
                            "瞧瞧今晚的月相盘都冻结了呢！"},
            NEW_STRING = {"今晚可是无月之夜,是否惦记着三影杰？"}, 
            FULL_STRING = {"今晚可是月圆之夜,是否惦记着格罗姆？"}, 
            
            MOON_STRING_DAYS = "今晚可是{PHASE1},还有 {DAYS_LEFT} 天 {PHASE2} ",
            MOON_STRING_DAY = "今晚可是{PHASE1}, 明晚 {PHASE2} "
        },
        
        SEASON = {"{SEASON}日时光只剩 {DAYS_LEFT} 天了。",
                  "时光只会在{SEASON}季停留 {DAYS_LEFT} 天了"},
        
        TEMPERATURE = {
            BURNING = "我要热死啦,快帮我扇扇风！",
            HOT = "我感觉好热,想要吃根雪糕！",
            WARM = "我有点热。",
            GOOD = "我感觉温度很舒适。",
            COOL = "我稍微有点冷,要穿厚一点了。",
            COLD = "我要冻成冰块了,火炉在哪里？",
            FREEZING = "我已经凝固了,救命！"
        },
        WORLDTEMP = {
            BURNING = "空调已经停止工作了！",
            HOT = "需要稍微开开空调吧！",
            WARM = "可能需要几台电风扇！",
            GOOD = "很适合安逸生活嬉戏玩耍！",
            COOL = "可以生个火堆！",
            COLD = "需要生个大火堆！",
            FREEZING = "……世界已经冰天雪地了！"
        },
        
        HUNGER = { 
            FULL = "高于75%..我完全饱了！", 
            HIGH = "55%..我可以吃一点！！", 
            MID = "35%..我肚子饿瘪了！！！", 
            LOW = "15%..我非常饿！！！！", 
            EMPTY = "低于15%..我马上要饿扑街了！！！！！" 
        },
        SANITY = {
            FULL = "高于75%..我的大脑在巅峰状态！", 
            HIGH = "55%..我感觉还不错！！", 
            MID = "35%..我有点焦虑！！！", 
            LOW = "15%..我感觉,这里有点疯狂！！！！", 
            EMPTY = "低于15%..啊哒,好疼！黑色恶魔在追我！！！！" 
        },
        HEALTH = {
            FULL = "100%..我去,血槽满了！",
            HIGH = "75%..我挂了一些彩！！",
            MID = "50%..我靠,严重挂彩！！！",
            LOW = "25%..血肉模糊,我已写好遗书！！！！",
            EMPTY = "低于25%..看管好我的财产！！！！！"
        },
        WETNESS = {
            FULL = "高于75%..完全湿身！！！！！", 
            HIGH = "55%..我湿透了,哇！背包好隔水我能进去么？", 
            MID = "35%..我很湿！我靠,背包也湿了！！", 
            LOW = "15%..我只湿了一小块,还不足为惧！", 
            EMPTY = "我有一点点潮湿..." 
        },
        BOAT = {
            FULL = "这艘船状况良好！", 
            HIGH = "这艘船仍然适航。", 
            MID = "这艘船有点破。", 
            LOW = "这艘船急需修理！", 
            EMPTY = "这艘船正在沉没！" 
        },
        WERENESS = {
            FULL = "开始变身！", 
            HIGH = "野兽出击！", 
            MID = "行动时刻！", 
            LOW = "诅咒渐弱。", 
            EMPTY = "变身结束。" 
        },
        
        NAUGHTY = {
            FULL = "快来了,淘气鬼！",
            HIGH = "坏家伙们蠢蠢欲动。",
            MID = "远处传来了奇怪的响声。",
            LOW = "和平与安宁。"
        },
        
        THIRST = {
            FULL = "喝饱了。", 
            HIGH = "唇齿生津。", 
            MID = "我需要补充水分。", 
            LOW = "唇干舌燥·····", 
            EMPTY = "不是饥荒, 是水荒。" 
        }
    },
    WILSON = { 
        HUNGER = {
            FULL = "吃太饱可不利于研究工作。",
            HIGH = "我吃够了,可以继续研究了。",
            MID = "早餐最应当讲究。",
            LOW = "我应该遵守科学的进餐时间。",
            EMPTY = "理论上,我将饿死。"
        },
        SANITY = {
            FULL = "我有了新的重大发现！",
            HIGH = "实验中必须保持全程精神贯注。",
            MID = "我的研究遭遇了瓶颈。",
            LOW = "犹如科学界难题......",
            EMPTY = "那是什么？会动的影子吗？"
        },
        HEALTH = {
            FULL = "我用科学的方式保证了身体的健康。",
            HIGH = "如何科学地防止伤口感染？",
            MID = "我需要一些科学的药物。",
            LOW = "这个实验非常伤身。",
            EMPTY = "我要为科学献身了......"
        },
        WETNESS = {
            FULL = "很不荣幸成为自己浸泡实验的实验对象...",
            HIGH = "如何科学地风干身体？",
            MID = "实验器材都浸水了...",
            LOW = "水的渗透测试。",
            EMPTY = "这是防潮实验。"
        },
        TEMPERATURE = {
            BURNING = "还没达到熔点。",
            HOT = "排汗也无法为我完全散热...",
            WARM = "喝水能让我舒服点。",
            GOOD = "我处在科学中的常温范围。",
            COOL = "我想我该冻手了...",
            COLD = "水的冰点。",
            FREEZING = "像极了绝对零度！"
        },
        BOAT = {
            FULL = "科学的海洋一望无际。", 
            HIGH = "我会征服大海的！", 
            MID = "我的船看起来漏洞百出。", 
            LOW = "水在不断挤进来...", 
            EMPTY = "真相石沉大海..." 
        }
    },
    WILLOW = { 
        HUNGER = {
            FULL = "柴焰满满,烈火熊熊！",
            HIGH = "难得吃这么好！",
            MID = "我对烤制的火候把握得非常好。",
            LOW = "随便烤点东西将就一下吧...",
            EMPTY = "我的肚子饿的像火烧一样难受！"
        },
        SANITY = {
            FULL = "我的心情就像盛开的烟火一样澎湃！",
            HIGH = "让我给这个世界添把火！",
            MID = "为什么不能一把火解决问题？",
            LOW = "我正火气上头！",
            EMPTY = "我要燃尽这破旧不堪的丑陋世界！"
        },
        HEALTH = {
            FULL = "生命之火的全盛时期！",
            HIGH = "感觉伤口火辣辣地痛。",
            MID = "火势渐弱。",
            LOW = "星星之火,亦可燎原！",
            EMPTY = "我终将归于大火！"
        },
        WETNESS = {
            FULL = "我真是受够了这场雨！",
            HIGH = "我完全生不起火了！",
            MID = "雨水令人生厌！",
            LOW = "稍微多烤一下就好了。",
            EMPTY = "这点水无法与火焰作对。"
        },
        TEMPERATURE = {
            BURNING = "化身火焰！",
            HOT = "与火共舞！",
            WARM = "燃起来！燃起来！",
            GOOD = "无聊的温度,无聊到没有火焰。",
            COOL = "该点火了。",
            COLD = "快,我需要火柴...或者柴火！",
            FREEZING = "这该死的温度竟然很难生火！"
        },
        BOAT = {
            FULL = "我为什么要来海上？", 
            HIGH = "没有一根木头是可以当柴火的,讨厌！", 
            MID = "就不能找点防水的燃料？", 
            LOW = "我就说不该上船的！", 
            EMPTY = "我诅咒你,海洋！" 
        }
    },
    WOLFGANG = { 
        HUNGER = {
            FULL = "这是强大的沃尔夫冈和他强大的胃！",
            HIGH = "沃尔夫冈战胜了晚餐！",
            MID = "沃尔夫冈要吃饱了才有力气。",
            LOW = "沃尔夫冈的肚子发出恐怖的隆隆声！",
            EMPTY = "肚子需要食物,沃尔夫冈在想办法了..."
        },
        SANITY = {
            FULL = "沃尔夫冈准备好颁奖了！",
            HIGH = "沃尔夫冈感觉精神有力！",
            MID = "沃尔夫冈好像看到了什么东西？",
            LOW = "沃尔夫冈被头疼打败了...",
            EMPTY = "周围都是怪物,沃尔夫冈好害怕..."
        },
        HEALTH = {
            FULL = "沃尔夫冈是优胜者！",
            HIGH = "不过是沃尔夫冈胳膊上的“功勋”罢了。",
            MID = "沃尔夫冈需要中场休息！",
            LOW = "朋友,帮沃尔夫冈包扎一下！",
            EMPTY = "裁判,不,帮帮沃尔夫冈！"
        },
        WETNESS = {
            FULL = "狡猾的雨打败了沃尔夫冈！",
            HIGH = "沃尔夫冈在水里使不上劲！",
            MID = "强者沐浴在大自然里。",
            LOW = "沃尔夫冈感受到了雨。",
            EMPTY = "丝毫不影响沃尔夫冈。"
        },
        FLEX = {
            FULL = "沃尔夫冈无比强壮！",
            HIGH = "沃尔夫冈感觉充满了干劲！",
            MID = "沃尔夫冈需要坚持锻炼！",
            LOW = "沃尔夫冈没有锻炼,沃尔夫冈的肌肉不见了！",
            EMPTY = "沃尔夫冈现在像纸片般脆弱..."
        },
        TEMPERATURE = {
            BURNING = "沃尔夫冈要中暑了！",
            HOT = "沃尔夫冈出了很多汗",
            WARM = "热身完毕！",
            GOOD = "沃尔夫冈体温正常。",
            COOL = "沃尔夫冈需要做个热身。",
            COLD = "寒风打不倒沃尔夫冈！",
            FREEZING = "嘶~~沃尔夫冈的胡子都冻住了！"
        },
        BOAT = {
            FULL = "沃尔夫冈有力气划船。", 
            HIGH = "沃尔夫冈是合格的水手！", 
            MID = "沃尔夫冈感觉船不太安全...", 
            LOW = "沃尔夫冈该怎么办？", 
            EMPTY = "沃尔夫冈能游回去吗？" 
        }
    },
    WX78 = { 
        HUNGER = {
            FULL = "  能源：已满！",
            HIGH = "  能源：充足。 ",
            MID = "  能源：待补充。 ",
            LOW = "  能源：不足！",
            EMPTY = "  能源：告罄！"
        },
        SANITY = {
            FULL = "  已达到最佳计算性能。",
            HIGH = "  移情模块已弹出。",
            MID = "  高速运转中... ",
            LOW = "  系统过载！",
            EMPTY = "  视觉模块失真。 "
        },
        HEALTH = {
            FULL = "  机体状况：完好！ ",
            HIGH = "  装甲外壳出现裂痕。 ",
            MID = "  正在检索修复程序... ",
            LOW = "  需要紧急维修！ ",
            EMPTY = "  严重损坏,即将关机！ "
        },
        WETNESS = {
            FULL = "  机体正在锈蚀！ ",
            HIGH = "  严重短路！ ",
            MID = "  水位升高！ ",
            LOW = "  机体防水性：0 ",
            EMPTY = "  部件受潮。 "
        },
        ELECTRIC = {
            FULL = " 最终版本！",
            HIGH = " 功能更新。",
            MID = " 程序加载中。",
            LOW = " 初始化运行。",
            EMPTY = " 进程已停。"
        },
        TEMPERATURE = {
            BURNING = " 高温过载！ ",
            HOT = " 要启动冷凝！ ",
            WARM = " 机体正在升温。 ",
            GOOD = " 系统已恒温。 ",
            COOL = " 冷却加速。",
            COLD = " 硬件温度过低。 ",
            FREEZING = " 部分硬件失去响应... "
        },
        BOAT = {
            FULL = " 海上交通工具。 ", 
            HIGH = " 我征服其他大陆的必要途径。 ", 
            MID = " 材质偏弱。 ", 
            LOW = " 缺乏维护。 ", 
            EMPTY = " 准备逃生。 " 
        }
    },
    WICKERBOTTOM = { 
        HUNGER = {
            FULL = "食用过度可能引起消化不良。",
            HIGH = "按时进餐是我的养生之道。",
            MID = "通常这个时候我会吃个下午茶。",
            LOW = "精神的粮食并不能填补我实质的胃,亲爱的。",
            EMPTY = "天呐,我饿得头晕眼花！"
        },
        SANITY = {
            FULL = "我现在思维非常活跃,感觉可以再写一本书！",
            HIGH = "要不听我讲个故事,亲爱的？",
            MID = "呼~看这么长时间的书,该放松放松了。",
            LOW = "啧,这些麻烦事看起来比学术问题更难解决。",
            EMPTY = "我的精神世界正在分崩离析！"
        },
        HEALTH = {
            FULL = "在健康方面我还是有些研究的,亲爱的。",
            HIGH = "虽然是小伤口,但如果不及时处理可能会导致恶化呢。",
            MID = "有些大的创伤,希望不会留下后遗症...",
            LOW = "噢,也许我需要更专业的医疗手段...",
            EMPTY = "看来我人生也将迎来终章..."
        },
        WETNESS = {
            FULL = "这样下去我恐怕要犯风寒了....",
            HIGH = "浑身是水让我坐立难安！",
            MID = "雨总是这般充满生机...和潮湿。",
            LOW = "不要忘记带伞,亲爱的。",
            EMPTY = "微微潮湿,可不能让书籍受潮了。"
        },
        TEMPERATURE = {
            BURNING = "我应该是中暑了...",
            HOT = "我热得无法安心看书。",
            WARM = "心静自然凉。",
            GOOD = "适合大部分生物生存的温度,这一般叫常温。",
            COOL = "我小心着凉,亲爱的。",
            COLD = "我这把老骨头可不能再受冻了。",
            FREEZING = "雪上加霜..."
        },
        BOAT = {
            FULL = "书籍是人类进步的船只。", 
            HIGH = "这让我增长了不少见识。", 
            MID = "船只的结构变得逐渐不稳。", 
            LOW = "我需要一些简单有效的修船方法！", 
            EMPTY = "我将随着我的知识沉入大海..." 
        }
    },
    WES = { 
        HUNGER = {
            FULL = "*拍拍肚子*",
            HIGH = "*干劲十足*",
            MID = "*思考晚餐*",
            LOW = "*揉揉肚子*",
            EMPTY = "*有气无力*"
        },
        SANITY = {
            FULL = "*欢庆*",
            HIGH = "*挥手*",
            MID = "*嗅花*",
            LOW = "*无采*",
            EMPTY = "*头痛*"
        },
        HEALTH = {
            FULL = "*撸起袖子*",
            HIGH = "*挥挥拳头*",
            MID = "*检查伤势*",
            LOW = "*面色苍白*",
            EMPTY = "*摇摇欲坠*"
        },
        WETNESS = {
            FULL = "*脸上抹水*",
            HIGH = "*撑空气伞*",
            MID = "*衣服拧水*",
            LOW = "*寻找遮蔽*",
            EMPTY = "*双手遮头*"
        },
        TEMPERATURE = {
            BURNING = "*萎靡*",
            HOT = "*擦汗*",
            WARM = "*扇风*",
            GOOD = "*惬意*",
            COOL = "*哈气*",
            COLD = "*发抖*",
            FREEZING = "*蜷缩*"
        },
        BOAT = {
            FULL = "*得意*", 
            HIGH = "*眺望*", 
            MID = "*掌舵*", 
            LOW = "*修理*", 
            EMPTY = "*焦急*" 
        }
    },
    WAXWELL = { 
        HUNGER = {
            FULL = "刚享用了一顿上等盛宴,哼！",
            HIGH = "来一份精致的餐后甜点！",
            MID = "我没心思多吃一餐,哼！",
            LOW = "服务员,上菜！",
            EMPTY = "我要申请救济金！"
        },
        SANITY = {
            FULL = "我成功的大赚了一笔,哼！",
            HIGH = "不要小看我的商业头脑,哼！",
            MID = "风险越大,收益越大！",
            LOW = "这该死的涨幅波动！",
            EMPTY = "不！我要破产了！"
        },
        HEALTH = {
            FULL = "身体是经商的本钱。",
            HIGH = "我预留了不少资金...和生命。",
            MID = "我可不希望拿我的生命去打水漂。",
            LOW = "留得青山在,不怕没柴烧！",
            EMPTY = "我血本无归..."
        },
        WETNESS = {
            FULL = "谁也无法逃离商业洪流的席卷！",
            HIGH = "阴霾迟迟不肯散去。",
            MID = "我感受到了真正的流水,而不是资金的流动！",
            LOW = "被雨水冲击的行业。",
            EMPTY = "这点风险犹如雨滴,我还可以接受。"
        },
        TEMPERATURE = {
            BURNING = "我的股就没这么热过！",
            HOT = "我的身体也十分火热！",
            WARM = "热门项目！",
            GOOD = "是个不错的舒适圈。",
            COOL = "生意转凉了啊...",
            COLD = "产业冰封期...",
            FREEZING = "我的资金都被冻结了..."
        },
        BOAT = {
            FULL = "我新开发的外贸行业！", 
            HIGH = "希望不会遇见海盗。", 
            MID = "我早说过我需要一艘更大的商业游轮！", 
            LOW = "赶紧拯救落水行业吧！", 
            EMPTY = "我的投入将石沉大海..." 
        }
    },
    WEBBER = { 
        HUNGER = {
            FULL = "我们吃饱了,我们不吃了。", 
            HIGH = "我们不想吃蔬菜...", 
            MID = "我们想吃点零食。", 
            LOW = "我们的肚子咕咕叫了。", 
            EMPTY = "呜呜,我们好饿！" 
        },
        SANITY = {
            FULL = "我们喜欢大家,大家都喜欢！", 
            HIGH = "太好玩了！", 
            MID = "我们需要歇一会。", 
            LOW = "我们的头好痛！", 
            EMPTY = "你们在哪？不要丢下我们！" 
        },
        HEALTH = {
            FULL = "我们的皮毛异常坚韧！", 
            HIGH = "痛痛飞~~", 
            MID = "可是我们不想吃药...", 
            LOW = "噢,我们伤得很重！", 
            EMPTY = "谁来救救我们,呜呜呜！！" 
        },
        WETNESS = {
            FULL = "我们的身体湿透了...", 
            HIGH = "我们没有地方可以躲雨...", 
            MID = "蜘蛛网也挡不住雨水...", 
            LOW = "妈妈说过淋雨不健康。", 
            EMPTY = "我们喜欢小雨！" 
        },
        TEMPERATURE = {
            BURNING = "我们需要一个阴凉的地方...",
            HOT = "我们可以吃个冰激凌吗？",
            WARM = "我们感觉有点热.",
            GOOD = "我们很适应这温度！",
            COOL = "蜘蛛毛没有想象的那么保暖呢。。。",
            COLD = "我们需要穿得再厚一点。",
            FREEZING = "我们想要火炉！"
        },
        BOAT = {
            FULL = "哇,是我们的大船！", 
            HIGH = "我们现在是船长了！", 
            MID = "我们需要在船上待很久吗？", 
            LOW = "我们该怎么做？", 
            EMPTY = "呜~~我们在水里漂不起来！" 
        }
    },

    WINONA = { 
        HUNGER = {
            FULL = "除非可以午休,否则不允许吃这么饱！",
            HIGH = "吃饱了就有干劲工作！",
            MID = "下班时间,吃饭时间！",
            LOW = "饿着肚子成不了大事。",
            EMPTY = "这是在剥削员工！"
        },
        SANITY = {
            FULL = "我喜欢享受通过自己双手劳动挣来的成果。",
            HIGH = "一天不干活我浑身没劲。",
            MID = "干活的时候要保持极高的专注！",
            LOW = "我遇上大麻烦了！",
            EMPTY = "我好像看到了查理,是你吗？"
        },
        HEALTH = {
            FULL = "我的身体如钢铁般硬朗！",
            HIGH = "这疼痛感还不如锻炉中的火强烈。",
            MID = "这会算我工伤吗？",
            LOW = "如今沦落到我需要被维修了吗？",
            EMPTY = "这次怕是没法完工了..."
        },
        WETNESS = {
            FULL = "世界正在被冲洗。",
            HIGH = "雨太大了,工人们不能在这种环境下工作！",
            MID = "我可以淋雨,但是这些精密零件不行！",
            LOW = "雨变大之前最好可以完工。",
            EMPTY = "我刚挥了把汗水而已。"
        },
        TEMPERATURE = {
            BURNING = "我就想高炉中被煅烧的金属！",
            HOT = "感觉比打铁时还难受...",
            WARM = "呼~这时候适合来一杯冷饮！",
            GOOD = "就像是温室。",
            COOL = "天气转凉了,注意保暖。",
            COLD = "这么冷就算是机器一时半会也转不起来吧...",
            FREEZING = "冷风刺进了我的心里！"
        },
        BOAT = {
            FULL = "我至少是个可靠的大副。", 
            HIGH = "吹吹海风,一天的疲劳都消失了。", 
            MID = "船上的工作都可以交给我。", 
            LOW = "船修一下的话还可以维持一段时间。", 
            EMPTY = "准备撤离！" 
        }
    },
    WARLY = { 
        HUNGER = {
            FULL = "我吃这么饱还怎么试菜？", 
            HIGH = "吃饱了,今天这餐非常合我胃口。", 
            MID = "我的肚子已经在催我吃东西了。", 
            LOW = "人在饿的时候会食欲大振。", 
            EMPTY = "我就是饿死也不能糟蹋这食材！" 
        },
        SANITY = {
            FULL = "我今天又发现了一个新食谱！", 
            HIGH = "新食材非常美味呢！", 
            MID = "我应该吃点好吃的,让自己开心起来。", 
            LOW = "心情不好,只能乱炖了。", 
            EMPTY = "我的脑子就像一盘黑暗料理..." 
        },
        HEALTH = {
            FULL = "要有健康的身体才能尝遍百味。", 
            HIGH = "我的身体需要调养一番。", 
            MID = "我需要大补一餐！", 
            LOW = "噢天哪,不知道我在敌人眼中是什么食物？", 
            EMPTY = "这恐怕是我的最后一餐了..." 
        },
        WETNESS = {
            FULL = "我像是泡在一大锅汤里。", 
            HIGH = "水会把食材泡坏的！", 
            MID = "噢,我的香料包也进水了！", 
            LOW = "菜里可不能随意兑水。", 
            EMPTY = "部分食材需要保留住水分。" 
        },
        TEMPERATURE = {
            BURNING = "我中暑了,需要冰块来降温！",
            HOT = "喝点冷饮降降暑。",
            WARM = "现在可以吃点凉菜。",
            GOOD = "温度正好,今天想吃点什么？",
            COOL = "菜凉的有点快。",
            COLD = "我抖得厉害,可惜没带调酒杯。",
            FREEZING = "我被冰镇了！"
        },
        BOAT = {
            FULL = "我的厨艺将名扬四海！", 
            HIGH = "晚宴给你们做海鲜大餐。", 
            MID = "到处都是海洋食材的腥味。", 
            LOW = "船上乱成了一锅粥！.", 
            EMPTY = "我怕该不会要去喂鱼了吧？" 
        }
    },
    WALANI = {
        HUNGER = {
            FULL = "嗯,那是在天堂做的一顿饭。", 
            HIGH = "我还可以去吃点小吃。", 
            MID = "食物,食物,食物！", 
            LOW = "我的肚子会爆炸！", 
            EMPTY = "请……我什么都可以吃！" 
        },
        SANITY = {
            FULL = "没有什么比冲浪更能让我保持清醒。", 
            HIGH = "海浪在呼唤我。", 
            MID = "我的头越来越晕了。", 
            LOW = "啊~ 我需要我的冲浪板！", 
            EMPTY = "那些是什么……东西！？" 
        },
        HEALTH = {
            FULL = "从未有如此美好的感觉！", 
            HIGH = "只有几处划痕,不必大惊小怪的。", 
            MID = "我可以用一些治疗药膏！", 
            LOW = "感觉就像我的内心刚刚放弃了我。", 
            EMPTY = "我身上的每一根骨头都断了！" 
        },
        WETNESS = {
            FULL = "我彻底湿透了！", 
            HIGH = "我的衣服似乎很湿。", 
            MID = "我可能很快就会需要一条毛巾。", 
            LOW = "一点点水永远不会使任何人受伤。", 
            EMPTY = "我看到风暴即将来临！" 
        }
    },
    WOODLEGS = {
        HUNGER = {
            FULL = "哎呀,那真是一顿美餐,女士！", 
            HIGH = "我的肚子很饱。", 
            MID = "这是我每天吃饭的时间。", 
            LOW = "是的！ 你们这群蠢货,我哪里来的食物！？", 
            EMPTY = "我快饿死了！" 
        },
        SANITY = {
            FULL = "是的,大海,她是个美女！", 
            HIGH = "是时候出海了！", 
            MID = "想念我的海...", 
            LOW = "不记得我上次去航海是什么时候了。", 
            EMPTY = "我是一个挥舞着弯刀的海盗船长,而不是一个陆上的笨蛋！" 
        },
        HEALTH = {
            FULL = "哎呀,我是个难对付的疯子！", 
            HIGH = "这就是你们得到的全部吗？", 
            MID = "我还没有放弃！", 
            LOW = "伍德莱格不是懦夫！", 
            EMPTY = "是！ 你赢了,混蛋！" 
        },
        WETNESS = {
            FULL = "我的骨头都湿透了！", 
            HIGH = "我喜欢我的水留在我的船里。", 
            MID = "我的海盗衬衫被水打了。", 
            LOW = "我的裤子都湿透了！", 
            EMPTY = "哎呀！一场风暴正在酝酿之中。" 
        }
    },
    WILBUR = {
        HUNGER = {
            FULL = "*跳来跳去拍手*", 
            HIGH = "*开心地拍手*", 
            MID = "*揉揉肚子*", 
            LOW = "*悲伤的表情揉肚子*", 
            EMPTY = "OOAOE! *擦得很厉害*" 
        },
        SANITY = {
            FULL = "*敲敲脑袋*", 
            HIGH = "*竖起大拇指*", 
            MID = "*看起来很害怕*", 
            LOW = "*令人难以忘怀的尖叫*", 
            EMPTY = "OOAOE! OOOAH!" 
        },
        HEALTH = {
            FULL = "*用双手捶胸*", 
            HIGH = "*磅胸*", 
            MID = "*温柔地揉搓缺失的毛皮*", 
            LOW = "*一瘸一拐*", 
            EMPTY = "OAOOE! OOOOAE!" 
        },
        WETNESS = {
            FULL = "*打喷嚏*", 
            HIGH = "*双臂摩擦*", 
            MID = "Ooo! Ooae!", 
            LOW = "Oooh?", 
            EMPTY = "Ooae Oooh Oaoa! Ooooe." 
        }
    },
    
    WORMWOOD = {
        HUNGER = {
            FULL = "肚子,饱了！",
            HIGH = "肚子,舒服。",
            MID = "需要,食物。",
            LOW = "叶子,枯黄。",
            EMPTY = "蔫蔫的..."
        },
        SANITY = {
            FULL = "好多,新朋友！",
            HIGH = "太阳,开花！",
            MID = "需要,新朋友。",
            LOW = "朋友,不高兴...",
            EMPTY = "可怕,影子！"
        },
        HEALTH = {
            FULL = "生长,茂盛！",
            HIGH = "需要,光合作用！",
            MID = "噢,痛！",
            LOW = "需要,朋友帮助！",
            EMPTY = "要枯萎了！"
        },
        WETNESS = {
            FULL = "朋友说,水太多了！",
            HIGH = "更多的水！",
            MID = "很多的水！",
            LOW = "朋友也需要浇水。",
            EMPTY = "水,喜欢！"
        },
        TEMPERATURE = {
            BURNING = "枯萎了...",
            HOT = "朋友,我需要浇水！",
            WARM = "树朋友可以遮挡太阳。",
            GOOD = "舒服！",
            COOL = "朋友也觉得有点冷。",
            COLD = "感觉有点硬邦邦...",
            FREEZING = "冷！难受！"
        },
        BOAT = {
            FULL = "水上漂浮的木头！", 
            HIGH = "我应该也可以在水上漂吧？", 
            MID = "木头在水上飘啊飘。", 
            LOW = "水进到水上漂的木头里了。", 
            EMPTY = "水上漂的木头在下沉！" 
        }
    },
    WURT = { 
        HUNGER = {
            FULL = "格勒,吃不下了。",
            HIGH = "我吃饱了,不知道王吃饱了吗？",
            MID = "格勒,我想吃沼泽味的果子。",
            LOW = "没找到可以吃的果子...",
            EMPTY = "鱼人饿得要翻肚皮了,格鲁特..."
        },
        SANITY = {
            FULL = "我是童话里的公主,浮浪噗！",
            HIGH = "我需要学习鱼人的皇室礼仪吗？",
            MID = "格勒, 想听薇克巴德女士讲故事。",
            LOW = "荆棘的问题......我是说棘手。",
            EMPTY = "格鲁特,好狡猾的影子！"
        },
        HEALTH = {
            FULL = "鱼人也有坚硬的鳞片,浮浪噗！",
            HIGH = "沾点水就好了,浮浪噗。",
            MID = "格勒,掉了好多鳞片...",
            LOW = "浮浪噗,帮帮鱼人！",
            EMPTY = "格鲁,我还不想变成砧板上的鱼肉..."
        },
        WETNESS = {
            FULL = "格鲁特,像是水的王国。",
            HIGH = "鱼得水,浮浪噗",
            MID = "格勒,好天气！",
            LOW = "是雨,浮浪噗！",
            EMPTY = "鳞片还需要更多湿润。"
        },
        TEMPERATURE = {
            BURNING = "鱼不能离开水...",
            HOT = "我想跳进水里,格勒...",
            WARM = "鳞片有点干燥。",
            GOOD = "浮浪噗,很好！",
            COOL = "沼泽常年这么阴冷。.",
            COLD = "格朗皮,鳞片并不能御寒...",
            FREEZING = "快变成冻鱼了,格鲁特..."
        },
        BOAT = {
            FULL = "无鳞朋友靠这个在水上移动。", 
            HIGH = "感觉就像在陆地上一样。", 
            MID = "无鳞朋友说不要让水进来。", 
            LOW = "我觉得我更适合在水里游泳。", 
            EMPTY = "我可以游回去,浮浪噗。" 
        }
    },
    WORTOX = { 
        HUNGER = {
            FULL = "吃太饱了可不方便恶作剧,哼哼！",
            HIGH = "纵使凡粮有千万斗，难填恶魔贪欲之口！",
            MID = "本恶魔现在胃口大开,哼哼！",
            LOW = "凡人,还不向本恶魔纳贡？哼哼！",
            EMPTY = "不知为何,你的灵魂看起来非常......美味？"
        },
        SANITY = {
            FULL = "没有什么可以束缚住一个向往自由的恶魔,哼哼！",
            HIGH = "小恶魔快活在人间,恶作剧玩法有万千！",
            MID = "凡人,快取悦我,哼哼！",
            LOW = "此刻正应当去找点乐子！",
            EMPTY = "被吞噬的灵魂正在撕裂我的大脑！"
        },
        HEALTH = {
            FULL = "恶魔之躯可不是凡人能比的,哼哼！",
            HIGH = "一点灵魂就能解决了,哼哼！",
            MID = "倘若尔妄趁我虚，便以尔魂祭我躯！",
            LOW = "我的躯体残破不堪了,哼哼！",
            EMPTY = "我的灵魂将要从躯体里解放出来了,哼哼！"
        },
        WETNESS = {
            FULL = "大雨不停歇,麻烦不暇接！",
            HIGH = "用凡人的话来说,我像只落汤鸡,哼哼！",
            MID = "恶魔的躯体也将湿透,哼哼！",
            LOW = "老天也在对本恶魔恶作剧吗？哼哼！",
            EMPTY = "小雨可挡不住恶作剧的脚步,哼哼！"
        },
        TEMPERATURE = {
            BURNING = "我感觉来到了灼热的地狱！",
            HOT = "恶魔的身体就像恶魔的心一般炙热！",
            WARM = "不如哪凉快哪待着去。",
            GOOD = "凡间的气候非常舒适呢,呼呼！",
            COOL = "凉风夜渐起,落寞我心惜。",
            COLD = "嘶嘶~真羡慕克劳斯的厚毛皮...",
            FREEZING = "这般寒冷怕是坎普斯也受不了吧？"
        },
        BOAT = {
            FULL = "远渡重洋,远走他乡！", 
            HIGH = "恶魔要去寻找海洋的宝藏了,呼呼！", 
            MID = "不要磕坏了本恶魔的船舰,哼哼！", 
            LOW = "凡间的船只弱不禁风,哼哼！", 
            EMPTY = "本恶魔要去海底探索一番了,哼哼！" 
        }
    },
    WANDA = { 
        HUNGER = {
            FULL = "饭饱,可知过犹不及？", 
            HIGH = "尚饱,且待酒过三巡。", 
            MID = "半饱,画饼亦能充饥。", 
            LOW = "未饱,稀食并不果腹。", 
            EMPTY = "不饱,饥渴恍若饿殍..." 
        },
        SANITY = {
            FULL = "这时的我和世界都是完整的。", 
            HIGH = "用时间来见证真理！", 
            MID = "我还有足够的时间去处理问题。", 
            LOW = "时间此刻彷佛破碎...", 
            EMPTY = "我仿佛看到了时间的尽头..." 
        },
        HEALTH = {
            FULL = "青春须为早,岂能长少年？", 
            HIGH = "乍见翻疑梦,相悲各问年。", 
            MID = "光景不待人,须臾发成丝。", 
            LOW = "欲买桂花同载酒,终不似,少年游。", 
            EMPTY = "若再许我少年时,一两黄金一两风！" 
        },
        WETNESS = {
            FULL = "骤雨倾盆天上下,洪涛姿势扰人家。", 
            HIGH = "林花谢了春红,太匆匆,无奈朝来寒雨晚来风。", 
            MID = "楼头残梦五更钟,花底离情三月雨。", 
            LOW = "有人卧床枕听雨,有人携囊冲雨行。", 
            EMPTY = "细雨湿衣看不见,闲花落地听无声。" 
        },
        TEMPERATURE = {
            BURNING = "热得时间都快被扭曲了！",
            HOT = "我竟到达了那个热量的临界点！",
            WARM = "这个时候的温度有些高啊...",
            GOOD = "时节刚好！",
            COOL = "钟表有时也是这么冰冷。",
            COLD = "这寒冷恐怕会导致我的钟走慢一秒！",
            FREEZING = "时间都快凝固了！"
        },
        BOAT = {
            FULL = "这是船最初的模样。", 
            HIGH = "我的船会在岁月中摆渡。", 
            MID = "时间也会令船磨损。", 
            LOW = "修好的船,会是最初的那个船吗？", 
            EMPTY = "我将掉进时间的洪流中..." 
        }
    },
    WALTER = {
        HUNGER = {
            FULL = "吃的太饱了,松树先锋队集合午休。", 
            HIGH = "吃完了就有力气搭帐篷了。", 
            MID = "我想烤个棉花糖。", 
            LOW = "沃比,零食在你那吗？", 
            EMPTY = "我感到营养的匮乏了..." 
        },
        SANITY = {
            FULL = "松树先锋队勇于探索各种奇闻怪谈！", 
            HIGH = "嘿嘿,给你讲个恐怖的故事！", 
            MID = "我遇到了一些未曾解决过的难题...", 
            LOW = "我好像看到了一些怪谈中的影子？", 
            EMPTY = "那些影子看起来好酷哦！" 
        },
        HEALTH = {
            FULL = "松树先锋队在野外会时刻保持好健康。", 
            HIGH = "松树先锋队拥有最好的野外适应能力。", 
            MID = "松树先锋队队长兼有保护好大家的职责。", 
            LOW = "我还可以坚持,幸亏我有野外救助勋章。", 
            EMPTY = "如果我活下来,说不定还能获得死里逃生勋章呢！" 
        },
        WETNESS = {
            FULL = "准备好面对山洪了吗,沃比？", 
            HIGH = "我担心我抓不住我的弹弓。", 
            MID = "瞧,连沃比都湿完了！", 
            LOW = "我应该搭个避雨棚。", 
            EMPTY = "一丝丝凉意。" 
        },
        WOBY = {
            FULL = "吃饱了向前冲吧,姑娘！", 
            MID = "在找吃的吗,姑娘？", 
            LOW = "要来点零食吗,姑娘？" 
        },
        TEMPERATURE = {
            BURNING = "沃比,你还有水吗...",
            HOT = "我的沙漠手册可以告诉我该怎么做...",
            WARM = "我们可以搭建一个遮阳棚。",
            GOOD = "冒险的好气候！",
            COOL = "有人讲了个冷笑话吗？",
            COLD = "抱着沃比也许暖和点。",
            FREEZING = "我带了极地徽章,却没带棉袄..."
        },
        BOAT = {
            FULL = "走吧沃比,我有一张海洋宝藏图。", 
            HIGH = "我早就拿过水手徽章了。", 
            MID = "你听过海洋怪谈吗？", 
            LOW = "什么抓住了我的脚？噢,是渗进来的海水！", 
            EMPTY = "看来我们要成为下一则海洋怪谈了,沃比。" 
        }
    },

    WONKEY = {
        HUNGER = {
            FULL = "哦哦哦 咦可！",
            HIGH = "咦可咦齐咦 哦哦哦。",
            MID = "哦哦哦哦咦齐 哦哦哦！",
            LOW = "咦哦哦哦 咦可哦哦哦齐。",
            EMPTY = "咦哦哦哦哦哦哦可。"
        },
        SANITY = {
            FULL = "咦哦哦哦齐 哦咦齐咦齐。",
            HIGH = "咦可 咦可哦哦哦！",
            MID = "哦哦哦可 咦齐 哦哦哦齐。",
            LOW = "哦哦哦哦哦哦 哦咦齐。",
            EMPTY = "咦哦哦哦。"
        },
        HEALTH = {
            FULL = "哦哦哦！",
            HIGH = "咦咦。",
            MID = "哦哦哦咦。",
            LOW = "哦哦哦哦咦可！",
            EMPTY = "哦咦！"
        },
        WETNESS = {
            FULL = "哦哦哦哦哦哦可 哦咦。",
            HIGH = "咦齐 哦哦哦齐哦咦。",
            MID = "哦哦哦可哦哦哦齐！",
            LOW = "哦哦哦可 哦哦哦可咦齐.",
            EMPTY = "咦 哦咦哦哦哦。"
        },
        TEMPERATURE = {
            BURNING = "哦咦 哦哦哦可咦。",
            HOT = "咦咦,咦可！",
            WARM = "哦哦哦齐哦咦 咦可 哦咦！",
            GOOD = "咦哦哦哦齐。",
            COOL = "咦可。",
            COLD = "咦可咦齐 哦哦哦。",
            FREEZING = "咦咦 哦咦齐 哦哦哦！"
        },
        BOAT = {
            FULL = "哦哦哦哦哦哦可咦咦！", 
            HIGH = "哦哦哦 咦齐。", 
            MID = "咦 哦哦哦咦齐。", 
            LOW = "咦 咦齐 哦哦哦齐。", 
            EMPTY = "咦可哦咦齐 哦咦可 咦。" 
        }
    },
    
    WATHGRITHR = { 
        HUNGER = {
            FULL = "感激乌尔的馈赠！", 
            HIGH = "这是来自战场的丰收！",
            MID = "我希望在演出前还能再吃一顿。",
            LOW = "我的胃也需要一场战斗！",
            EMPTY = "壮志饥餐胡虏肉,笑谈渴饮匈奴血！"
        },
        SANITY = {
            FULL = "我将被授予里格般的荣耀！", 
            HIGH = "奥丁的圣光照耀着我！", 
            MID = "霍尔德的黑暗将要降临！", 
            LOW = "我会拿出瓦尔哈拉英雄般的意志！", 
            EMPTY = "洛基正企图侵蚀我的灵魂！" 
        },
        HEALTH = {
            FULL = "舞台开幕！！",
            HIGH = "不过是小小插曲。",
            MID = "我有来自乌尔的勇气！", 
            LOW = "我誓死捍卫众神的荣耀！",
            EMPTY = "戏剧...终有落幕..."
        },
        WETNESS = {
            FULL = "我像沉入了尼奥尔德之海！", 
            HIGH = "托尔在用暴雨阻挠我的战斗！", 
            MID = "雨水会让战士的兵甲锈蚀！",
            LOW = "我将披着弗雷的雨水战斗！", 
            EMPTY = "区区水滴,不影响战斗！"
        },
        INSPIRATION = {
            FULL = "战争进行曲！",
            HIGH = "布拉奇之声！", 
            MID = "以提尔之名！", 
            LOW = "战曲初鸣！",
            EMPTY = "我的歌喉需要一场激战！"
        },
        TEMPERATURE = {
            BURNING = "堪比沐浴在苏尔特尔的火焰中！", 
            HOT = "温度甚至超过了我战斗的热情！",
            WARM = "正打得火热！",
            GOOD = "狩猎时节！",
            COOL = "乌尔之冬降临！", 
            COLD = "比众神的北方更加寒冷！",
            FREEZING = "斯卡蒂降下了神罚！" 
        },
        BOAT = {
            FULL = "维京人是天生的水手！", 
            HIGH = "今晚吃海肉！", 
            MID = "维京人应该珍惜她的战船！。", 
            LOW = "坚持住,我的战船！", 
            EMPTY = "我将要面对的是埃吉尔的海洋！" 
        }
    },
    WENDY = {
        HUNGER = {
            FULL = "肚子是饱的,心却是空的...",
            HIGH = "我吃不吃都无所谓了...",
            MID = "能给阿比盖尔也来一份吗？",
            LOW = "阿比盖尔是我的心灵粮食。",
            EMPTY = "我会变成阿比盖尔那样吗？"
        },
        SANITY = {
            FULL = "姐姐的笑是我最值得高兴的事！",
            HIGH = "吾与阿比孰美？",
            MID = "世界要开始凋零了吗？",
            LOW = "我的精神也随着世界开始下沉。",
            EMPTY = "我无法忘却失去阿比盖尔的那个下午！"
        },
        HEALTH = {
            FULL = "花开正艳！",
            HIGH = "我不会再做温室的花朵了！",
            MID = "不,阿比,我还可以继续！",
            LOW = "我要用余生所有的时光来守护阿比盖尔！",
            EMPTY = "花这是要枯萎了吗？"
        },
        WETNESS = {
            FULL = "我被世界的泪水所淹没。",
            HIGH = "世界怎会如此悲怆？",
            MID = "天在替温蒂哭泣。",
            LOW = "这是雨水还是眼泪？",
            EMPTY = "你能感受到雨水吗,阿比盖尔？"
        },
        ABIGAIL = {
            FULL = "阿比盖尔,揍他！",
            HIGH = "即使玫瑰带刺,也无法阻止她受到伤害...",
            MID = "现在换我来守护你吧,阿比盖尔！",
            LOW = "不,当心,阿比盖尔！",
            EMPTY = "你若不在,我该怎么办,阿比盖尔？"
        },
        TEMPERATURE = {
            BURNING = "我已经下坠到地狱了吗？",
            HOT = "就像在看不见水的沙漠...",
            WARM = "这温度让人心生烦躁...",
            GOOD = "无比沉闷的空气。",
            COOL = "你冷吗,阿比盖尔？",
            COLD = "非常凄凉！",
            FREEZING = "让我的心冰封起来吧..."
        },
        BOAT = {
            FULL = "心灵在海上的依托。", 
            HIGH = "是否可以漂泊到对岸？", 
            MID = "冰凉的海水渗透进了我的心里。", 
            LOW = "我的心将沉入海底。", 
            EMPTY = "此次航行注定无法抵达终点。" 
        }
    },
    WOODIE = {
        HUNGER = {
            FULL = "饭后适合在树下打盹。",
            HIGH = "吃饱了挥斧头都格外有劲！",
            MID = "这时候该吃点东西了对吧,露西？",
            LOW = "该去森林里打猎了。",
            EMPTY = "甚至没有一点雪可以充饥..."
        },
        SANITY = {
            FULL = "感觉就像赢下了一场曲棍球赛！",
            HIGH = "我可以一下砍倒一大片树,如果我想的话。",
            MID = "不知为何,今天还没开始砍树就感觉累了。",
            LOW = "露西,多说两句话,我需要安慰。",
            EMPTY = "露西,你能看到吗,那些像影子一样的东西？"
        },
        HEALTH = {
            FULL = "我健壮如松！",
            HIGH = "像是被树木上的棘刺划伤,嗯？",
            MID = "我可以带着露西披荆斩棘,欸？",
            LOW = "森林里有野兽能闻到血腥味。",
            EMPTY = "我像折断的树一样摇摇欲坠..."
        },
        WETNESS = {
            FULL = "我像是落水的...鹅...",
            HIGH = "我见的更多的是雪。",
            MID = "雨后的树会长得更好,对吧？",
            LOW = "该避避雨了。",
            EMPTY = "我也需要被浇水吗,欸？"
        }
    },
    
    ANIMAL = {
        
        HUNGER = {
            FULL = "野兽吃饱了！",
            HIGH = "野兽伺机而动。",
            MID = "野兽需要塞牙！",
            LOW = "野兽饿了！ ",
            EMPTY = "野兽在挨饿！"
        },
        SANITY = {
            FULL = "这感觉比砍树更棒！",
            HIGH = "森林行动！",
            MID = "试着掌控我的力量！",
            LOW = "我想月亮开始对我产生影响了...",
            EMPTY = "不,我感觉野兽在我的大脑里冲撞..."
        },
        HEALTH = {
            FULL = "我是森林里的猛兽。",
            HIGH = "进入狩猎状态了。",
            MID = "皮毛已经遮不住伤口了。",
            LOW = "这就是弱肉强食吗？",
            EMPTY = "我需要森林营救！"
        },
        WETNESS = {
            FULL = "我像潜伏在水里的狩猎者。",
            HIGH = "我的毛似乎吸了很多水。",
            MID = "动物的皮毛难以风干...",
            LOW = "现在的我应对下雨有点麻烦啊...",
            EMPTY = "也许是林雨的征兆。"
        }
    },

    
    
    MUSHA = {
        HUNGER = {
            FULL = "好饱呀~我真的一点都吃不下了",
            HIGH = "吃饱惹,我们去冒险吧！",
            MID = "小凤凰,你饿了吗我们去找吃的吧",
            LOW = "我真的好想吃美味的奶油苹果啊",
            EMPTY = "小凤凰看起来很好吃的样子,不行小凤凰是我的好朋友"
        },
        SANITY = {
            FULL = "不管在什么时候都要保持皇家的优雅~",
            HIGH = "没关系的小凤凰会陪着我",
            MID = "周围有点可怕的东西",
            LOW = "黑暗围绕在我身边",
            EMPTY = "小凤凰我好害怕呀"
        },
        HEALTH = {
            FULL = "Musha很强！能单挑全世界",
            HIGH = "小凤凰会和我并肩作战",
            MID = "我的笛子呢,音乐充满魔法可以治愈伤痕",
            LOW = "呜呜呜,好痛啊有人来帮帮我嘛",
            EMPTY = "快逃跑,躲起来！"
        },
        WETNESS = {
            FULL = "呜Musha湿透了,想要去换衣服", 
            HIGH = "全身湿哒哒的", 
            MID = "这好难弄干", 
            LOW = "我喜欢小凤凰在水里嘻嘻的样子", 
            EMPTY = "微风吹拂着细雨,夹杂着泥土的芬芳！" 
        },
        STAMINA = {
            FULL = "Musha有了力量就要干什么？教大家听话！", 
            HIGH = "我还不累我们继续冒险吧", 
            MID = "我有点累了,我想休息一下了", 
            LOW = "好困呀~感觉一闭眼就能睡着", 
            EMPTY = "我感觉意识都模糊了,我快要晕了" 
        },
        SPELLPOWER = {
            FULL = "风暴！火焰！大地！听从Musha的指挥！", 
            HIGH = "你惹错人惹！谁也别小看Musha", 
            MID = "我的魔力不足了,我想休息一下了", 
            LOW = "呜~魔力快要枯竭了", 
            EMPTY = "我的魔力护盾失效了,我真的一点魔力都没有了！" 
        }
    },
    
    
    ELAINA = {
        HUNGER = {
            FULL = "一切都准备好了,一起去旅行叭", 
            HIGH = "下午茶时间到", 
            MID = "有点饿了,沙耶酱快喂我吃牛角包", 
            LOW = "才不要吃蘑菇,我要吃烤欢猪！", 
            EMPTY = "好饿好饿,但是蘑菇不可以！" 
        },
        SANITY = {
            FULL = "聪明绝顶的美少女是谁？没错就是我", 
            HIGH = "头好痒啊,要长脑子了", 
            MID = "脑袋有点空空的,休息会吧", 
            LOW = "黑色恶魔,怎么还在虚张声势", 
            EMPTY = "来一场简单的试炼吧！" 
        },
        HEALTH = {
            FULL = "你竟敢弄伤我,我要让你好看", 
            HIGH = "你居然忍心看美少女流血,变态！", 
            MID = "该来个治愈魔法疗伤一下了呢", 
            LOW = "我的旅途难道就要终止了吗", 
            EMPTY = "要被回旋镖榨干了" 
        },
        WETNESS = {
            FULL = "火焰啊,焚烧吧,驱散这无尽的雨", 
            HIGH = "喂,你是故意要看本美少女湿透的吗", 
            MID = "天青色等烟雨,而我在等你", 
            LOW = "雨越下越大,芙兰老师你还好吗", 
            EMPTY = "我的魔女法袍呢" 
        },
        MAGIC = {
            FULL = "我的魔法会把你们撕成碎片！", 
            HIGH = "勉强还可以给你来个粗糙强化,需要吗？需要吗？", 
            MID = "也许你需要我帮你读个月圆呢", 
            LOW = "小穹快把鸽子汤炫我嘴里", 
            EMPTY = "可以再吃一份鸽子汤吗" 
        }
    },
    
    SORA = {
        HUNGER = {
            FULL = "羊有跪乳之恩,鸦有反哺之义！", 
            HIGH = "蒸羊羔,蒸熊掌,蒸鹿尾儿,烧花鸭.....", 
            MID = "御厨 御厨  宫中可有吃食？", 
            LOW = "食不言  寝不语", 
            EMPTY = "来人 上菜  大肉丸吧 " 
        },
        SANITY = {
            FULL = "昼短苦夜长,何不秉烛夜游？", 
            HIGH = "我们终将失去年少的自己！", 
            MID = "君之喜怒哀乐即吾之春夏秋冬！", 
            LOW = " 三里清风三里路,步步清风再无你 ！", 
            EMPTY = "寡人倍感爱之所失" 
        },
        HEALTH = {
            FULL = "果果小队,正在待命", 
            HIGH = "勇往直前,果果万岁！", 
            MID = "刀下生,刀下死", 
            LOW = "是时候重拳出击了！", 
            EMPTY = "我命由我不由天！" 
        },
        WETNESS = {
            FULL = "温泉？泳池？夏威夷？", 
            HIGH = "我的心好冷", 
            MID = "雨一直下,气氛不算融洽。。。", 
            LOW = "清泉幻化相思雨,惹得冰川泪几行！", 
            EMPTY = "雨静人心 静心听雨 夜雨养心" 
        }
    },

    
    XUANER = {
        HUNGER = {
            FULL = "璇儿吃的可饱了呢！", 
            HIGH = "师傅说,修行之人不可贪恋口舌之欲", 
            MID = "干饭人,干饭魂,璇儿要做人上人！干饭啦！", 
            LOW = "师傅不在,璇儿现在能吃下一整头牛", 
            EMPTY = "不给璇儿吃东西,璇儿就要饿死啦" 
        },
        SANITY = {
            FULL = "师傅说,修行之人切勿胡思乱想！", 
            HIGH = "遭了！璇儿要走火入魔啦！", 
            MID = "这是入魔的前兆吗？璇儿感觉不太好。", 
            LOW = "璇儿好像看见师傅了！", 
            EMPTY = "师傅,璇儿入魔了,快救救璇儿！" 
        },
        HEALTH = {
            FULL = "璇儿很健康也很强！", 
            HIGH = "一点小伤,不足畏惧！", 
            MID = "璇儿还能大战三百回合！", 
            LOW = "即使重伤,璇儿也绝不后退！", 
            EMPTY = "师傅,璇儿快不行了！" 
        },
        WETNESS = {
            FULL = "璇儿被淋成落汤鸡啦！", 
            HIGH = "璇儿湿透了,快找个地方避避雨吧", 
            MID = "可恶啊,这雨为何还不停！", 
            LOW = "待璇儿修行有成,区区小雨何足畏惧！", 
            EMPTY = "咦？似乎下雨了呢" 
        }
    },
    
    YANGJIAN = {
        HUNGER = {
            FULL = "辟谷之术,何需饮食。",
            HIGH = "我力诛八怪,各位想必听说过。",
            MID = "凡人食其物,仙人嗅其气。",
            LOW = "当返真君庙,受用香火。",
            EMPTY = "辟谷失术,不宜再战。"
        },
        SANITY = {
            FULL = "谦谦君子,温润如玉。",
            HIGH = "仪容清俊貌堂堂,两耳垂肩目有光。",
            MID = "似道非道,似俗非俗。",
            LOW = "母亲！舅舅竟这般无情。",
            EMPTY = "何方妖孽,乱吾心神！" 
        },
        HEALTH = {
            FULL = "修得八九玄中妙,任尔纵横在世间。",
            HIGH = "心高不认天家眷,性傲归神住灌江。",
            MID = "哮天犬,一起上吧！",
            LOW = "元神修在泥丸宫,肉身虽灭人不亡。",
            EMPTY = "梅山兄弟,速来助我！"
        },
        WETNESS = {
            FULL = "云清落雨,水澹生烟。", 
            HIGH = "昨夜观云不知意,今朝甘霖冷湿身！", 
            MID = "沾衣欲湿杏花雨。", 
            LOW = "何妨吟啸且徐行。", 
            EMPTY = "吹面不寒杨柳风。" 
        }
    },
    NEZA = {
        HUNGER = {
            FULL = "吃饱了,去东海耍耍？",
            HIGH = "我这力气不知拿不拿的动那金箍棒。",
            MID = "杀人不眨眼,吃人不放盐。",
            LOW = "吃点龙…猪肉吧！",
            EMPTY = "小爷我该回家吃饭了。"
        },
        SANITY = {
            FULL = "龙种自然非凡相,妙龄端不类凡尘。",
            HIGH = "天上麒麟子,烟霞彩凤仙。",
            MID = "神奇多敏悟,骨秀更清妍。",
            LOW = "李靖那厮,伤了我心。",
            EMPTY = "怎么,我三个头都疼了起来。"
        },
        HEALTH = {
            FULL = "身带六般神器械,飞腾变化广无边。",
            HIGH = "小妖怪们,我来找你们啦。",
            MID = "两眼是照妖镜,双腿是追风马。",
            LOW = "去他个鸟命！我命由我,不由天！",
            EMPTY = "若是有杨师兄相助就好了。"
        },
        WETNESS = {
            FULL = "梦回陈塘关。", 
            HIGH = "既是那老龙王能奈我何？", 
            MID = "带上混天绫去那河边痛快戏水去！", 
            LOW = "真是令人好兴致！", 
            EMPTY = "鱼戏莲叶东。" 
        }
    },
    MONKEY_KING = {
        HUNGER = {
            FULL = "俺可不像那呆子总想着吃。",
            HIGH = "可知俺的定海神针有多重。",
            MID = "蟠桃倒也中吃。",
            LOW = "孩儿们,为我备好宴席。",
            EMPTY = "师傅,我去化些斋饭。"
        },
        SANITY = {
            FULL = "身穿金甲亮堂堂,头戴金冠光映映。",
            HIGH = "叫俺美猴王！",
            MID = "一双怪眼似明星,两耳过肩查又硬。",
            LOW = "回想起困囚五行山。",
            EMPTY = "师傅莫要念那紧箍咒！"
        },
        HEALTH = {
            FULL = "你可知道你孙爷爷的手段。",
            HIGH = "上天入地,穿山过海,无所不至,无拘无束。",
            MID = "俺的金箍棒磕着就死,擦着就伤。",
            LOW = "我的本领？嗯…都是无师自通的。",
            EMPTY = "好妖精,倒有些手段。"
        },
        WETNESS = {
            FULL = "风雨雷电,真是讨打。", 
            HIGH = "水滚出去!", 
            MID = "该死的湿漉漉！", 
            LOW = "我的毛都湿了。", 
            EMPTY = "微风细雨,不知花果山变作怎样美景。" 
        }
    },
    MYTH_YUTU = {
        HUNGER = {
            FULL = "嫦娥姐姐,我吃饱了。",
            HIGH = "我有的是力气捣药。",
            MID = "吸残清露瑶天晓,捣药长生玉杵奇。",
            LOW = "我没想吃唐僧肉。",
            EMPTY = "我现在一口气能吃八百根大萝卜。"
        },
        SANITY = {
            FULL = "团身一块毛如玉,展足千山蹄若飞。",
            HIGH = "双睛红映,犹欺雪上点胭脂。",
            MID = "月有阴晴圆缺。",
            LOW = "月宫很美,也很孤寂。",
            EMPTY = "嫦娥姐姐,我好害怕！"
        },
        HEALTH = {
            FULL = "可以不用捣药了吗？玩去喽！",
            HIGH = "狡兔三窟,别想抓住我。",
            MID = "但愿人长久。",
            LOW = "打架别找我,去找那个金蟾。",
            EMPTY = "嘤, 我快要被打回原形了。"
        },
        WETNESS = {
            FULL = "这么湿滑,我还怎么蹦蹦跳跳。", 
            HIGH = "我现在是落汤兔,呜呜~", 
            MID = "兔子洞都快要被淹了。", 
            LOW = "我的毛都被打湿了。", 
            EMPTY = "微风吹拂着细雨,夹杂着泥土的芬芳！" 
        }
    },
    WHITE_BONE = {
        HUNGER = {
            FULL = "怕什么,我现在不想吃你。",
            HIGH = "人心血肉,甚是美味。",
            MID = "不知那唐三藏何时路过此地。",
            LOW = "不知那唐三藏何时路过此地。",
            EMPTY = "没有肉吃我便要吃队友！"
        },
        SANITY = {
            FULL = "待吾略施小计,唐僧手到擒来",
            HIGH = "化作美人,冰肌藏玉骨,衫领露酥胸",
            MID = "我怎觉三魂不稳,七魄不定？",
            LOW = "我怎觉三魂不稳,七魄不定？",
            EMPTY = "附近仿佛有其它妖气。"
        },
        HEALTH = {
            FULL = "千年尸魔成精,阴风化雾藏形。",
            HIGH = "小的们留守洞中,我自有妙计。",
            MID = "我有“解尸法”,遇险好逃脱。",
            LOW = "我有“解尸法”,遇险好逃脱。",
            EMPTY = "风卷孤芳落,魂去尸骨无。"
        },
        WETNESS = {
            FULL = "高于75%…完全湿身！", 
            HIGH = "55%…我湿透了,哇！背包好隔水,把我装进去吧！", 
            MID = "35%…我很湿！我去,背包也湿了！", 
            LOW = "15%…我只湿了一小块,还不足为惧！", 
            EMPTY = "我有一点点潮湿……" 
        }
    },
    PIGSY = {
        HUNGER = {
            FULL = "别问俺有没有吃饱,好吃的都拿出来。",
            HIGH = "总是七分饱,都忘了吃饱是什么滋味。",
            MID = "俺老猪的肚子早就饿扁了。",
            LOW = "俺老猪的肚子早就饿扁了。",
            EMPTY = "走不动了,实在是走不动了。"
        },
        SANITY = {
            FULL = "粗柳簸箕细柳斗,世上谁嫌男人丑。",
            HIGH = "丈母娘！若是取经不成,俺还会回来的。",
            MID = "你回你的流沙河,我回我的高老庄。",
            LOW = "你回你的流沙河,我回我的高老庄。",
            EMPTY = "明明是位女菩萨,偏说她是妖精。"
        },
        HEALTH = {
            FULL = "俺老猪是上界的天蓬元帅下凡。",
            HIGH = "就是九天荡魔祖师来了我也不惧。",
            MID = "俺老猪皮糙肉厚的,不好吃。",
            LOW = "俺老猪皮糙肉厚的,不好吃。",
            EMPTY = "猴哥！快来救我！"
        },
        WETNESS = {
            FULL = "高于75%…完全湿身！", 
            HIGH = "55%…我湿透了,哇！背包好隔水,把我装进去吧！", 
            MID = "35%…我很湿！我去,背包也湿了！", 
            LOW = "15%…我只湿了一小块,还不足为惧！", 
            EMPTY = "我有一点点潮湿……" 
        }
    },
    MADAMEWEB = {
        HUNGER = {
            FULL = "飞鸟尽,蛛网藏。",
            HIGH = "人家才不想一天到晚趴在蛛网上。",
            MID = "蝴蝶松饼、盐焗蜗牛、炖兔子……",
            LOW = "是时候收网了。",
            EMPTY = "是时候收网了。"
        },
        HEALTH = {
            FULL = "千丝盖天罗,万缕铺地网。",
            HIGH = "求我网开一面？休想。",
            MID = "请师兄为我报仇雪恨。",
            LOW = "请师兄为我报仇雪恨。",
            EMPTY = "孩儿们,各自逃命去吧。"
        },
        SANITY = {
            FULL = "汗沾粉面花含露,尘染蛾眉柳带烟。",
            HIGH = "似嫦娥临下界,仙子落凡尘。",
            MID = "怎么不见我那六个姐妹。",
            LOW = "怎么不见我那六个姐妹。",
            EMPTY = "若是潜心修行,何至如此。"
        },
        WETNESS = {
            FULL = "高于75%…完全湿身！", 
            HIGH = "55%…我湿透了,哇！背包好隔水,把我装进去吧！", 
            MID = "35%…我很湿！我去,背包也湿了！", 
            LOW = "15%…我只湿了一小块,还不足为惧！", 
            EMPTY = "我有一点点潮湿……" 
        }
    },
    
    WATHOM = {
        HUNGER = {
            FULL = "胃部,很饱！",
            HIGH = "食物,足够了。",
            MID = "食物,还不够。",
            LOW = "需要,食物！",
            EMPTY = "紧急,猎杀,食物！"
        },
        SANITY = {
            FULL = "头脑,清晰。",
            HIGH = "思维,流畅。",
            MID = "思绪,阻碍。",
            LOW = "问题,无法解决。",
            EMPTY = "阴影,来自深渊。"
        },
        HEALTH = {
            FULL = "躯体,健康。",
            HIGH = "伤势,可以忍受。",
            MID = "伤势扩大,行动无碍。",
            LOW = "状态不佳。",
            EMPTY = "死亡,正在接近。"
        },
        WETNESS = {
            FULL = "水渊！",
            HIGH = "洪流！",
            MID = "水,正在流动。",
            LOW = "疏水,需要...",
            EMPTY = "不再干燥。"
        },
       ADRENALINE = { 
            FULL = "猎杀时刻！",  
            HIGH = "狩猎,高潮！", 
            MID = "猎物,拼搏！", 
            LOW = "开始,狩猎！", 
            EMPTY = "无力的。" 
        },
        TEMPERATURE = {
            BURNING = "炙热,失衡。",
            HOT = "温度,过高。",
            WARM = "无法,散热。",
            GOOD = "温度,适宜。",
            COOL = "发热,失效。",
            COLD = "结构,寒冷。",
            FREEZING = "冰冻,固结。"
        },
        BOAT = {
            FULL = "海洋,征服。", 
            HIGH = "海面,不平静。", 
            MID = "船,结构,不稳定。", 
            LOW = "船,破损,需要维修。", 
            EMPTY = "坠入深渊..." 
        }
    },
    
    WINKY = {
        HUNGER = {
            FULL = "我吃的太饱啦！",
            HIGH = "嗯,不错！",
            MID = "想吃奶酪了。",
            LOW = "让我闻闻,哪儿有吃的......",
            EMPTY = "我饿极了也会咬人的！ "
        },
        SANITY = {
            FULL = "好香好香,是奶酪的味道吗？",
            HIGH = "找到一些闪闪亮亮的小玩意！",
            MID = "就应该躺在温暖的小窝里睡大觉。",
            LOW = " 噢,那里簌簌响,是不是有猫？",
            EMPTY = "那些黑影不是老鼠,那是什么？"
        },
        HEALTH = {
            FULL = "准备出发了！",
            HIGH = "吱吱,舔舐伤口......",
            MID = "是不是该跑了？",
            LOW = "干脆打个洞躲进去吧。",
            EMPTY = "要死了吱吱——"
        },
        WETNESS = {
            FULL = "浑身都是水！",
            HIGH = "吱吱,我并不喜欢水！",
            MID = "毛发湿漉漉的。",
            LOW = "洞里漏水了么？",
            EMPTY = "或许是食物有点潮？"
        },
        TEMPERATURE = {
            BURNING = "热死我了,吱吱——",
            HOT = "我觉得还是回洞里歇歇吧。",
            WARM = "忙得我头上冒汗！",
            GOOD = "嗯,天气真好。",
            COOL = "*搓手手*",
            COLD = "咿——我的毛还是不够暖和...",
            FREEZING = "吱——冻鼠我了！"
        },
        BOAT = {
            FULL = "水里啥都闻不到。", 
            HIGH = "船上也不能打洞啊...", 
            MID = "我不想呆在船上了。", 
            LOW = "船的洞在漏水！", 
            EMPTY = "我损失了一艘船！" 
        }
    },
    
    WIXIE = {
        HUNGER = {
            FULL = "我现在正饱呢！",
            HIGH = "我吃了也不给你。",
            MID = "该去找点吃的了。",
            LOW = "你应该把吃的都给我！",
            EMPTY = "还有吃的就好了...... "
        },
        SANITY = {
            FULL = "对,就是这样,很好！",
            HIGH = "没什么好怕的嘛。",
            MID = "嘿,别烦我！",
            LOW = "我的大脑好像被关起来了一样...",
            EMPTY = "那些影子是来抓我的吗？"
        },
        HEALTH = {
            FULL = "看我把他们打的落花流水！",
            HIGH = "其实我还好啦。",
            MID = "嘿！你不能这样！",
            LOW = "不,不要再伤害我了！",
            EMPTY = "我好像逃不掉了..."
        },
        WETNESS = {
            FULL = "我被水泡得好难受！",
            HIGH = "这么大的雨怎么会落在我头上？",
            MID = "快给我把水弄干啦！",
            LOW = "你帮我挡挡雨！",
            EMPTY = "咦,哪来的水？"
        },
        TEMPERATURE = {
            BURNING = "我被困在火热的世界里了...",
            HOT = "我感到燥热难安！",
            WARM = "你快,给我扇扇风！",
            GOOD = "今天风和日丽。",
            COOL = "阿嚏！谁在说我坏话？",
            COLD = "凉飕飕的,就像被监视了一样。",
            FREEZING = "呜咿——快给我找个火堆！"
        },
        BOAT = {
            FULL = "海上很空旷,但是可以落脚的地方很小。", 
            HIGH = "小小的船让我感觉很不安心。", 
            MID = "让我离开,我要回到踏实的地面上去！", 
            LOW = "我是不是被困在这一隅之地了？", 
            EMPTY = "逐渐被恐惧和绝望吞没..." 
        }
    },
}