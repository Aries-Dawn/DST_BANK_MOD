



return {
    ID = "nienie", 
    NAME = "捏捏怪", 
    TIP = "由玩家 1234 修改捏", 
    DEFAULT = { 
        
        COOKPOT = {
            HE = {
                ING = {"锅里做的啥捏？能让咱吃一口不捏？",
                       "好兄弟，锅里做的啥捏，咱就炫一口！", "咱吃东西！你是好人捏。"},
                ED = "{FOOD} 出锅啦，咱可以吃吗捏？{ADJ}"
            },
            FIRE = {"用慢火", "用大火", "用小火", ""},
            WAY = {"蒸", "煮", "焖", "炖", "煎", "烤", "炒", "炸"},
            ME = {"咱{FIRE}{WAY}了一锅 {FOOD} 捏，要尝尝吗捏？{ADJ}",
                  "咱在这个{COOKPOT}里{WAY}了一份 {FOOD} 捏, 请随便吃捏。{ADJ}",
                  "又香又甜的 {FOOD} 要出锅捏, 先到先得捏！{ADJ}",
                  "{WAY}{FOOD}, 一块钱四个, 嘿嘿！{ADJ}", "{FOOD}！ 贱卖！{FOOD}！贱卖！贱卖！{ADJ}",
                  "{FOOD}, {WAY}{FOOD}, {FIRE}{WAY}的{FOOD}, 好吃的不得了捏~{ADJ}"}
        },
        
        SKILLTREE = {
            I = "咱",
            XP = "{PLAYER}还有 {XP} 点洞察捏。",
            ACTIVATED = "{PLAYER}已点亮『{SKILL_NAME}』捏。\n    ({SKILL_DESC})",
            ACTIVATABLE = "{PLAYER}可以点亮『{SKILL_NAME}』捏。\n    ({SKILL_DESC})",
            UNACTIVATABLE = "{PLAYER}尚未点亮『{SKILL_NAME}』捏。\n    ({SKILL_DESC})"
        },
        DEFEAT = "{NAME} 已被击败捏！",
        
        TREE = {
            SOME = "咱附近有 {COUNT} 个{NAME}，其中 {NUM} 个长得又高又大捏。",
            ALL = "咱附近有 {COUNT} 个{NAME}，它们都长得又高又大捏！"
        },
        
        PAPER = "咱附近有 {COUNT} 个{NAME}捏，其中就有 {ITEM_NAME} 捏。",
        
        COUNT = {
            ADJ = {
                ON = "『已激活』",
                OFF = "『未激活』"
            },
            ONE = {"{NAME} 在咱这里捏。", "咱这里有个 {NAME} 捏。"},
            MANY = "咱附近有 {COUNT} 个{NAME}捏。",
            HERE = "咱脚下有 {COUNT} 个{NAME}捏。",
            MANY_HEA = "咱附近有 {COUNT} 个{NAME}捏, 其中这个{NAME}还有 {HP} 点生命捏。",
            ONE_HEA = "[{STAT}:{HP}/{MP}] {NAME} 在咱这里捏。",
            ONE_BUNDLE = "这儿有个{NAME}捏，里面包有『{BUNDLE}』捏。",
            MANY_BUNDLE = "咱附近有 {COUNT} 个{NAME}捏, 其中这个打包了『{BUNDLE}』捏。",
            BUNDLE = "{COUNT}个{NAME}捏"
        },
        
        MEATRACK = {
            ADJ = {
                FULL = "已经风干好了",
                FRESH = "还在晾晒着"
            },
            SOME = "咱附近有 {COUNT} 个{NAME}捏，其中 {NUM} 个{ADJ}食物捏。",
            ALL = "咱附近有 {COUNT} 个{NAME}捏，上面的食物都{ADJ}捏。"
        },
        
        HONEY = {
            ADJ = {
                FULL = "挂满了",
                HAVE = "长出了"
            },
            SOME = "咱附近有 {COUNT} 个{NAME}捏，有 {NUM} 个上面已经{ADJ}蜂蜜捏。",
            ALL = "咱附近有 {COUNT} 个{NAME}捏，上面都{ADJ}蜂蜜捏。"
        },
        
        CROP = {
            ADJ = {
                SEED = "还是种子捏。",
                GROW = "还在生长期捏。",
                FULL = "已经成熟了捏。",
                OVER = "已经巨大捏！",
                ROT = "已经腐烂捏。"
            },
            DESCRIBE = "咱这种了 {COUNT} 颗{NAME}捏，其中 {NUM} 颗{ADJ}",
            EQUAL = "咱这种了 {COUNT} 颗{NAME}捏，它们全都{ADJ}"
        },
        
        PLANT = {
            ADJ = {
                IDLE = "等着收取",
                DEAD = "还没施肥"
            },
            DESCRIBE = "这里种植了 {COUNT} 个{NAME}捏，其中 {NUM} 个{ADJ}捏。",
            EQUAL = "这里种植了 {COUNT} 个{NAME}捏，都{ADJ}捏。",
            DEFAULT = "这里共种植了 {COUNT} 个{NAME}捏。"
        },
        
        SPIDERDEN = {
            ADJ = "三级",
            ONLY = "这里有个{ADJ}{NAME}捏。",
            EQUAL = {"这 {COUNT}个{NAME}都到 {ADJ} 了捏。",
                     "咱附近有 {COUNT} 个{NAME}捏, 它们全都到{ADJ}了捏。"},
            GREATER = "咱附近有 {COUNT} 个{NAME}捏, 其中有 {NUM} 个是 {ADJ}{NAME} 捏。",
            LESS = "咱附近有 {COUNT} 个 {NAME}捏。"
        },
        
        DEER = "咱附近有 {COUNT} 只{NAME}捏, 其中 {NUM} 只长过鹿角捏。",
        
        PORTAL = {
            ON = "咱已经在摸{NAME}了捏！",
            OFF = "{NAME}在咱这儿捏, 快准备触摸捏。"
        },
        
        FIRE = "{NAME} 起火了捏！起火了捏！",
        BURNT = "{NAME} 被烧毁了捏...",
        
        PLAYER = {
            
            GREET = {"你好吗，{PLAYER} ?", "{PLAYER}，需要咱帮忙吗捏？", "你是好人捏。{PLAYER}。",
                     "{PLAYER}, 你需要什么吗？", "咱来帮你了捏，{PLAYER}！",
                     "{PLAYER} 应该是个友善的玩家捏！你好捏！", "你好捏，咱的朋友{PLAYER}"},
            
            GHOST = {
                WE = {"{PLAYER}, 咱们都是幽灵捏！", "不！咱和{PLAYER}都寄了捏！",
                      "要一起去找试金石吗捏？{PLAYER}"},
                ME = {"{PLAYER}, 你可以救救咱吗捏？", "咱是个幽灵捏, {PLAYER}, 你能让咱复活吗捏?",
                      "复活就拜托你了捏！ 亲爱的{PLAYER}！"},
                ENT = {"可怜的{PLAYER}, 有什么能救你吗捏？", "{PLAYER}, 咱会救你！",
                       "{PLAYER}为自己的粗心付出了代价捏。", "小可怜虫捏, {PLAYER}"}
            },
            
            ITEM = {"{PLAYER}, 不要动, 这个 {ITEM_NAME} 给你捏。",
                    "不要动, {PLAYER}, 咱给你带了一个 {ITEM_NAME} 捏。",
                    "{PLAYER}, 这个 {ITEM_NAME}  是给你的捏。", "等等, {PLAYER}, 拿着这个 {ITEM_NAME} 捏。"},
            
            ITEMS = {"{PLAYER}, 不要动捏, 咱拿了 {COUNT} 个{ITEM_NAME}要给你捏。",
                     "不要动, {PLAYER}, 咱给你带了 {COUNT} 个{ITEM_NAME}捏。",
                     "{PLAYER}, 给你{ITEM_NAME}捏,  这 {COUNT} 个都是给你的捏。",
                     "等等, {PLAYER}, 拿着这 {COUNT} 个{ITEM_NAME}捏。"}
        },
        
        HEATROCK = {"冷冰冰的", "清凉的", "圆滚滚的", "热乎的", "滚烫的"},
        
        EQUIP = {
            SLOT = {
                HEAD = "头戴",
                BODY = "身穿",
                HANDS = "手持",
                NECK = "戴着",
                BACK = "背着",
                DEFAULT = "装备",
                BODY_SKIN = "身着",
                HAND_SKIN = "手戴",
                LEGS_SKIN = "腿套",
                FEET_SKIN = "脚穿",
                BASE_SKIN = "拥有"
            },
            AVATAR = "{PLAYER}{ADJ}『{ITEM_NAME}』捏。"
        },
        
        SKIN = "咱拥有 {RECIPE_NAME} 的『{SKIN}』皮肤捏。",
        
        RECIPE = {
            BUFFERED = "咱做好了一个 {RECIPE_NAME} 准备放置捏。", 
            PROTO = "有人可以帮咱做 {RECIPE_NAME} 吗捏，咱需要 {PROTOTYPER} 才能制造它捏。", 
            HAVE = "咱可以制作一个 {RECIPE_NAME} 捏。", 
            NEED = "咱需要制作一个 {RECIPE_NAME} 捏。" 
        },
        
        BUILD = {
            ONE = "{ACT}{CONTAINER_NAME}还差 1 个{ITEM_NAME}捏。",
            MANY = "{ACT}{CONTAINER_NAME}需要 {COUNT} 个{ITEM_NAME}捏, 现在还差 {NEED} 个捏。",
            OK = "{ACT}{CONTAINER_NAME}需要的 {COUNT} 个{ITEM_NAME}都准备好了捏。"
        },
        
        ITEM = {
            PAPER = {
                BLUEPRINT = "蓝图",
                SKETCH = "草图",
                TACKLESKETCH = "广告",
                ANNOUNCE = "咱有 {COUNT} 个{PAPER_NAME}捏, 其中这个是 {ITEM_NAME} 捏。"
            },
            RECHARGE = {
                OVER = "咱的 {ITEM_NAME} 已就绪捏。",
                SOON = "咱的 {ITEM_NAME} 快冷却好了捏。",
                LEFT = "咱的{ITEM_NAME}将在 {TIME} 后冷却完毕捏。"
            },
            I = {
                ONE = {
                    PERFECT = "咱有一个 {ITEM_NAME} 捏。",
                    PERCENT = {
                        FRESH = "咱有一个 {ITEM_NAME}, 它有 {PERCENT} 的新鲜度捏。",
                        DURABILITY = "咱有一个 {ITEM_NAME}, 它还有 {PERCENT} 的耐久捏。"
                    },
                    BUNDLE = "咱有一个包有『{BUNDLE}』的{ITEM_NAME}捏"
                },
                MANY = {
                    PERFECT = "咱有 {COUNT} 个{ITEM_NAME}捏。",
                    PERCENT = {
                        FRESH = "咱有 {COUNT} 个 {ITEM_NAME}, 这个有 {PERCENT} 的新鲜度捏。",
                        DURABILITY = "咱有 {COUNT} 个{ITEM_NAME}捏, 这个还有 {PERCENT} 的耐久捏。"
                    },
                    BUNDLE = "咱有 {COUNT} 个 {ITEM_NAME}捏, 其中这个打包了『{BUNDLE}』捏。"
                }
            },
            WE = {
                ONE = {
                    PERFECT = "咱们有一个 {ITEM_NAME} 在这个{CONTAINER_NAME}里捏。",
                    PERCENT = {
                        FRESH = "咱们有一个 {PERCENT} 新鲜度的 {ITEM_NAME} 在这个{CONTAINER_NAME}里捏。",
                        DURABILITY = "咱们有一个 {ITEM_NAME}放在这个{CONTAINER_NAME}里, 它还有 {PERCENT} 的耐久捏。"
                    },
                    BUNDLE = "咱们有一个打包了『{BUNDLE}』的{ITEM_NAME}在这个{CONTAINER_NAME}里捏。"
                },
                MANY = {
                    PERFECT = "咱们有 {COUNT} 个 {ITEM_NAME} 在这个{CONTAINER_NAME}里捏。",
                    PERCENT = {
                        FRESH = "咱们有 {COUNT} 个 {ITEM_NAME} 在这个{CONTAINER_NAME}里捏, 其中这个有 {PERCENT} 的新鲜度捏。",
                        DURABILITY = "咱们有 {COUNT} 个 {ITEM_NAME} 在这个{CONTAINER_NAME}里捏, 其中这个还有 {PERCENT} 的耐久捏。"
                    },
                    BUNDLE = "咱们有 {COUNT} 个 {ITEM_NAME} 在这个{CONTAINER_NAME}里捏, 其中这个打包了『{BUNDLE}』捏。"
                }
            }
        },
        
        SPACE = {
            PLAYER = "咱的物品栏还有 {COUNT} 格空间捏。",
            INV = "咱的 {CONTAINER_NAME} 还有 {COUNT} 格空间捏。",
            CONTAINER = "这个 {CONTAINER_NAME} 还空余 {COUNT} 格空间捏。"
        },
        
        INGREDIENTS = {
            ONE = "{COUNT}个{ING_NAME}", 
            HAVE = { 
                MANY = { 
                    PROTO = "咱有足够的 {ING_NAME} 来制造 {COUNT} 个{RECIPE_NAME}, 但还需要{PROTOTYPER}捏。", 
                    KNOWN = {"咱有足够的 {ING_NAME} 来制造 {COUNT} 个{RECIPE_NAME}捏。",
                             "咱能用 {ING_NAME} 制作出 {COUNT} 个{RECIPE_NAME}捏。"} 
                },
                ZERO = {
                    PROTO = "咱有足够的 {ING_NAME} 来制造 {RECIPE_NAME}, 但还需要{PROTOTYPER}捏。",
                    KNOWN = {"咱有足够的 {ING_NAME} 来制造 {RECIPE_NAME} 捏。",
                             "咱能用 {ING_NAME} 制作出 {RECIPE_NAME} 捏。"}
                }
            },
            NEED = { 
                MANY = { 
                    PROTO = "咱需要{PROTOTYPER}以及 {COUNT}个{ING_NAME} 来制造 {RECIPE_NAME} 捏。", 
                    KNOWN = "咱需要 {COUNT}个{ING_NAME} 来制造 {RECIPE_NAME} 捏。" 
                },
                ZERO = {
                    PROTO = "咱需要{PROTOTYPER}以及 {ING_NAME} 来制造 {RECIPE_NAME} 捏。",
                    KNOWN = "咱需要 {ING_NAME} 来制造 {RECIPE_NAME} 捏。"
                },
                MORE = { 
                    PROTO = "咱需要{PROTOTYPER}以及 {INGS_NAME} 来制造 {RECIPE_NAME} 捏。",
                    KNOWN = "咱需要 {INGS_NAME} 来制造 {RECIPE_NAME} 捏。" 
                }
            }
        },
        
        GIFT = {
            CAN_OPEN = "许愿捏！许愿捏！许愿捏捏捏捏捏！！！",
            CANT_OPEN = "快找个科技捏，咱要开红了捏！"
        },
        
        PIN_OPEN = "需要咱做什么捏？",
        
        DATE = "今天是 %Y年%m月%d日捏, 当前时间为%H:%M:%S捏 ",
        
        SECOND = {
            ONLY = "今天还有 {TIME_TODAY} 秒就结束了捏。",
            TOTAL = "{PHASE_NAME}还剩 {TIME_PHASE} 秒捏，今天还剩 {TIME_TODAY} 秒捏。"
        },
        
        FPS = "咱的分辨率是：{WIDTH}x{HEIGHT}捏， 咱的帧率有{FPS}捏。",
        
        POS = "咱的坐标是: ({X} , {Z})捏",
        
        WORLD_DAY = "这个世界运行了 {DAY1} 天捏，咱幸存了 {DAY2} 天捏！",
        
        PING = {
            BEST = "无延迟,纵享丝滑捏",
            GOOD = "(低延迟:{PING}ms) 风驰电掣, 势在必得捏！",
            NORMAL = "(普通延迟:{PING}ms) 咱时刻准备着捏。",
            BAD = "(高延迟:{PING}ms) 高Ping战士, 请求摸鱼捏~",
            WORST = "(超高延迟:{PING}ms) 咱延迟好高捏, 捏的反是都字打"
        },
        
        MOON = {
            
            NEW = "新月",
            WAXINGCRESCENT = "娥眉月",
            FIRSTQUARTER = "上弦月",
            WAXINGGIBBOUS = "盈凸月",
            FULL = "满月",
            WANINGGIBBOUS = "亏凸月",
            LASTQUARTER = "下弦月",
            WANINGCRESCENT = "晦眉月",
            
            PREFIX = {"【猜的】", "【预测】", "【推测】"},
            
            FIRST_NEW = "月黑风高夜, 记得做火把捏~",
            FIRST_FULL = {"今晚月圆，记得拿格罗姆捏~", "今晚是第一个满月捏, 有人拿格罗姆吗？"},
            
            ALTER_STRING = {"今夜是启迪之夜捏！", "玉盘玉盘，你为何悬于大海上捏？",
                            "玉盘玉盘，你为何白白送银光捏？",
                            "玉盘玉盘, 你为何如此招摇如此胖捏？"},
            NEW_STRING = {"今晚一丝月光也没有了捏！"}, 
            FULL_STRING = {"海上生明月，天涯共此时捏！"}, 
            
            MOON_STRING_DAYS = "今晚{PHASE1}，距离下个 {PHASE2} 还有 {DAYS_LEFT} 天捏。",
            MOON_STRING_DAY = "今晚是{PHASE1}最后一天, 明天就是 {PHASE2} 了捏。"
        },
        
        SEASON = {"{SEASON}季还有 {DAYS_LEFT} 天就结束了捏。",
                  "这个{SEASON}季会在 {DAYS_LEFT} 天后结束捏。"},
        
        TEMPERATURE = {
            BURNING = "咱要热死啦，快帮咱扇扇风捏！",
            HOT = "咱感觉好热，想要吃根雪糕捏！",
            WARM = "咱有点热捏。",
            GOOD = "咱感觉温度很舒适捏。",
            COOL = "咱稍微有点冷捏，要穿厚一点了捏。",
            COLD = "咱要冻成冰块了捏，火炉在哪里捏？",
            FREEZING = "咱已经凝固了捏，救命捏！"
        },
        WORLDTEMP = {
            BURNING = "空调已经停止工作了捏！",
            HOT = "需要稍微开开空调捏！",
            WARM = "可能需要几台电风扇捏！",
            GOOD = "很适合安逸生活嬉戏玩耍捏！",
            COOL = "可以生个火堆捏！",
            COLD = "需要生个大火堆捏！",
            FREEZING = "……世界已经冰天雪地了捏！"
        },
        
        HUNGER = { 
            FULL = "高于75%..咱完全饱了捏！", 
            HIGH = "55%..咱可以再吃一点捏！！", 
            MID = "35%..咱肚子饿瘪了捏！！！", 
            LOW = "15%..宝宝肚肚打雷了捏！！！！", 
            EMPTY = "低于15%..咱马上要饿扑街了捏！！！！！" 
        },
        SANITY = {
            FULL = "高于75%..咱的大脑在巅峰状态捏！", 
            HIGH = "55%..咱感觉还不错捏！！", 
            MID = "35%..咱有点焦虑捏！！！", 
            LOW = "15%..咱感觉，这里有点疯狂捏！！！！", 
            EMPTY = "低于15%..啊哒，好疼！黑色恶魔在追咱捏！！！！" 
        },
        HEALTH = {
            FULL = "100%..我去，咱血槽满了捏！",
            HIGH = "75%..咱挂了一些彩捏！！",
            MID = "50%..哇靠，咱严重挂彩捏！！！",
            LOW = "25%..血肉模糊，咱已写好了遗书捏！！！！",
            EMPTY = "低于25%..看管好咱的财产捏！！！！！"
        },
        WETNESS = {
            FULL = "高于75%..完全湿身捏！！！！！", 
            HIGH = "55%..咱湿透了，哇！背包好隔水咱能进去么？", 
            MID = "35%..咱很湿捏！哇靠，背包也湿了捏！！", 
            LOW = "15%..咱只湿了一小块，还不足为惧捏！", 
            EMPTY = "咱有一点点潮湿捏..." 
        },
        BOAT = {
            FULL = "这艘船状况良好捏！", 
            HIGH = "这艘船仍然适航捏。", 
            MID = "这艘船有点破捏。", 
            LOW = "这艘船急需修理捏！", 
            EMPTY = "这艘船正在沉没捏！" 
        },
        WERENESS = {
            FULL = "野兽很强大捏！", 
            HIGH = "野兽能坚持很久捏。", 
            MID = "野兽有些虚弱捏。", 
            LOW = "野兽的毛皮已经褪色捏。", 
            EMPTY = "咱快要被打回原形了捏。" 
        },
        
        NAUGHTY = {
            FULL = "快来了捏，淘气鬼！",
            HIGH = "坏家伙们蠢蠢欲动捏。",
            MID = "远处传来了奇怪的响声捏。",
            LOW = "和平与安宁捏。"
        },
        
        THIRST = {
            FULL = "喝饱了捏。", 
            HIGH = "唇齿生津捏。", 
            MID = "咱需要补充水分捏。", 
            LOW = "唇干舌燥·····", 
            EMPTY = "不是饥荒, 是水荒捏。" 
        }
    },
    WILSON = { 
        HUNGER = {
            FULL = "咱填满了肚子捏！",
            HIGH = "咱还不缺乏吃的捏。",
            MID = "咱可以去吃一点儿捏。",
            LOW = "咱真的饿了捏！",
            EMPTY = "咱。。。 需要。。。 食物捏。。。"
        },
        SANITY = {
            FULL = "视理智为还可以捏。",
            HIGH = "咱会好起来捏。",
            MID = "咱的头很痛捏。。。",
            LOW = "Wha——那些行走的是啥捏！？",
            EMPTY = "需要帮助! 这些东西将要吃掉我捏！！"
        },
        HEALTH = {
            FULL = "健康的如一把小提琴捏！",
            HIGH = "咱受伤了，但咱可以继续行动捏。",
            MID = "咱。。。 咱想咱需要注意治疗捏。",
            LOW = "咱失去了很多血捏。。。",
            EMPTY = "咱。。。 咱将不能走完路程捏。。。"
        },
        WETNESS = {
            FULL = "咱已经达到了饱和点捏！",
            HIGH = "水快滚出去捏！",
            MID = "咱的衣服几乎渗透捏。",
            LOW = "Oh， H2O。",
            EMPTY = "咱比较干燥捏。"
        }
    },
    WILLOW = { 
        HUNGER = {
            FULL = "如果咱不停止吃会发胖捏。",
            HIGH = "愉快又饱满捏。",
            MID = "咱的生命之火需要一点燃料捏。",
            LOW = "Ugh，咱要饿死在这里了捏！",
            EMPTY = "咱现在已经饿的几乎皮包骨捏！"
        },
        SANITY = {
            FULL = "咱认为咱现在有充足的精神烧火捏。",
            HIGH = "咱刚才看到伯尼在行走了么？……没有，不用介意捏。",
            MID = "咱感觉寒冷无比，咱很可能……",
            LOW = "伯尼，为什么咱觉得如此寒冷捏！？",
            EMPTY = "伯尼，保护咱不受那些可怕的事物咬伤捏！"
        },
        HEALTH = {
            FULL = "完美的咱就应该没有一块伤痕捏！",
            HIGH = "咱有一两处擦伤捏。咱或许应该点燃它们捏。",
            MID = "这些裂口使咱不再燃烧，咱需要个医生捏。。。",
            LOW = "咱觉得虚弱……咱可能会……熄灭捏。",
            EMPTY = "咱的生命之火几乎要熄灭捏。。。"
        },
        WETNESS = {
            FULL = "Ugh，这雨是最——坏——的捏！",
            HIGH = "咱讨厌这一切水捏！",
            MID = "这场雨太多了捏。",
            LOW = "Uh oh，如果这场雨持续上升……",
            EMPTY = "没有足够的雨水能灭了火捏。"
        }
    },
    WOLFGANG = { 
        HUNGER = {
            FULL = "沃尔夫冈是充实而强大的捏！",
            HIGH = "沃尔夫冈必须吃饱，才能变得更加强大捏！！",
            MID = "沃尔夫冈需要吃很多捏。",
            LOW = "沃尔夫冈的肚子饿的开洞了捏。",
            EMPTY = "沃尔夫冈现在急需要食物捏！！！"
        },
        SANITY = {
            FULL = "沃尔夫冈的头感觉良好捏！",
            HIGH = "沃尔夫冈的头感觉很有趣捏。",
            MID = "沃尔夫冈的头很疼",
            LOW = "沃尔夫冈看到可怕的怪物……",
            EMPTY = "到处都是可怕的怪物捏！！"
        },
        HEALTH = {
            FULL = "沃尔夫冈现在不需要修理捏！",
            HIGH = "沃尔夫冈需要点小修理",
            MID = "沃尔夫冈受伤了捏。",
            LOW = "沃尔夫冈需要很多的绷带来治疗伤口捏。",
            EMPTY = "沃尔夫冈或许要死了……"
        },
        WETNESS = {
            FULL = "沃尔夫冈现在可能是水做的捏！",
            HIGH = "这就像坐在池塘里……",
            MID = "沃尔夫冈不喜欢洗澡捏。",
            LOW = "雨水时代捏。",
            EMPTY = "沃尔夫冈是干燥的捏。"
        },
        FLEX = {
            FULL = "咱要打十个捏！",
            HIGH = "来两个深蹲捏。",
            MID = "请问要办健身卡吗？",
            LOW = "咱马上就要脂肪肝了捏。",
            EMPTY = "躺平了捏。"
        }
    },
    WX78 = { 
        HUNGER = {
            FULL = "  燃料 状态：最大容量",
            HIGH = "  燃料 状态：高的 ",
            MID = "  燃料 状态：中等水平 ",
            LOW = "  燃料 状态：低水平，请补充燃料 ",
            EMPTY = "  燃料 状态：已耗尽捏！即将停机 "
        },
        SANITY = {
            FULL = "  中央处理器 状态：状态稳定，启动超频",
            HIGH = "  中央处理器 状态：满频率运行中",
            MID = "  中央处理器 状态：自动降频",
            LOW = "  中央处理器 状态：出现逻辑故障",
            EMPTY = "  中央处理器 状态：核心单元已损坏"
        },
        HEALTH = {
            FULL = "  装甲 状态：装甲完好",
            HIGH = "  装甲 状态：检测到裂纹",
            MID = "  装甲 状态：中度损坏",
            LOW = "  装甲 状态：装甲严重受损",
            EMPTY = "  装甲 状态：装甲完全破损"
        },
        WETNESS = {
            FULL = "  受潮 状况：机体即将报废",
            HIGH = "  受潮 状况：电路已短路",
            MID = "  受潮 状况：装甲已出现锈蚀",
            LOW = "  受潮 状况：装甲表面有太多水",
            EMPTY = "  受潮 状况：装甲表面沾水"
        },
        ELECTRIC = {
            FULL = "能量满载",
            HIGH = "安全充能",
            MID = "电力损耗",
            LOW = "低负荷",
            EMPTY = "已燃尽"
        }
    },
    WICKERBOTTOM = { 
        HUNGER = {
            FULL = "咱应该从事研究工作，而不是填充自己捏。",
            HIGH = "充斥的，但不是臃肿的捏。",
            MID = "咱感觉到有一点饥饿捏。",
            LOW = "这个图书管理员需要食物，咱是担心害怕的捏！",
            EMPTY = "如果咱不马上进食，就将会饿死捏！"
        },
        SANITY = {
            FULL = "在这里没有什么行为是非理智的捏。",
            HIGH = "咱相信咱有一点令人头痛之事捏。",
            MID = "这些偏头痛是难以忍受的捏。",
            LOW = "咱不确定哪些事物虚构的, 再也不捏！",
            EMPTY = "帮帮咱捏！这些深不可测又令人可憎的敌人！"
        },
        HEALTH = {
            FULL = "咱的健康可以预计咱的年龄!",
            HIGH = "受一些擦伤，但是无关紧要捏。",
            MID = "咱的医疗需要装配捏。",
            LOW = "如果不治疗，这将是咱的结局捏。",
            EMPTY = "咱需要立刻马上就医捏！"
        },
        WETNESS = {
            FULL = "完全绝对浸湿捏！",
            HIGH = "咱是湿的，湿的，湿的捏！",
            MID = "咱想知道咱的最高承受力是 。。。",
            LOW = "水膜开始形成了 捏。",
            EMPTY = "咱的水分是足够缺乏的捏。"
        }
    },
    WES = { 
        HUNGER = {
            FULL = "*拍拍肚子*",
            HIGH = "*拍拍肚子*",
            MID = "*手张开嘴*",
            LOW = "*手张开嘴,眼睛瞪得大大的*",
            EMPTY = "*紧抓凹陷的胃绝望的一个眼神*"
        },
        SANITY = {
            FULL = "*行礼*",
            HIGH = "*翘起姆指*",
            MID = "*按摩太阳穴*",
            LOW = "*扫视四处疯狂似地*",
            EMPTY = "*摇篮一样的头,来回摇摆*"
        },
        HEALTH = {
            FULL = "*手结成心*",
            HIGH = "*触摸脉搏,竖起大拇指*",
            MID = "*手在手臂来回移动,示意包扎它*",
            LOW = "*摇晃手臂*",
            EMPTY = "*大幅摇摆,然后摔倒了*"
        },
        WETNESS = {
            FULL = "*疯狂地向上游泳*",
            HIGH = "*向上游泳*",
            MID = "*悲惨地看向天空*",
            LOW = "*保护头部武装起来*",
            EMPTY = "*微笑，拿着无形的保护伞*"
        }
    },
    WAXWELL = { 
        HUNGER = {
            FULL = "咱已经吃了完美的盛宴捏。",
            HIGH = "咱很满足，但是不要过量捏。",
            MID = "吃个快餐可能很合适捏。",
            LOW = "咱的内心已经空了捏。",
            EMPTY = "不！咱没有挣到咱得到自由将在饿死在这里捏！"
        },
        SANITY = {
            FULL = "衣冠楚楚的可以捏。",
            HIGH = "咱通常坚定的智慧似乎是……摇摆不定捏。",
            MID = "啊，咱头好痛捏。",
            LOW = "咱需要明确咱的头脑，咱开始看到……它们捏。",
            EMPTY = "救命捏！这些阴影是真正的野兽，你要知道！"
        },
        HEALTH = {
            FULL = "咱完全安然无恙捏。",
            HIGH = "它只是一个擦伤捏。",
            MID = "咱可能需要给自己打个补丁捏。",
            LOW = "这不是咱的天鹅之歌，但是咱已经接近捏。",
            EMPTY = "不！咱没有逃避而死在这里捏！"
        },
        WETNESS = {
            FULL = "湿润的好比水本身捏。",
            HIGH = "咱不认为咱会再次干燥捏。",
            MID = "这水会毁了咱的西装捏。",
            LOW = "潮湿使咱变得不整洁捏。",
            EMPTY = "干燥而整洁的捏。"
        }
    },
    WEBBER = { 
        HUNGER = {
            FULL = "咱们两者的胃部都爆满了捏。", 
            HIGH = "咱们可以再多啃一点捏。", 
            MID = "咱们认为是时候吃午饭了捏！", 
            LOW = "咱们此时会吃妈妈的剩菜……", 
            EMPTY = "咱们的胃是空的捏！" 
        },
        SANITY = {
            FULL = "咱们感觉健康又精力充沛捏。", 
            HIGH = "小睡一会可以回复一下捏。", 
            MID = "咱们的头好痛...", 
            LOW = "咱们上一次有午睡吗？！", 
            EMPTY = "咱们不害怕你，可怕的东西！" 
        },
        HEALTH = {
            FULL = "咱们甚至没有划痕一丝捏！", 
            HIGH = "咱们需要一个创可贴捏。", 
            MID = "咱们需要再贴一个创可贴...", 
            LOW = "咱们的身体剧痛...", 
            EMPTY = "咱们还不想死..." 
        },
        WETNESS = {
            FULL = "哇哈，咱们湿透了捏！", 
            HIGH = "咱们的毛皮被浸泡了捏！", 
            MID = "咱们很湿捏！", 
            LOW = "咱们湿润地不讨人喜欢捏。", 
            EMPTY = "咱们喜欢在坑里玩耍捏。" 
        }
    },

    WINONA = { 
        HUNGER = {
            FULL = "今天的大餐丰盛无比，咱很满足捏！",
            HIGH = "咱觉得咱还可以吃更多捏！",
            MID = "是时候吃个饭休息一下了吧？",
            LOW = "老板，要饿扁了，什么时候开饭？",
            EMPTY = "再不给咱点吃的你们将失去一个优秀的员工捏！"
        },
        SANITY = {
            FULL = "睿智如咱，引擎运行状态很完美捏！",
            HIGH = "引擎的驱动下中枢系统一切如常捏！",
            MID = "咱想咱弄丢了几个关键的螺丝钉...",
            LOW = "中枢系统错乱, 咱必须去修理好它捏。",
            EMPTY = "啊！系统崩溃，这真是一个噩梦捏！说真的捏！"
        },
        HEALTH = {
            FULL = "强壮如马上的骑兵，冲杀四方捏！",
            HIGH = "这点小伤就休假，不！咱更愿意工作捏！",
            MID = "咱还不能放弃捏。",
            LOW = "咱能退休领养老金安度晚年了吗?",
            EMPTY = "咱觉得咱的人生该画上完美的句号了..."
        },
        WETNESS = {
            FULL = "潮湿无比，咱无法在这样的环境下工作!",
            HIGH = "咱的工作服就要湿透了捏！",
            MID = "这里应该放上“地板湿滑，小心摔倒”的标志牌捏！",
            LOW = "工作中适度“饮水”有利身心健康捏。",
            EMPTY = "干燥清爽，不错的工作环境捏！"
        }
    },
    WARLY = { 
        HUNGER = {
            FULL = "咱的烹饪将会是咱的死亡捏！", 
            HIGH = "咱想现在咱已经受够了捏。", 
            MID = "是时候在沙漠里吃晚餐了捏。", 
            LOW = "咱错过了晚饭时间捏！", 
            EMPTY = "饥饿……是最难受的死亡方式捏！" 
        },
        SANITY = {
            FULL = "咱的菜肴散发出的美妙香气让咱保持清醒捏。", 
            HIGH = "咱觉得有点头晕捏。", 
            MID = "咱的脑筋不能转弯了捏。", 
            LOW = "窃窃私语……救命啊！", 
            EMPTY = "咱再也受不了这种精神错乱了捏！" 
        },
        HEALTH = {
            FULL = "咱非常健康捏。", 
            HIGH = "咱切洋葱的时候更糟捏。", 
            MID = "咱流血了……", 
            LOW = "咱可以使用一些帮助捏！", 
            EMPTY = "咱猜这就是咱的结局了，挚友们……" 
        },
        WETNESS = {
            FULL = "咱能感觉到鱼在咱的衬衫里游泳捏。", 
            HIGH = "水会毁了咱完美烹制的菜肴捏！", 
            MID = "在咱感冒之前，咱应该把衣服烘干捏。", 
            LOW = "这不是洗澡的时间或地点捏。", 
            EMPTY = "只有几滴在咱身上，没有坏处捏。" 
        }
    },
    WALANI = {
        HUNGER = {
            FULL = "嗯，那是在天堂做的一顿饭捏。", 
            HIGH = "咱还可以去吃点小吃捏。", 
            MID = "食物，食物，食物捏！", 
            LOW = "咱的肚子会爆炸捏！", 
            EMPTY = "请……咱什么都可以吃捏！" 
        },
        SANITY = {
            FULL = "没有什么比冲浪更能让咱保持清醒捏。", 
            HIGH = "海浪在呼唤咱捏。", 
            MID = "咱的头越来越晕了捏。", 
            LOW = "啊~ 咱需要咱的冲浪板捏！", 
            EMPTY = "那些是什么……东西捏！？" 
        },
        HEALTH = {
            FULL = "从未有如此美好的感觉捏！", 
            HIGH = "只有几处划痕，不必大惊小怪的捏。", 
            MID = "咱可以用一些治疗药膏捏！", 
            LOW = "感觉就像咱的内心刚刚放弃了咱捏。", 
            EMPTY = "咱身上的每一根骨头都断了捏！" 
        },
        WETNESS = {
            FULL = "咱彻底湿透了捏！", 
            HIGH = "咱的衣服似乎很湿捏。", 
            MID = "咱可能很快就会需要一条毛巾捏。", 
            LOW = "一点点水永远不会使任何人受伤捏。", 
            EMPTY = "咱看到风暴即将来临捏！" 
        }
    },
    WOODLEGS = {
        HUNGER = {
            FULL = "哎呀，那真是一顿美餐，女士！", 
            HIGH = "咱的肚子很饱捏。", 
            MID = "这是咱每天吃饭的时间捏。", 
            LOW = "是的捏！ 你们这群蠢货，咱哪里来的食物捏！？", 
            EMPTY = "咱快饿死了捏！" 
        },
        SANITY = {
            FULL = "是的，大海，她是个美女捏！", 
            HIGH = "是时候出海了捏！", 
            MID = "想念咱的海...", 
            LOW = "不记得咱上次去航海是什么时候了捏。", 
            EMPTY = "咱是一个挥舞着弯刀的海盗船长，而不是一个陆上的笨蛋捏！" 
        },
        HEALTH = {
            FULL = "哎呀，咱是个难对付的疯子捏！", 
            HIGH = "这就是你们得到的全部吗？", 
            MID = "咱还没有放弃捏！", 
            LOW = "伍德莱格不是懦夫捏！", 
            EMPTY = "是捏！ 你赢了，混蛋！" 
        },
        WETNESS = {
            FULL = "咱的骨头都湿透了捏！", 
            HIGH = "咱喜欢咱的水留在咱的船里捏。", 
            MID = "咱的海盗衬衫被水打了捏。", 
            LOW = "咱的裤子都湿透了捏！", 
            EMPTY = "哎呀！一场风暴正在酝酿之中捏。" 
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
            FULL = "养料充足, 茁壮生长捏！",
            HIGH = "树木丛生，百草丰茂捏。",
            MID = "努力吸收养分捏。",
            LOW = "阳光, 雨露, 浇水, 施肥。",
            EMPTY = "株枯木朽, 根叶萧疏捏！"
        },
        SANITY = {
            FULL = "碧玉妆成一树高，万条垂下绿丝绦。",
            HIGH = "庭中有奇树，绿叶发华滋。",
            MID = "桑之未落，其叶沃若。",
            LOW = "惟草木之零落兮，恐韶华之迟暮。",
            EMPTY = "落木萧萧捏！草木尽凋捏！"
        },
        HEALTH = {
            FULL = "枝繁叶茂捏！",
            HIGH = "嫩绿的叶片显得光亮捏！",
            MID = "城上草, 根不高, 风霜早。",
            LOW = "草木皆兵捏！",
            EMPTY = "木已成舟捏..."
        },
        WETNESS = {
            FULL = "真的真的湿了捏！",
            HIGH = "真的湿了捏！",
            MID = "夜来风雨声捏。",
            LOW = "下雨了捏！哦吼！",
            EMPTY = "小露珠！"
        }
    },
    WURT = { 
        HUNGER = {
            FULL = "Glurgh，咱不要了捏。",
            HIGH = "咱不饿, florpt捏。",
            MID = "咱还能吃得下一些捏。",
            LOW = "咱很需要食物捏！",
            EMPTY = "咱真的很饿很饿捏！"
        },
        SANITY = {
            FULL = "好开心捏！",
            HIGH = "精神很好, flort捏。",
            MID = "Glurgh, 咱的头部受伤了捏。",
            LOW = "可怕的黑影要过来了捏！",
            EMPTY = "Glargh, 可怕的噩梦怪物捏！！"
        },
        HEALTH = {
            FULL = "咱很健康, florpt!",
            HIGH = "咱感觉很好!",
            MID = "咱需要帮助，咱的鳞片掉了一些...",
            LOW = "呜咽，疼得厉害...",
            EMPTY = "救...命...啊捏！！！"
        },
        WETNESS = {
            FULL = "啊哈哈，水花溅呀溅捏！！",
            HIGH = "咱的鳞片很舒服捏！",
            MID = "Mermfolk 喜欢水, florp!",
            LOW = "Ahh... 有点水更好, florp!",
            EMPTY = "太干燥了, glorp."
        }
    },
    WORTOX = { 
        HUNGER = {
            FULL = "就不应该吃这么饱，肚子撑的要命捏！",
            HIGH = "“魂”足饭饱，去恶作剧吧捏！Hyuyu!",
            MID = "需要少量的灵... 如此致命捏。",
            LOW = "咱想要一个美味的灵魂捏！恶作剧暂且延后捏！",
            EMPTY = "咱对灵魂的渴望越来越贪婪捏！"
        },
        SANITY = {
            FULL = "头脑清醒...欢乐时光即将到来捏！Hyuyu!",
            HIGH = "咱能吸点灵魂来保持咱头脑清醒吗?",
            MID = "害！刚太跳了，现在有点头痛...",
            LOW = "咱好羡慕这些影子的戏法! Hyuyu!",
            EMPTY = "咱的思想处于一个纯粹疯狂的新境界!"
        },
        HEALTH = {
            FULL = "咱现在状态绝佳，可以尽情捣蛋捏！",
            HIGH = "只是擦伤，一个灵魂就可以把它修复捏！",
            MID = "咱需要一些灵魂来抚平这些伤口... Hyuyu!",
            LOW = "咱自己的灵魂开始变得脆弱...",
            EMPTY = "咱的灵魂将不再属于咱! Hyuyu..."
        },
        WETNESS = {
            FULL = "咱完全湿透了!",
            HIGH = "咱就是这条街最潮湿的恶魔!",
            MID = "不久的将来这会有一只湿漉漉的恶魔捏！",
            LOW = "世界正赐予咱一场淋浴!",
            EMPTY = "如果咱想保持干燥的话，咱应该都留意一下天气捏！"
        }
    },
    WANDA = { 
        HUNGER = {
            FULL = "咱需要一段时间来消化这全部捏！", 
            HIGH = "咱仍然从之前吃饱了捏。或之后捏。", 
            MID = "咱有足够的时间吃点零食休息捏！", 
            LOW = "咱的胃是它自己流逝的时间捏！", 
            EMPTY = "如果咱现在不吃东西，时间会很快赶上咱捏！" 
        },
        SANITY = {
            FULL = "这个时间线的一切看起来都这么正常捏！", 
            HIGH = "感觉足够宏伟，可以实现一些量子飞跃捏！", 
            MID = "如果咱不带着表，咱就不知道现在是什么时间了捏！", 
            LOW = "现实正在分崩离析捏！", 
            EMPTY = "你永远也抓不到咱捏！过去、现在或将来捏！" 
        },
        HEALTH = {
            FULL = "他们说你的20岁，毕竟是你最好的岁月捏！", 
            HIGH = "仍然年轻，充满活力捏！", 
            MID = "等待一声滴答捏！咱需要一点时间来恢复捏！", 
            LOW = "咱只是需要更多的时间捏！", 
            EMPTY = "咱的沙漏的沙子快要用完了捏！" 
        },
        WETNESS = {
            FULL = "时间就像雨水，流逝不止捏！", 
            HIGH = "如果持续下去，咱的怀表就会生锈捏！", 
            MID = "咱有多少年没这么湿了？", 
            LOW = "哦，打扰捏！咱需要从这场雨中找到一些掩护捏！", 
            EMPTY = "与旅行的时间复杂性相比，一点点雨算不了什么捏！" 
        }
    },
    WALTER = {
        HUNGER = {
            FULL = "松树先锋队员总是饱腹奔跑捏！", 
            HIGH = "咱应该为咱们的下一次徒步旅行准备一份零食捏。", 
            MID = "咱希望咱在沃比里打包了一些零食...", 
            LOW = "咱希望咱们能吃到更多捏！", 
            EMPTY = "别担心，沃比，咱们很快就会找到一些肮脏的东西捏！" 
        },
        SANITY = {
            FULL = "咱的先锋意识比以往任何时候都要好捏！", 
            HIGH = "一个故事来缓解紧张气氛怎么样？", 
            MID = "你也听到了吗 沃比？", 
            LOW = "嘿，沃比，你看到了吗？捏！", 
            EMPTY = "咱的故事中的怪物是真实存在的捏！" 
        },
        HEALTH = {
            FULL = "这里没有瘀伤或蜜蜂叮蛰捏！", 
            HIGH = "没有松树先锋无法处理的事情捏！", 
            MID = "咱的急救培训即将派上用场捏！", 
            LOW = "沃比应该把咱带到安全的地方捏！", 
            EMPTY = "这里危险捏！沃比..." 
        },
        WETNESS = {
            FULL = "现在咱浑身都是褶皱捏！", 
            HIGH = "有没有人记得打包毛巾？", 
            MID = "咱所有的徽章都湿透了捏！", 
            LOW = "只是一点水捏！", 
            EMPTY = "咱经历过更糟糕的风暴捏！" 
        },
        WOBY = {
            FULL = "该出发了，伙伴捏！", 
            MID = "伙伴，要来些零食吗？", 
            LOW = "嘿，来这里，咱们去找些吃的捏。" 
        }
    },

    WONKEY = {
        HUNGER = {
            FULL = "哦可 哦咦可 咦可.",
            HIGH = "咦哦哦哦哦哦哦可.",
            MID = "咦可 咦齐咦！",
            LOW = "咦哦咦 哦哦哦可.",
            EMPTY = "哦可 咦咦可 哦哦哦."
        },
        SANITY = {
            FULL = "哦其 咦 哦哦哦哦哦哦！",
            HIGH = "咦哦哦哦 哦哦哦可咦.",
            MID = "哦咦可 咦齐 哦哦哦.",
            LOW = "咦咦咦 哦哦哦可",
            EMPTY = "哦咦哦咦齐 咦可哦哦哦！"
        },
        HEALTH = {
            FULL = "哦哦哦哦咦可咦 哦哦哦.",
            HIGH = "哦咦齐咦齐.",
            MID = "哦哦哦齐 哦哦哦哦哦哦.",
            LOW = "哦咦齐 哦哦哦齐咦可！",
            EMPTY = "哦哦哦咦可 哦咦齐哦哦哦"
        },
        WETNESS = {
            FULL = "咦可 咦齐 哦咦哦咦.",
            HIGH = "哦哦哦齐 咦齐.",
            MID = "咦可咦 哦哦哦齐！",
            LOW = "哦哦哦可 哦哦哦可咦齐.",
            EMPTY = "咦咦哦哦哦可咦齐！"
        }
    },
    
    WATHGRITHR = {
        HUNGER = {
            FULL = "岂曰没饱，吃咱一矛捏！",
            HIGH = "连呼吸都在渴望战斗捏。",
            MID = "猩红腐败的味道诱惑着咱...",
            LOW = "咱渴望一场盛宴捏！",
            EMPTY = "饿死也不吃素捏！"
        },
        SANITY = {
            FULL = "扫破天际，点落星辰捏！",
            HIGH = "世界都是咱的舞台捏。",
            MID = "此刻正是 审判之时捏。",
            LOW = "长矛失去了光泽，灵魂陷入腐败...",
            EMPTY = "诸神黄昏, 诸神黄昏捏！"
        },
        HEALTH = {
            FULL = "现在是女武神时间捏！",
            HIGH = "绝不退让捏！",
            MID = "再次拿起了武器，为了咱的伙伴捏。",
            LOW = "咱可以被毁灭，但绝不会被打败捏！",
            EMPTY = "咱的人生演出迎来了小谢幕……"
        },
        WETNESS = {
            FULL = "咱完全湿透了捏！",
            HIGH = "一个战士在这雨天无法战斗捏！",
            MID = "咱的护甲会生锈捏！",
            LOW = "让暴风雨来的更猛烈些吧捏。",
            EMPTY = "干澡够了继续战斗捏！"
        },
        INSPIRATION = {
            FULL = "咱, WIGFRID，绝对的信仰!",
            HIGH = "愚蠢的对手捏！",
            MID = "众神指引着咱，屈服吧!",
            LOW = "雅典娜为咱祝福捏！",
            EMPTY = "让激战为咱开嗓吧捏！"
        }
    },
    WENDY = {
        HUNGER = {
            FULL = "咱和姐姐美玉无瑕捏。",
            HIGH = "姐姐，你要吃些零食吗？",
            MID = "这吃食儿是咱一人的，还是别的姐姐都有？",
            LOW = "吃不饱饥荒风雨黄昏后，忘不了新愁与旧愁捏。",
            EMPTY = "姐姐，咱不能陪着你了捏！"
        },
        SANITY = {
            FULL = "气质美如兰，才华馥比仙捏。",
            HIGH = "温蒂如今也是冰雪聪明的捏。",
            MID = "心较比干多一窍，病如西子胜三分捏。",
            LOW = "姐姐，你看到它们了吗？快和咱逃离这里捏！",
            EMPTY = "姐姐大人，对不起捏！"
        },
        HEALTH = {
            FULL = "天降大任托红颜，柔肩敢担，姐妹连环。",
            HIGH = "咱是个多愁多病的身，姐姐是倾国倾城的貌捏。",
            MID = "态生两靥之愁，娇袭一身之病捏。",
            LOW = "花谢花飞飞满天，红消香断有谁怜？",
            EMPTY = "天尽头，何处有芳丘？"
        },
        WETNESS = {
            FULL = "想眼中有多少泪珠儿，怎经得秋流到冬尽，春流到夏捏！",
            HIGH = "这是雨水······还有咱的眼泪捏。",
            MID = "温蒂和姐姐都湿透了捏！",
            LOW = "水灵灵的温蒂捏。",
            EMPTY = "这是姐姐的眼泪吗？"
        },
        ABIGAIL = {
            FULL = "天降大任托红颜, 柔肩敢担, 姐妹连环。",
            HIGH = "咱是个多愁多病的身, 姐姐是倾国倾城的貌捏。",
            MID = "态生两靥之愁, 娇袭一身之病捏。",
            LOW = "花谢花飞飞满天, 红消香断有谁怜？",
            EMPTY = "天尽头, 何处有芳丘？"
        }
    },
    WOODIE = {
        HUNGER = {
            FULL = "全部都满了捏！",
            HIGH = "对于砍树仍然足够捏。",
            MID = "能力需要一个小吃捏！",
            LOW = "正餐铃响了捏！ ",
            EMPTY = "伍迪在挨饿捏！"
        },
        SANITY = {
            FULL = "伍迪可以演奏小提琴曲捏！",
            HIGH = "伍迪精力充足, 需要伍迪工作吗?",
            MID = "伍迪希望午睡后再工作捏。",
            LOW = "伍迪莫得精神, 伍迪无法工作",
            EMPTY = "所有恐惧都是真实的，还有伤害捏！"
        },
        HEALTH = {
            FULL = "啦啦啦, 咱是砍树的小当家~",
            HIGH = "大难不死，必有后福捏。",
            MID = "可以和使用一些物品来变得健康",
            LOW = "这是痛苦真正的开始……",
            EMPTY = "真的.无法再..战斗了..."
        },
        WETNESS = {
            FULL = "这鬼天气导致咱不能砍树捏。",
            HIGH = "因为这些雨水让格子花呢不再保暖捏。",
            MID = "咱获得了相当的水分捏。",
            LOW = "格子花呢很温暖，也很潮湿捏。",
            EMPTY = "对咱几乎不受影响捏。"
        }
    },
    
    ANIMAL = {
        
        HUNGER = {
            FULL = "野兽吃饱了捏！",
            HIGH = "野兽伺机而动捏。",
            MID = "野兽需要塞牙捏！",
            LOW = "野兽饿了捏！ ",
            EMPTY = "小动物在挨饿捏！"
        },
        SANITY = {
            FULL = "野兽精神充沛捏！",
            HIGH = "野兽精力充足",
            MID = "野兽希望能小憩",
            LOW = "野兽莫得精神, 野兽需要休息",
            EMPTY = "野兽需要冬眠..."
        },
        HEALTH = {
            FULL = "野兽非常健康捏。",
            HIGH = "野兽受到一些擦伤捏。",
            MID = "野兽在舔自己的伤口捏。",
            LOW = "野兽留了很多血捏。",
            EMPTY = "夹着尾巴逃跑了捏。"
        },
        WETNESS = {
            FULL = "野兽被淹没在水里捏。",
            HIGH = "野兽毛皮都湿了捏！",
            MID = "野兽讨厌水捏。",
            LOW = "野兽头上一点水滴捏。",
            EMPTY = "野兽不受影响捏。"
        }
    },

    
    
    MUSHA = {
        HUNGER = {
            FULL = "好饱呀~咱真的一点都吃不下了",
            HIGH = "吃饱惹,咱们去冒险吧捏！",
            MID = "小凤凰,你饿了吗咱们去找吃的吧",
            LOW = "咱真的好想吃美味的奶油苹果啊",
            EMPTY = "小凤凰看起来很好吃的样子，不行小凤凰是咱的好朋友"
        },
        SANITY = {
            FULL = "不管在什么时候都要保持皇家的优雅~",
            HIGH = "没关系的小凤凰会陪着咱",
            MID = "周围有点可怕的东西",
            LOW = "黑暗围绕在咱身边",
            EMPTY = "小凤凰咱好害怕呀"
        },
        HEALTH = {
            FULL = "Musha很强捏！能单挑全世界",
            HIGH = "小凤凰会和咱并肩作战",
            MID = "咱的笛子呢，音乐充满魔法可以治愈伤痕",
            LOW = "呜呜呜，好痛啊有人来帮帮咱嘛",
            EMPTY = "快逃跑，躲起来捏！"
        },
        WETNESS = {
            FULL = "呜Musha湿透了，想要去换衣服", 
            HIGH = "全身湿哒哒的", 
            MID = "这好难弄干", 
            LOW = "咱喜欢小凤凰在水里嘻嘻的样子", 
            EMPTY = "微风吹拂着细雨，夹杂着泥土的芬芳捏！" 
        },
        STAMINA = {
            FULL = "Musha有了力量就要干什么？教大家听话捏！", 
            HIGH = "咱还不累咱们继续冒险吧", 
            MID = "咱有点累了，咱想休息一下了", 
            LOW = "好困呀~感觉一闭眼就能睡着", 
            EMPTY = "咱感觉意识都模糊了，咱快要晕了" 
        },
        SPELLPOWER = {
            FULL = "风暴捏！火焰捏！大地捏！听从Musha的指挥捏！", 
            HIGH = "你惹错人惹捏！谁也别小看Musha", 
            MID = "咱的魔力不足了，咱想休息一下了", 
            LOW = "呜~魔力快要枯竭了", 
            EMPTY = "咱的魔力护盾失效了，咱真的一点魔力都没有了捏！" 
        }
    },
    
    
    ELAINA = {
        HUNGER = {
            FULL = "一切都准备好了，一起去旅行叭", 
            HIGH = "下午茶时间到", 
            MID = "有点饿了，沙耶酱快喂咱吃牛角包", 
            LOW = "才不要吃蘑菇，咱要吃烤欢猪捏！", 
            EMPTY = "好饿好饿，但是蘑菇不可以捏！" 
        },
        SANITY = {
            FULL = "聪明绝顶的美少女是谁？没错就是咱", 
            HIGH = "头好痒啊，要长脑子了", 
            MID = "脑袋有点空空的，休息会吧", 
            LOW = "黑色恶魔，怎么还在虚张声势", 
            EMPTY = "来一场简单的试炼吧捏！" 
        },
        HEALTH = {
            FULL = "你竟敢弄伤咱，咱要让你好看", 
            HIGH = "你居然忍心看美少女流血，变态捏！", 
            MID = "该来个治愈魔法疗伤一下了呢", 
            LOW = "咱的旅途难道就要终止了吗", 
            EMPTY = "要被回旋镖榨干了" 
        },
        WETNESS = {
            FULL = "火焰啊，焚烧吧，驱散这无尽的雨", 
            HIGH = "喂，你是故意要看本美少女湿透的吗", 
            MID = "天青色等烟雨，而咱在等你", 
            LOW = "雨越下越大，芙兰老师你还好吗", 
            EMPTY = "咱的魔女法袍呢" 
        },
        MAGIC = {
            FULL = "咱的魔法会把你们撕成碎片捏！", 
            HIGH = "勉强还可以给你来个粗糙强化，需要吗？需要吗？", 
            MID = "也许你需要咱帮你读个月圆呢", 
            LOW = "小穹快把鸽子汤炫咱嘴里", 
            EMPTY = "可以再吃一份鸽子汤吗" 
        }
    },
    
    SORA = {
        HUNGER = {
            FULL = "羊有跪乳之恩，鸦有反哺之义捏！", 
            HIGH = "蒸羊羔，蒸熊掌，蒸鹿尾儿，烧花鸭.....", 
            MID = "御厨 御厨  宫中可有吃食？", 
            LOW = "食不言  寝不语", 
            EMPTY = "来人 上菜  大肉丸吧 " 
        },
        SANITY = {
            FULL = "昼短苦夜长，何不秉烛夜游？", 
            HIGH = "咱们终将失去年少的自己捏！", 
            MID = "君之喜怒哀乐即吾之春夏秋冬捏！", 
            LOW = " 三里清风三里路，步步清风再无你 捏！", 
            EMPTY = "寡人倍感爱之所失" 
        },
        HEALTH = {
            FULL = "果果小队，正在待命", 
            HIGH = "勇往直前，果果万岁捏！", 
            MID = "刀下生，刀下死", 
            LOW = "是时候重拳出击了捏！", 
            EMPTY = "咱命由咱不由天捏！" 
        },
        WETNESS = {
            FULL = "温泉？泳池？夏威夷？", 
            HIGH = "咱的心好冷", 
            MID = "雨一直下，气氛不算融洽捏。。。", 
            LOW = "清泉幻化相思雨，惹得冰川泪几行捏！", 
            EMPTY = "雨静人心 静心听雨 夜雨养心" 
        }
    },

    
    XUANER = {
        HUNGER = {
            FULL = "璇儿吃的可饱了呢捏！", 
            HIGH = "师傅说，修行之人不可贪恋口舌之欲", 
            MID = "干饭人，干饭魂，璇儿要做人上人捏！干饭啦！", 
            LOW = "师傅不在，璇儿现在能吃下一整头牛", 
            EMPTY = "不给璇儿吃东西，璇儿就要饿死啦" 
        },
        SANITY = {
            FULL = "师傅说，修行之人切勿胡思乱想捏！", 
            HIGH = "遭了捏！璇儿要走火入魔啦捏！", 
            MID = "这是入魔的前兆吗？璇儿感觉不太好捏。", 
            LOW = "璇儿好像看见师傅了捏！", 
            EMPTY = "师傅，璇儿入魔了，快救救璇儿捏！" 
        },
        HEALTH = {
            FULL = "璇儿很健康也很强捏！", 
            HIGH = "一点小伤，不足畏惧捏！", 
            MID = "璇儿还能大战三百回合捏！", 
            LOW = "即使重伤，璇儿也绝不后退捏！", 
            EMPTY = "师傅，璇儿快不行了捏！" 
        },
        WETNESS = {
            FULL = "璇儿被淋成落汤鸡啦捏！", 
            HIGH = "璇儿湿透了，快找个地方避避雨吧", 
            MID = "可恶啊，这雨为何还不停捏！", 
            LOW = "待璇儿修行有成，区区小雨何足畏惧捏！", 
            EMPTY = "咦？似乎下雨了呢" 
        }
    },
    
    YANGJIAN = {
        HUNGER = {
            FULL = "辟谷之术，何需饮食捏。",
            HIGH = "咱力诛八怪，各位想必听说过捏。",
            MID = "凡人食其物，仙人嗅其气捏。",
            LOW = "当返真君庙，受用香火捏。",
            EMPTY = "辟谷失术，不宜再战捏。"
        },
        SANITY = {
            FULL = "谦谦君子，温润如玉捏。",
            HIGH = "仪容清俊貌堂堂，两耳垂肩目有光捏。",
            MID = "似道非道，似俗非俗捏。",
            LOW = "母亲！舅舅竟这般无情捏。",
            EMPTY = "何方妖孽，乱吾心神捏！" 
        },
        HEALTH = {
            FULL = "修得八九玄中妙，任尔纵横在世间捏。",
            HIGH = "心高不认天家眷，性傲归神住灌江捏。",
            MID = "哮天犬，一起上吧！",
            LOW = "元神修在泥丸宫，肉身虽灭人不亡捏。",
            EMPTY = "梅山兄弟，速来助咱捏！"
        },
        WETNESS = {
            FULL = "云清落雨，水澹生烟捏。", 
            HIGH = "昨夜观云不知意，今朝甘霖冷湿身捏！", 
            MID = "沾衣欲湿杏花雨捏。", 
            LOW = "何妨吟啸且徐行捏。", 
            EMPTY = "吹面不寒杨柳风捏。" 
        }
    },
    NEZA = {
        HUNGER = {
            FULL = "吃饱了，去东海耍耍？",
            HIGH = "咱这力气不知拿不拿的动那金箍棒捏。",
            MID = "杀人不眨眼，吃人不放盐捏。",
            LOW = "吃点龙…猪肉吧！",
            EMPTY = "小爷咱该回家吃饭了捏。"
        },
        SANITY = {
            FULL = "龙种自然非凡相，妙龄端不类凡尘捏。",
            HIGH = "天上麒麟子，烟霞彩凤仙捏。",
            MID = "神奇多敏悟，骨秀更清妍捏。",
            LOW = "李靖那厮，伤了咱心捏。",
            EMPTY = "怎么，咱三个头都疼了起来捏。"
        },
        HEALTH = {
            FULL = "身带六般神器械，飞腾变化广无边捏。",
            HIGH = "小妖怪们，咱来找你们啦捏。",
            MID = "两眼是照妖镜，双腿是追风马捏。",
            LOW = "去他个鸟命捏！咱命由咱，不由天捏！",
            EMPTY = "若是有杨师兄相助就好了捏。"
        },
        WETNESS = {
            FULL = "梦回陈塘关捏。", 
            HIGH = "既是那老龙王能奈咱何？", 
            MID = "带上混天绫去那河边痛快戏水去捏！", 
            LOW = "真是令人好兴致捏！", 
            EMPTY = "鱼戏莲叶东捏。" 
        }
    },
    MONKEY_KING = {
        HUNGER = {
            FULL = "俺可不像那呆子总想着吃捏。",
            HIGH = "可知俺的定海神针有多重捏。",
            MID = "蟠桃倒也中吃捏。",
            LOW = "孩儿们，为咱备好宴席捏。",
            EMPTY = "师傅，咱去化些斋饭捏。"
        },
        SANITY = {
            FULL = "身穿金甲亮堂堂，头戴金冠光映映捏。",
            HIGH = "叫俺美猴王捏！",
            MID = "一双怪眼似明星，两耳过肩查又硬捏。",
            LOW = "回想起困囚五行山捏。",
            EMPTY = "师傅莫要念那紧箍咒捏！"
        },
        HEALTH = {
            FULL = "你可知道你孙爷爷的手段捏。",
            HIGH = "上天入地,穿山过海,无所不至,无拘无束捏。",
            MID = "俺的金箍棒磕着就死，擦着就伤捏。",
            LOW = "咱的本领？嗯…都是无师自通的捏。",
            EMPTY = "好妖精，倒有些手段捏。"
        },
        WETNESS = {
            FULL = "风雨雷电，真是讨打捏。", 
            HIGH = "水滚出去!", 
            MID = "该死的湿漉漉捏！", 
            LOW = "咱的毛都湿了捏。", 
            EMPTY = "微风细雨，不知花果山变作怎样美景捏。" 
        }
    },
    MYTH_YUTU = {
        HUNGER = {
            FULL = "嫦娥姐姐，咱吃饱了捏。",
            HIGH = "咱有的是力气捣药捏。",
            MID = "吸残清露瑶天晓，捣药长生玉杵奇捏。",
            LOW = "咱没想吃唐僧肉捏。",
            EMPTY = "咱现在一口气能吃八百根大萝卜捏。"
        },
        SANITY = {
            FULL = "团身一块毛如玉，展足千山蹄若飞捏。",
            HIGH = "双睛红映，犹欺雪上点胭脂捏。",
            MID = "月有阴晴圆缺捏。",
            LOW = "月宫很美，也很孤寂捏。",
            EMPTY = "嫦娥姐姐，咱好害怕捏！"
        },
        HEALTH = {
            FULL = "可以不用捣药了吗？玩去喽！",
            HIGH = "狡兔三窟，别想抓住咱捏。",
            MID = "但愿人长久捏。",
            LOW = "打架别找咱，去找那个金蟾捏。",
            EMPTY = "嘤, 咱快要被打回原形了捏。"
        },
        WETNESS = {
            FULL = "这么湿滑，咱还怎么蹦蹦跳跳捏。", 
            HIGH = "咱现在是落汤兔，呜呜~", 
            MID = "兔子洞都快要被淹了捏。", 
            LOW = "咱的毛都被打湿了捏。", 
            EMPTY = "微风吹拂着细雨，夹杂着泥土的芬芳捏！" 
        }
    },
    WHITE_BONE = {
        HUNGER = {
            FULL = "怕什么，咱现在不想吃你捏。",
            HIGH = "人心血肉，甚是美味捏。",
            MID = "不知那唐三藏何时路过此地捏。",
            LOW = "不知那唐三藏何时路过此地捏。",
            EMPTY = "没有肉吃咱便要吃队友捏！"
        },
        SANITY = {
            FULL = "待吾略施小计，唐僧手到擒来",
            HIGH = "化作美人，冰肌藏玉骨，衫领露酥胸",
            MID = "咱怎觉三魂不稳，七魄不定？",
            LOW = "咱怎觉三魂不稳，七魄不定？",
            EMPTY = "附近仿佛有其它妖气捏。"
        },
        HEALTH = {
            FULL = "千年尸魔成精，阴风化雾藏形捏。",
            HIGH = "小的们留守洞中，咱自有妙计捏。",
            MID = "咱有“解尸法”，遇险好逃脱捏。",
            LOW = "咱有“解尸法”，遇险好逃脱捏。",
            EMPTY = "风卷孤芳落，魂去尸骨无捏。"
        },
        WETNESS = {
            FULL = "高于75%…完全湿身捏！", 
            HIGH = "55%…咱湿透了，哇！背包好隔水，把咱装进去吧！", 
            MID = "35%…咱很湿捏！咱去，背包也湿了捏！", 
            LOW = "15%…咱只湿了一小块，还不足为惧捏！", 
            EMPTY = "咱有一点点潮湿……" 
        }
    },
    PIGSY = {
        HUNGER = {
            FULL = "别问俺有没有吃饱，好吃的都拿出来捏。",
            HIGH = "总是七分饱，都忘了吃饱是什么滋味捏。",
            MID = "俺老猪的肚子早就饿扁了捏。",
            LOW = "俺老猪的肚子早就饿扁了捏。",
            EMPTY = "走不动了，实在是走不动了捏。"
        },
        SANITY = {
            FULL = "粗柳簸箕细柳斗，世上谁嫌男人丑捏。",
            HIGH = "丈母娘捏！若是取经不成，俺还会回来的捏。",
            MID = "你回你的流沙河，咱回咱的高老庄捏。",
            LOW = "你回你的流沙河，咱回咱的高老庄捏。",
            EMPTY = "明明是位女菩萨，偏说她是妖精捏。"
        },
        HEALTH = {
            FULL = "俺老猪是上界的天蓬元帅下凡捏。",
            HIGH = "就是九天荡魔祖师来了咱也不惧捏。",
            MID = "俺老猪皮糙肉厚的，不好吃捏。",
            LOW = "俺老猪皮糙肉厚的，不好吃捏。",
            EMPTY = "猴哥！快来救咱捏！"
        },
        WETNESS = {
            FULL = "高于75%…完全湿身捏！", 
            HIGH = "55%…咱湿透了，哇！背包好隔水，把咱装进去吧！", 
            MID = "35%…咱很湿捏！咱去，背包也湿了捏！", 
            LOW = "15%…咱只湿了一小块，还不足为惧捏！", 
            EMPTY = "咱有一点点潮湿……" 
        }
    },
    MADAMEWEB = {
        HUNGER = {
            FULL = "飞鸟尽，蛛网藏捏。",
            HIGH = "人家才不想一天到晚趴在蛛网上捏。",
            MID = "蝴蝶松饼、盐焗蜗牛、炖兔子……",
            LOW = "是时候收网了捏。",
            EMPTY = "是时候收网了捏。"
        },
        HEALTH = {
            FULL = "千丝盖天罗，万缕铺地网捏。",
            HIGH = "求咱网开一面？休想捏。",
            MID = "请师兄为咱报仇雪恨捏。",
            LOW = "请师兄为咱报仇雪恨捏。",
            EMPTY = "孩儿们，各自逃命去吧捏。"
        },
        SANITY = {
            FULL = "汗沾粉面花含露，尘染蛾眉柳带烟捏。",
            HIGH = "似嫦娥临下界，仙子落凡尘捏。",
            MID = "怎么不见咱那六个姐妹捏。",
            LOW = "怎么不见咱那六个姐妹捏。",
            EMPTY = "若是潜心修行，何至如此捏。"
        },
        WETNESS = {
            FULL = "高于75%…完全湿身捏！", 
            HIGH = "55%…咱湿透了，哇！背包好隔水，把咱装进去吧！", 
            MID = "35%…咱很湿捏！咱去，背包也湿了捏！", 
            LOW = "15%…咱只湿了一小块，还不足为惧捏！", 
            EMPTY = "咱有一点点潮湿……" 
        }
    },
}