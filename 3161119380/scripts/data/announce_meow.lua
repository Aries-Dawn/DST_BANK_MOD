




return {
    ID = "meow", 
    NAME = "慕斯喵喵叫", 
    TIP = "蘑菇慕斯版本的喵喵叫！\n记得在物品收藏里解锁爱心󰀍表情！", 
    DEFAULT = { 
        
        COOKPOT = {
            HE = {
                ING = {
                    "主人～锅里煮的是什么好吃的喵？让人家尝一小口好不好嘛󰀍～",  
                    "亲爱的主人～锅里藏着什么美味呀？可以让人家偷偷尝一口嘛󰀍～",  
                    "人家也想吃这个喵！主人最好了喵󰀍～"  
                    },
                    ED = {"{FOOD} 出锅啦喵～人家可以偷偷尝一口嘛？","{FOOD} 热乎乎出锅啦～主人快看人家尾巴都翘起来了喵！可以尝一小口嘛？{ADJ}"}
            },
            FIRE = {"用慢火", "用大火", "用小火", ""},
            WAY = {"蒸", "煮", "焖", "炖", "煎", "烤", "炒", "炸"},
            ME = {
                "人家用{FIRE}{WAY}了一整锅{FOOD}喵～主人要来试吃人家的爱心料理嘛？{ADJ}",  
                "主人快看这个{COOKPOT}里～人家特意{FIRE}{WAY}了{FOOD}喵！{ADJ}",  
                "咕噜咕噜～香甜的{FOOD}马上出锅喵！{ADJ}",  
                "新鲜出炉的{WAY}{FOOD}喵～{ADJ}",  
                "喵呜～超好吃的{FOOD}大特价喵！{ADJ}",  
                "不管{COOKPOT}是小鱼干还是{FOOD}，人家都有认真保温喵～{ADJ}"  
            }
        },
        
        SKILLTREE = {
            I = "人家",
            XP = "{PLAYER}还有 {XP} 点洞察喵～󰀍",
            ACTIVATED = "{PLAYER}已点亮『{SKILL_NAME}』喵～󰀍\n    ({SKILL_DESC})",
            ACTIVATABLE = "{PLAYER}可以点亮『{SKILL_NAME}』喵～󰀍\n    ({SKILL_DESC})",
            UNACTIVATABLE = "{PLAYER}尚未点亮『{SKILL_NAME}』喵～󰀍\n    ({SKILL_DESC})"
        },
        DEFEAT = "{NAME} 已被打败了喵！",
        
        TREE = {
            SOME = "人家附近有 {COUNT} 个{NAME}，其中 {NUM} 个长得又高又大喵～󰀍",
            ALL = "人家附近有 {COUNT} 个{NAME}，它们都长得又高又大喵！"
        },
        
        PAPER = "人家附近有 {COUNT} 个{NAME}，其中就有 {ITEM_NAME}喵～󰀍",
        
        COUNT = {
            ADJ = {
                ON = "『已激活』",
                OFF = "『未激活』"
            },
            ONE = {"{NAME} 在人家这里喵～󰀍", "人家这里有个 {NAME} 喵～󰀍"},
            MANY = "人家附近有 {COUNT} 个 {NAME}喵～󰀍",
            HERE = "人家爪子下面有 {COUNT} 个{NAME}喵～󰀍",
            MANY_HEA = "人家附近有 {COUNT} 个{NAME}, 其中这个{NAME}还有 {HP} 点生命喵～󰀍",
            ONE_HEA = "[{STAT}:{HP}/{MP}] {NAME} 在人家这里喵～󰀍",
            ONE_BUNDLE = "这儿有个{NAME}，里面包有『{BUNDLE}』喵～󰀍",
            MANY_BUNDLE = "人家旁边有 {COUNT} 个{NAME}, 其中这个打包了『{BUNDLE}』喵～󰀍",
            BUNDLE = "{COUNT}个{NAME}"
        },
        
        MEATRACK = {
            ADJ = {
                FULL = "已经风干好了",
                FRESH = "还在晾晒着"
            },
            SOME = "人家附近有 {COUNT} 个{NAME}，其中 {NUM} 个{ADJ}食物喵～󰀍",
            ALL = "人家附近有 {COUNT} 个{NAME}，上面的食物都{ADJ}喵～󰀍"
        },
        
        HONEY = {
            ADJ = {
                FULL = "挂满了",
                HAVE = "长出了"
            },
            SOME = "人家附近有 {COUNT} 个{NAME}，有 {NUM} 个上面已经{ADJ}蜂蜜喵～󰀍",
            ALL = "人家附近有 {COUNT} 个{NAME}，上面都{ADJ}蜂蜜喵～󰀍"
        },
        
        CROP = {
            ADJ = {
                SEED = "还是种子喵～󰀍",
                GROW = "还在生长期喵～󰀍",
                FULL = "已经成熟喵～󰀍",
                OVER = "已经巨大！",
                ROT = "已经腐烂喵～󰀍"
            },
            DESCRIBE = "这里种了 {COUNT} 颗{NAME}，其中 {NUM} 颗{ADJ}",
            EQUAL = "这里种了 {COUNT} 颗{NAME}，它们全都{ADJ}"
        },
        
        PLANT = {
            ADJ = {
                IDLE = "等着收取",
                DEAD = "还没施肥"
            },
            DESCRIBE = "这里种植了 {COUNT} 个{NAME}，其中 {NUM} 个{ADJ}喵～󰀍",
            EQUAL = "这里种植了 {COUNT} 个{NAME}，都{ADJ}喵～󰀍",
            DEFAULT = "这里共种植了 {COUNT} 个 {NAME}喵～󰀍"
        },
        
        SPIDERDEN = {
            ADJ = "三级",
            ONLY = "这里有个{ADJ}{NAME}喵～󰀍",
            EQUAL = {"这 {COUNT} 个{NAME}都到 {ADJ} 了喵～󰀍",
                     "人家附近有 {COUNT} 个{NAME}, 它们全都到{ADJ}了喵～󰀍"},
            GREATER = "人家附近有 {COUNT} 个{NAME}, 其中有 {NUM} 个是 {ADJ}{NAME}喵～󰀍",
            LESS = "人家附近有 {COUNT} 个 {NAME}喵～󰀍"
        },
        
        DEER = "人家附近有 {COUNT} 只{NAME}, 其中 {NUM} 只长过鹿角喵～󰀍",
        
        PORTAL = {
            ON = "人家已经在摸{NAME}了！",
            OFF = "{NAME}在人家这里, 快准备触摸喵～󰀍"
        },
        
        FIRE = "{NAME} 起火了喵！！！",
        BURNT = "呜呜呜, {NAME} 被烧毁了喵...",
        
        PLAYER = {
            
            GREET = {"{PLAYER}~我蹭我蹭，嘿嘿，和亲爱的在一起真开心", "如果我是宫殿里的公主的话……亲爱的{PLAYER}一定会骑着白马来接人家的，对吧对吧！",
            "被我迷到目不转睛了吗，{PLAYER}？嗯嗯，喜欢就多看看", "{PLAYER}，亲爱的，我们快出发吧！"},
            
            GHOST = {
                WE = {"{PLAYER}, 我们都是幽灵！", "不！我和{PLAYER}都寄了！",
                      "要一起去找试金石吗？{PLAYER}"},
                ME = {"{PLAYER}, 你可以救救人家吗？", "求求你了, {PLAYER}, 你能让人家复活吗?",
                      "复活就拜托你了！ 亲爱的{PLAYER}！"},
                ENT = {"可怜的{PLAYER}, 有什么能救你？", "{PLAYER}, 人家一定会救你的！",
                       "{PLAYER}为自己的粗心付出了代价喵～󰀍", "小可怜虫, {PLAYER}"}
            },
            
            ITEM = {"{PLAYER}, 不要动, 这个 {ITEM_NAME} 给你喵～󰀍",
                    "不要动, {PLAYER}, 我给你带了一个 {ITEM_NAME}喵～󰀍",
                    "{PLAYER}, 这个 {ITEM_NAME}  是给你的喵～󰀍", "等等, {PLAYER}, 拿着这个 {ITEM_NAME}喵～󰀍"},
            
            ITEMS = {"{PLAYER}, 不要动, 我拿了 {COUNT} 个{ITEM_NAME}要给你喵～󰀍",
                     "不要动, {PLAYER}, 我给你带了 {COUNT} 个 {ITEM_NAME}喵～󰀍",
                     "{PLAYER}, 给你{ITEM_NAME},  这 {COUNT} 个都是给你的喵～󰀍",
                     "等等, {PLAYER}, 拿着这 {COUNT} 个 {ITEM_NAME}喵～󰀍"}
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
            AVATAR = "{PLAYER}{ADJ}『{ITEM_NAME}』喵～󰀍"
        },
        
        SKIN = "人家拥有 {RECIPE_NAME} 的『{SKIN}』皮肤喵～󰀍",
        
        RECIPE = {
            BUFFERED = "人家做好了一个 {RECIPE_NAME} 准备放置喵～󰀍", 
            PROTO = "有人可以帮人家做 {RECIPE_NAME} 吗，人家需要 {PROTOTYPER} 才能制造它喵～󰀍", 
            HAVE = "人家可以制作一个 {RECIPE_NAME}喵～󰀍", 
            NEED = "人家需要制作一个 {RECIPE_NAME}喵～󰀍" 
        },
        
        BUILD = {
            ONE = "{ACT}{CONTAINER_NAME}还差 1 个{ITEM_NAME}喵～󰀍",
            MANY = "{ACT}{CONTAINER_NAME}需要 {COUNT} 个{ITEM_NAME}, 现在还差 {NEED} 个喵～󰀍",
            OK = "{ACT}{CONTAINER_NAME}需要的 {COUNT} 个{ITEM_NAME}都准备好了喵～󰀍"
        },
        
        ITEM = {
            PAPER = {
                BLUEPRINT = "蓝图",
                SKETCH = "草图",
                TACKLESKETCH = "广告",
                ANNOUNCE = "人家有 {COUNT} 个 {PAPER_NAME}, 其中这个是 {ITEM_NAME}喵～󰀍"
            },
            RECHARGE = {
                OVER = "人家的 {ITEM_NAME} 已就绪喵～󰀍",
                SOON = "人家的 {ITEM_NAME} 快冷却好了喵～󰀍",
                LEFT = "人家的{ITEM_NAME}将在 {TIME} 后冷却完毕喵～󰀍"
            },
            I = {
                ONE = {
                    PERFECT = "人家有一个 {ITEM_NAME}喵～󰀍",
                    PERCENT = {
                        FRESH = "人家有一个 {ITEM_NAME}, 它有 {PERCENT} 的新鲜度喵～󰀍",
                        DURABILITY = "人家有一个 {ITEM_NAME}, 它还有 {PERCENT} 的耐久喵～󰀍"
                    },
                    BUNDLE = "人家有一个打包了『{BUNDLE}』的 {ITEM_NAME}"
                },
                MANY = {
                    PERFECT = "人家有 {COUNT} 个 {ITEM_NAME}喵～󰀍",
                    PERCENT = {
                        FRESH = "人家有 {COUNT} 个 {ITEM_NAME}, 这个有 {PERCENT} 的新鲜度喵～󰀍",
                        DURABILITY = "人家有 {COUNT} 个 {ITEM_NAME}, 这个还有 {PERCENT} 的耐久喵～󰀍"
                    },
                    BUNDLE = "人家有 {COUNT} 个 {ITEM_NAME}, 其中这个打包了『{BUNDLE}』喵～󰀍"
                }
            },
            WE = {
                ONE = {
                    PERFECT = "主人有一个 {ITEM_NAME} 在这个{CONTAINER_NAME}里喵～󰀍",
                    PERCENT = {
                        FRESH = "主人有一个 {PERCENT} 新鲜度的 {ITEM_NAME} 在这个{CONTAINER_NAME}里喵～󰀍",
                        DURABILITY = "主人有一个 {ITEM_NAME}放在这个{CONTAINER_NAME}里, 它还有 {PERCENT} 的耐久喵～󰀍"
                    },
                    BUNDLE = "主人有一个打包了『{BUNDLE}』的{ITEM_NAME}在这个{CONTAINER_NAME}里喵～󰀍"
                },
                MANY = {
                    PERFECT = "主人有 {COUNT} 个 {ITEM_NAME} 在这个{CONTAINER_NAME}里喵～󰀍",
                    PERCENT = {
                        FRESH = "主人有 {COUNT} 个 {ITEM_NAME} 在这个{CONTAINER_NAME}里, 其中这个有 {PERCENT} 的新鲜度喵～󰀍",
                        DURABILITY = "主人有 {COUNT} 个 {ITEM_NAME} 在这个{CONTAINER_NAME}里, 其中这个还有 {PERCENT} 的耐久喵～󰀍"
                    },
                    BUNDLE = "主人有 {COUNT} 个 {ITEM_NAME} 在这个{CONTAINER_NAME}里, 其中这个打包了『{BUNDLE}』喵～󰀍"
                }
            }
        },
        
        SPACE = {
            PLAYER = "人家的物品栏还有 {COUNT} 格空间喵～󰀍",
            INV = "人家的 {CONTAINER_NAME} 还有 {COUNT} 格空间喵～󰀍",
            CONTAINER = "这个 {CONTAINER_NAME} 还空余 {COUNT} 格空间喵～󰀍"
        },
        
        INGREDIENTS = {
            ONE = "{COUNT}个{ING_NAME}", 
            HAVE = { 
                MANY = { 
                    PROTO = "人家有足够的 {ING_NAME} 来制造 {COUNT} 个{RECIPE_NAME}, 但还需要{PROTOTYPER}喵～󰀍", 
                    KNOWN = {"人家有足够的 {ING_NAME} 来制造 {COUNT} 个{RECIPE_NAME}喵～󰀍",
                             "人家能用 {ING_NAME} 制作出 {COUNT} 个{RECIPE_NAME}喵～󰀍"} 
                },
                ZERO = {
                    PROTO = "人家有足够的 {ING_NAME} 来制造 {RECIPE_NAME}, 但还需要{PROTOTYPER}喵～󰀍",
                    KNOWN = {"人家有足够的 {ING_NAME} 来制造 {RECIPE_NAME}喵～󰀍",
                             "人家能用 {ING_NAME} 制作出 {RECIPE_NAME}喵～󰀍"}
                }
            },
            NEED = { 
                MANY = { 
                    PROTO = "人家需要{PROTOTYPER}以及 {COUNT}个{ING_NAME} 来制造 {RECIPE_NAME}喵～󰀍", 
                    KNOWN = "人家需要 {COUNT}个{ING_NAME} 来制造 {RECIPE_NAME}喵～󰀍" 
                },
                ZERO = {
                    PROTO = "人家需要{PROTOTYPER}以及 {ING_NAME} 来制造 {RECIPE_NAME}喵～󰀍",
                    KNOWN = "人家需要 {ING_NAME} 来制造 {RECIPE_NAME}喵～󰀍"
                },
                MORE = { 
                    PROTO = "人家需要{PROTOTYPER}以及 {INGS_NAME} 来制造 {RECIPE_NAME}喵～󰀍",
                    KNOWN = "人家需要 {INGS_NAME} 来制造 {RECIPE_NAME}喵～󰀍" 
                }
            }
        },
        
        GIFT = {
            CAN_OPEN = "许愿！许愿！许愿！！！",
            CANT_OPEN = "人家要开红喵！"
        },
        
        PIN_OPEN = "需要人家做什么吗？",
        
        DATE = "今天是 %Y年%m月%d日, 当前时间 %H:%M:%S 喵！",
        
        SECOND = {
            ONLY = "今天还有 {TIME_TODAY} 秒就结束了喵～󰀍",
            TOTAL = "{PHASE_NAME}还剩 {TIME_PHASE} 秒，今天还剩 {TIME_TODAY} 秒喵～󰀍"
        },
        
        FPS = "人家的分辨率：{WIDTH}x{HEIGHT} 帧率：{FPS} 喵～󰀍",
        
        POS = "人家的坐标: ({X} , {Z})",
        
        WORLD_DAY = "世界运行了 {DAY1} 天，人家玩了 {DAY2} 天！",
        
        PING = {
            BEST = "网络好好喵！",
            GOOD = "(低延迟:{PING}ms) 尾巴顺滑喵！",
            NORMAL = "(普通延迟:{PING}ms) 人家准备着喵～󰀍",
            BAD = "(高延迟:{PING}ms) 高Ping战士, 请求摸鱼喵~",
            WORST = "(超高延迟:{PING}ms) 人家延迟好高, 喵的反是都字打"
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
            
            FIRST_NEW = "月黑风高夜, 记得做火把喵󰀍~",
            FIRST_FULL = {"今晚月圆，记得拿格罗姆喵󰀍~"},
            
            ALTER_STRING = {"今夜是启迪之夜！", "玉盘玉盘，你为何悬于大海上？",
                            "玉盘玉盘，你为何白白送银光？",
                            "玉盘玉盘, 你为何如此招摇如此胖？"},
            NEW_STRING = {}, 
            FULL_STRING = {}, 
            
            MOON_STRING_DAYS = "今晚{PHASE1}，和主人在一起的下个 {PHASE2} 还有 {DAYS_LEFT} 天喵～󰀍",
            MOON_STRING_DAY = "今晚是{PHASE1}最后一天, 明天就是 {PHASE2} 了喵～󰀍"
        },
        
        SEASON = {"{SEASON}季还有 {DAYS_LEFT} 天就结束了喵～󰀍",
                  "这个{SEASON}季会在 {DAYS_LEFT} 天后结束喵～󰀍"},
        
        TEMPERATURE = {
            BURNING = "热 好热  人家要融化了",
            HOT = "好热 呜喵~ 好热",
            WARM = "我有点热喵～󰀍",
            GOOD = "好舒服好舒服喵～󰀍",
            COOL = "人家稍微有点冷，要养养毛了喵～󰀍",
            COLD ="呜呜~ 好冷~ 冷喵",
            FREEZING = "好冷好冷 呜呜 好冷好冷",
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
            FULL = "高于75%..人家完全饱了喵～󰀍！", 
            HIGH = "55%..人家可以吃一点喵～󰀍！！", 
            MID = "35%..人家肚子饿瘪了喵～󰀍！！！", 
            LOW = "15%..人家非常饿喵～󰀍！！！！", 
            EMPTY = "低于15%..人家马上要饿扑街了喵～󰀍！！！！！" 
        },
        SANITY = {
            FULL = "高于75%..人家的大脑在巅峰状态！", 
            HIGH = "55%..人家感觉还不错喵～󰀍！！", 
            MID = "35%..人家有点焦虑！！！", 
            LOW = "15%..人家感觉，这里有点疯狂！！！！", 
            EMPTY = "低于15%..啊哒，好疼！黑色恶魔在追人家！！！！" 
        },
        HEALTH = {
            FULL = "100%..血槽满了喵！",
            HIGH = "75%..人家受伤了！！",
            MID = "50%..人家流了好多血！！！",
            LOW = "25%..血肉模糊，人家已写好遗书！！！！",
            EMPTY = "低于25%..看管好人家的财产！！！！！"
        },
        WETNESS = {
            FULL = "高于75%..毛皮湿透了！！！！！", 
            HIGH = "55%..人家湿透了，哇！背包好隔水人家能进去么？", 
            MID = "35%..人家很湿！背包也湿了！！", 
            LOW = "15%..人家只湿了一小块，还不足为惧！", 
            EMPTY = "人家有一点点潮湿..." 
        },
        BOAT = {
            FULL = "这艘船状况良好！", 
            HIGH = "这艘船仍然适航喵～󰀍", 
            MID = "这艘船有点破喵～󰀍", 
            LOW = "这艘船急需修理喵󰀍！", 
            EMPTY = "这艘船正在沉没喵！" 
        },
        WERENESS = {
            FULL = "人家很强大喵！", 
            HIGH = "人家能坚持很久喵～󰀍", 
            MID = "人家有些虚弱喵～󰀍", 
            LOW = "人家的毛皮已经褪色喵～󰀍", 
            EMPTY = "人家快要被打回原形了喵～󰀍" 
        },
        
        NAUGHTY = {
            FULL = "淘气鬼快来了喵！",
            HIGH = "坏家伙们蠢蠢欲动喵～󰀍",
            MID = "远处传来了奇怪的响声喵～󰀍",
            LOW = "和平与安宁喵～󰀍"
        },
        
        THIRST = {
            FULL = "喝饱了喵～󰀍", 
            HIGH = "唇齿生津喵～󰀍", 
            MID = "人家需要补充水分喵～󰀍", 
            LOW = "唇干舌燥···喵····", 
            EMPTY = "不是饥荒, 是水荒喵～󰀍" 
        }
    },
    WILSON = { 
        HUNGER = {
            FULL = "我填满了肚子！",
            HIGH = "我还不缺乏吃的喵～󰀍",
            MID = "我可以去吃一点儿喵～󰀍",
            LOW = "我真的饿了！",
            EMPTY = "我喵～󰀍喵～󰀍喵～󰀍 需要喵～󰀍喵～󰀍喵～󰀍 食物喵～󰀍喵～󰀍喵～󰀍"
        },
        SANITY = {
            FULL = "视理智为还可以喵～󰀍",
            HIGH = "我会好起来的喵～󰀍",
            MID = "人家的头很痛喵～󰀍喵～󰀍喵～󰀍",
            LOW = "Wha——那些行走的是什么！？",
            EMPTY = "需要帮助! 这些东西将要吃掉我！！"
        },
        HEALTH = {
            FULL = "健康的如一把小提琴！",
            HIGH = "我受伤了，但我可以继续行动喵～󰀍",
            MID = "我喵～󰀍喵～󰀍喵～󰀍 我想人家需要注意治疗喵～󰀍",
            LOW = "我失去了很多血喵～󰀍喵～󰀍喵～󰀍",
            EMPTY = "我喵～󰀍喵～󰀍喵～󰀍 我将不能走完路程喵～󰀍喵～󰀍喵～󰀍"
        },
        WETNESS = {
            FULL = "我已经达到了饱和点！",
            HIGH = "水快滚出去！",
            MID = "人家的衣服几乎渗透喵～󰀍",
            LOW = "Oh， H2O喵～󰀍",
            EMPTY = "我比较干燥喵～󰀍"
        }
    },
    WILLOW = { 
        HUNGER = {
            FULL = "如果我不停止吃会发胖的喵～󰀍",
            HIGH = "愉快又饱满的喵～󰀍",
            MID = "人家的生命之火需要一点燃料喵～󰀍",
            LOW = "Ugh，我要饿死在这里了！",
            EMPTY = "我现在已经饿的几乎皮包骨！"
        },
        SANITY = {
            FULL = "我认为我现在有充足的精神烧火喵～󰀍",
            HIGH = "我刚才看到伯尼在行走了么？……没有，不用介意喵～󰀍",
            MID = "我感觉寒冷无比，我很可能……",
            LOW = "伯尼，为什么我觉得如此寒冷！？",
            EMPTY = "伯尼，保护我不受那些可怕的事物咬伤！"
        },
        HEALTH = {
            FULL = "完美的我就应该没有一块伤痕！",
            HIGH = "我有一两处擦伤喵～󰀍我或许应该点燃它们喵～󰀍",
            MID = "这些裂口使我不再燃烧，人家需要个医生喵～󰀍喵～󰀍喵～󰀍",
            LOW = "我觉得虚弱……我可能会……熄灭喵～󰀍",
            EMPTY = "人家的生命之火几乎要熄灭喵～󰀍喵～󰀍喵～󰀍"
        },
        WETNESS = {
            FULL = "Ugh，这雨是最——坏——的！",
            HIGH = "我讨厌这一切水！",
            MID = "这场雨太多了喵～󰀍",
            LOW = "Uh oh，如果这场雨持续上升……",
            EMPTY = "没有足够的雨水能灭了火喵～󰀍"
        }
    },
    WOLFGANG = { 
        HUNGER = {
            FULL = "沃尔夫冈是充实而强大的！",
            HIGH = "沃尔夫冈必须吃饱，才能变得更加强大！！",
            MID = "沃尔夫冈需要吃很多喵～󰀍",
            LOW = "沃尔夫冈的肚子饿的开洞了喵～󰀍",
            EMPTY = "沃尔夫冈现在急需要食物！！！"
        },
        SANITY = {
            FULL = "沃尔夫冈的头感觉良好！",
            HIGH = "沃尔夫冈的头感觉很有趣喵～󰀍",
            MID = "沃尔夫冈的头很疼喵～󰀍",
            LOW = "沃尔夫冈看到可怕的怪物喵……",
            EMPTY = "到处都是可怕的怪物喵！！"
        },
        HEALTH = {
            FULL = "沃尔夫冈现在不需要修理！",
            HIGH = "沃尔夫冈需要点小修理",
            MID = "沃尔夫冈受伤了喵～󰀍",
            LOW = "沃尔夫冈需要很多的绷带来治疗伤口喵～󰀍",
            EMPTY = "沃尔夫冈或许要死了……"
        },
        WETNESS = {
            FULL = "沃尔夫冈现在可能是水做的！",
            HIGH = "这就像坐在池塘里……",
            MID = "沃尔夫冈不喜欢洗澡喵～󰀍",
            LOW = "雨水时代喵～󰀍",
            EMPTY = "沃尔夫冈是干燥的喵～󰀍"
        },
        FLEX = {
            FULL = "人家小拳拳锤你喵",
            HIGH = "来两个深蹲喵～󰀍",
            MID = "请问要办健身卡吗？",
            LOW = "人家马上就要脂肪肝了喵～󰀍",
            EMPTY = "躺平了喵～󰀍"
        }
    },
    WX78 = { 
        HUNGER = {
            FULL = "  燃料 状态：最大容量",
            HIGH = "  燃料 状态：高的 ",
            MID = "  燃料 状态：中等水平 ",
            LOW = "  燃料 状态：低水平，请补充燃料 ",
            EMPTY = "  燃料 状态：已耗尽！即将停机 "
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
            FULL = "我应该从事研究工作，而不是填充自己喵～󰀍",
            HIGH = "充斥的，但不是臃肿的喵～󰀍",
            MID = "我感觉到有一点饥饿喵～󰀍",
            LOW = "这个图书管理员需要食物，我是担心害怕的！",
            EMPTY = "如果我不马上进食，就将会饿死！"
        },
        SANITY = {
            FULL = "在这里没有什么行为是非理智的喵～󰀍",
            HIGH = "我相信我有一点令人头痛之事喵～󰀍",
            MID = "这些偏头痛是难以忍受的喵～󰀍",
            LOW = "我不确定哪些事物虚构的, 再也不！",
            EMPTY = "帮帮我！这些深不可测又令人可憎的敌人！"
        },
        HEALTH = {
            FULL = "人家的健康可以预计人家的年龄!",
            HIGH = "受一些擦伤，但是无关紧要喵～󰀍",
            MID = "人家的医疗需要装配喵～󰀍",
            LOW = "如果不治疗，这将是人家的结局喵～󰀍",
            EMPTY = "人家需要立刻马上就医！"
        },
        WETNESS = {
            FULL = "完全绝对浸湿！",
            HIGH = "我是湿的，湿的，湿的！",
            MID = "我想知道人家的最高承受力是 喵～󰀍喵～󰀍喵～󰀍",
            LOW = "水膜开始形成了 喵～󰀍",
            EMPTY = "人家的水分是足够缺乏的喵～󰀍"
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
            FULL = "我已经吃了完美的盛宴喵～󰀍",
            HIGH = "我很满足，但是不要过量喵～󰀍",
            MID = "吃个快餐可能很合适喵～󰀍",
            LOW = "人家的内心已经空了喵～󰀍",
            EMPTY = "不！我没有挣到我得到自由将在饿死在这里！"
        },
        SANITY = {
            FULL = "衣冠楚楚的可以喵～󰀍",
            HIGH = "我通常坚定的智慧似乎是……摇摆不定喵～󰀍",
            MID = "啊，我头好痛喵～󰀍",
            LOW = "人家需要明确人家的头脑，我开始看到……它们喵～󰀍",
            EMPTY = "救命！这些阴影是真正的野兽，你要知道！"
        },
        HEALTH = {
            FULL = "我完全安然无恙喵～󰀍",
            HIGH = "它只是一个擦伤喵～󰀍",
            MID = "我可能需要给自己打个补丁喵～󰀍",
            LOW = "这不是人家的天鹅之歌，但是我已经接近喵～󰀍",
            EMPTY = "不！我没有逃避而死在这里！"
        },
        WETNESS = {
            FULL = "湿润的好比水本身喵～󰀍",
            HIGH = "我不认为我会再次干燥喵～󰀍",
            MID = "这水会毁了人家的西装喵～󰀍",
            LOW = "潮湿使我变得不整洁喵～󰀍",
            EMPTY = "干燥而整洁的喵～󰀍"
        }
    },
    WEBBER = { 
        HUNGER = {
            FULL = "我们两者的胃部都爆满了喵～󰀍", 
            HIGH = "我们可以再多啃一点喵～󰀍", 
            MID = "我们认为是时候吃午饭了！", 
            LOW = "我们此时会吃妈妈的剩菜……", 
            EMPTY = "我们的胃是空的！" 
        },
        SANITY = {
            FULL = "我们感觉健康又精力充沛喵～󰀍", 
            HIGH = "小睡一会可以回复一下喵～󰀍", 
            MID = "我们的头好痛...", 
            LOW = "我们上一次有午睡吗？！", 
            EMPTY = "我们不害怕你，可怕的东西！" 
        },
        HEALTH = {
            FULL = "我们甚至没有划痕一丝！", 
            HIGH = "我们需要一个创可贴喵～󰀍", 
            MID = "我们需要再贴一个创可贴...", 
            LOW = "我们的身体剧痛...", 
            EMPTY = "我们还不想死..." 
        },
        WETNESS = {
            FULL = "哇哈，我们湿透了！", 
            HIGH = "我们的毛皮被浸泡了！", 
            MID = "我们很湿！", 
            LOW = "我们湿润地不讨人喜欢喵～󰀍", 
            EMPTY = "我们喜欢在坑里玩耍喵～󰀍" 
        }
    },

    WINONA = { 
        HUNGER = {
            FULL = "今天的大餐丰盛无比，我很满足！",
            HIGH = "我觉得我还可以吃更多！",
            MID = "是时候吃个饭休息一下了吧？",
            LOW = "老板，要饿扁了，什么时候开饭？",
            EMPTY = "再不给我点吃的你们将失去一个优秀的员工！"
        },
        SANITY = {
            FULL = "睿智如我，引擎运行状态很完美！",
            HIGH = "引擎的驱动下中枢系统一切如常！",
            MID = "我想我弄丢了几个关键的螺丝钉...",
            LOW = "中枢系统错乱, 我必须去修理好它喵～󰀍",
            EMPTY = "啊！系统崩溃，这真是一个噩梦！说真的！"
        },
        HEALTH = {
            FULL = "强壮如马上的骑兵，冲杀四方！",
            HIGH = "这点小伤就休假，不！我更愿意工作！",
            MID = "我还不能放弃喵～󰀍",
            LOW = "我能退休领养老金安度晚年了吗?",
            EMPTY = "我觉得人家的人生该画上完美的句号了..."
        },
        WETNESS = {
            FULL = "潮湿无比，我无法在这样的环境下工作!",
            HIGH = "人家的工作服就要湿透了！",
            MID = "这里应该放上“地板湿滑，小心摔倒”的标志牌！",
            LOW = "工作中适度“饮水”有利身心健康喵～󰀍",
            EMPTY = "干燥清爽，不错的工作环境！"
        }
    },
    WARLY = { 
        HUNGER = {
            FULL = "人家的烹饪将会是人家的死亡！", 
            HIGH = "我想现在我已经受够了喵～󰀍", 
            MID = "是时候在沙漠里吃晚餐了喵～󰀍", 
            LOW = "我错过了晚饭时间！", 
            EMPTY = "饥饿……是最难受的死亡方式！" 
        },
        SANITY = {
            FULL = "人家的菜肴散发出的美妙香气让我保持清醒喵～󰀍", 
            HIGH = "我觉得有点头晕喵～󰀍", 
            MID = "人家的脑筋不能转弯了喵～󰀍", 
            LOW = "窃窃私语……救命啊！", 
            EMPTY = "我再也受不了这种精神错乱了！" 
        },
        HEALTH = {
            FULL = "我非常健康喵～󰀍", 
            HIGH = "我切洋葱的时候更糟喵～󰀍", 
            MID = "我流血了……", 
            LOW = "我可以使用一些帮助！", 
            EMPTY = "我猜这就是人家的结局了，挚友们……" 
        },
        WETNESS = {
            FULL = "我能感觉到鱼在人家的衬衫里游泳喵～󰀍", 
            HIGH = "水会毁了我完美烹制的菜肴！", 
            MID = "在我感冒之前，我应该把衣服烘干喵～󰀍", 
            LOW = "这不是洗澡的时间或地点喵～󰀍", 
            EMPTY = "只有几滴在我身上，没有坏处喵～󰀍" 
        }
    },
    WALANI = {
        HUNGER = {
            FULL = "嗯，那是在天堂做的一顿饭喵～󰀍", 
            HIGH = "我还可以去吃点小吃喵～󰀍", 
            MID = "食物，食物，食物！", 
            LOW = "人家的肚子会爆炸！", 
            EMPTY = "请……我什么都可以吃！" 
        },
        SANITY = {
            FULL = "没有什么比冲浪更能让我保持清醒喵～󰀍", 
            HIGH = "海浪在呼唤我喵～󰀍", 
            MID = "人家的头越来越晕了喵～󰀍", 
            LOW = "啊~ 人家需要人家的冲浪板！", 
            EMPTY = "那些是什么……东西！？" 
        },
        HEALTH = {
            FULL = "从未有如此美好的感觉！", 
            HIGH = "只有几处划痕，不必大惊小怪的喵～󰀍", 
            MID = "我可以用一些治疗药膏！", 
            LOW = "感觉就像人家的内心刚刚放弃了我喵～󰀍", 
            EMPTY = "我身上的每一根骨头都断了！" 
        },
        WETNESS = {
            FULL = "我彻底湿透了！", 
            HIGH = "人家的衣服似乎很湿喵～󰀍", 
            MID = "我可能很快就会需要一条毛巾喵～󰀍", 
            LOW = "一点点水永远不会使任何人受伤喵～󰀍", 
            EMPTY = "我看到风暴即将来临！" 
        }
    },
    WOODLEGS = {
        HUNGER = {
            FULL = "哎呀，那真是一顿美餐，女士！", 
            HIGH = "人家的肚子很饱喵～󰀍", 
            MID = "这是我每天吃饭的时间喵～󰀍", 
            LOW = "是的！ 你们这群蠢货，我哪里来的食物！？", 
            EMPTY = "我快饿死了！" 
        },
        SANITY = {
            FULL = "是的，大海，她是个美女！", 
            HIGH = "是时候出海了！", 
            MID = "想念人家的海...", 
            LOW = "不记得我上次去航海是什么时候了喵～󰀍", 
            EMPTY = "我是一个挥舞着弯刀的海盗船长，而不是一个陆上的笨蛋！" 
        },
        HEALTH = {
            FULL = "哎呀，我是个难对付的疯子！", 
            HIGH = "这就是你们得到的全部吗？", 
            MID = "我还没有放弃！", 
            LOW = "伍德莱格不是懦夫！", 
            EMPTY = "是！ 你赢了，混蛋！" 
        },
        WETNESS = {
            FULL = "人家的骨头都湿透了！", 
            HIGH = "我喜欢人家的水留在人家的船里喵～󰀍", 
            MID = "人家的海盗衬衫被水打了喵～󰀍", 
            LOW = "人家的裤子都湿透了！", 
            EMPTY = "哎呀！一场风暴正在酝酿之中喵～󰀍" 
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
            FULL = "养料充足, 茁壮生长！",
            HIGH = "树木丛生，百草丰茂喵～󰀍",
            MID = "努力吸收养分喵～󰀍",
            LOW = "阳光, 雨露, 浇水, 施肥喵～󰀍",
            EMPTY = "株枯木朽, 根叶萧疏！"
        },
        SANITY = {
            FULL = "碧玉妆成一树高，万条垂下绿丝绦喵～󰀍",
            HIGH = "庭中有奇树，绿叶发华滋喵～󰀍",
            MID = "桑之未落，其叶沃若喵～󰀍",
            LOW = "惟草木之零落兮，恐韶华之迟暮喵～󰀍",
            EMPTY = "落木萧萧！草木尽凋！"
        },
        HEALTH = {
            FULL = "枝繁叶茂！",
            HIGH = "嫩绿的叶片显得光亮！",
            MID = "城上草, 根不高, 风霜早喵～󰀍",
            LOW = "草木皆兵！",
            EMPTY = "木已成舟..."
        },
        WETNESS = {
            FULL = "真的真的湿了！",
            HIGH = "真的湿了！",
            MID = "夜来风雨声喵～󰀍",
            LOW = "下雨了！哦吼！",
            EMPTY = "小露珠！"
        }
    },
    WURT = { 
        HUNGER = {
            FULL = "Glurgh，我不要了喵～󰀍",
            HIGH = "我不饿, florpt喵～󰀍",
            MID = "我还能吃得下一些喵～󰀍",
            LOW = "我很需要食物！",
            EMPTY = "我真的很饿很饿！"
        },
        SANITY = {
            FULL = "好开心！",
            HIGH = "精神很好, flort喵～󰀍",
            MID = "Glurgh, 人家的头部受伤了喵～󰀍",
            LOW = "可怕的黑影要过来了！",
            EMPTY = "Glargh, 可怕的噩梦怪物！！"
        },
        HEALTH = {
            FULL = "我很健康, florpt!",
            HIGH = "我感觉很好!",
            MID = "人家需要帮助，人家的鳞片掉了一些...",
            LOW = "呜咽，疼得厉害...",
            EMPTY = "救...命...啊！！！"
        },
        WETNESS = {
            FULL = "啊哈哈，水花溅呀溅！！",
            HIGH = "人家的鳞片很舒服！",
            MID = "Mermfolk 喜欢水, florp!",
            LOW = "Ahh... 有点水更好, florp!",
            EMPTY = "太干燥了, glorp."
        }
    },
    WORTOX = { 
        HUNGER = {
            FULL = "就不应该吃这么饱，肚子撑的要命！",
            HIGH = "“魂”足饭饱，去恶作剧吧！Hyuyu!",
            MID = "需要少量的灵... 如此致命喵～󰀍",
            LOW = "我想要一个美味的灵魂！恶作剧暂且延后！",
            EMPTY = "我对灵魂的渴望越来越贪婪！"
        },
        SANITY = {
            FULL = "头脑清醒...欢乐时光即将到来！Hyuyu!",
            HIGH = "我能吸点灵魂来保持我头脑清醒吗?",
            MID = "害！刚太跳了，现在有点头痛...",
            LOW = "我好羡慕这些影子的戏法! Hyuyu!",
            EMPTY = "人家的思想处于一个纯粹疯狂的新境界!"
        },
        HEALTH = {
            FULL = "我现在状态绝佳，可以尽情捣蛋！",
            HIGH = "只是擦伤，一个灵魂就可以把它修复！",
            MID = "人家需要一些灵魂来抚平这些伤口... Hyuyu!",
            LOW = "我自己的灵魂开始变得脆弱...",
            EMPTY = "人家的灵魂将不再属于我! Hyuyu..."
        },
        WETNESS = {
            FULL = "我完全湿透了!",
            HIGH = "我就是这条街最潮湿的恶魔!",
            MID = "不久的将来这会有一只湿漉漉的恶魔！",
            LOW = "世界正赐予我一场淋浴!",
            EMPTY = "如果我想保持干燥的话，我应该都留意一下天气！"
        }
    },
    WANDA = { 
        HUNGER = {
            FULL = "人家需要一段时间来消化这全部！", 
            HIGH = "我仍然从之前吃饱了喵～󰀍或之后喵～󰀍", 
            MID = "我有足够的时间吃点零食休息！", 
            LOW = "人家的胃是它自己流逝的时间！", 
            EMPTY = "如果我现在不吃东西，时间会很快赶上我！" 
        },
        SANITY = {
            FULL = "这个时间线的一切看起来都这么正常！", 
            HIGH = "感觉足够宏伟，可以实现一些量子飞跃！", 
            MID = "如果我不带着表，我就不知道现在是什么时间了！", 
            LOW = "现实正在分崩离析！", 
            EMPTY = "你永远也抓不到我！过去、现在或将来！" 
        },
        HEALTH = {
            FULL = "他们说你的20岁，毕竟是你最好的岁月！", 
            HIGH = "仍然年轻，充满活力！", 
            MID = "等待一声滴答！人家需要一点时间来恢复！", 
            LOW = "我只是需要更多的时间！", 
            EMPTY = "人家的沙漏的沙子快要用完了！" 
        },
        WETNESS = {
            FULL = "时间就像雨水，流逝不止！", 
            HIGH = "如果持续下去，人家的怀表就会生锈！", 
            MID = "我有多少年没这么湿了？", 
            LOW = "哦，打扰！人家需要从这场雨中找到一些掩护！", 
            EMPTY = "与旅行的时间复杂性相比，一点点雨算不了什么！" 
        }
    },
    WALTER = {
        HUNGER = {
            FULL = "松树先锋队员总是饱腹奔跑！", 
            HIGH = "我应该为我们的下一次徒步旅行准备一份零食喵～󰀍", 
            MID = "我希望我在沃比里打包了一些零食...", 
            LOW = "我希望我们能吃到更多！", 
            EMPTY = "别担心，沃比，我们很快就会找到一些肮脏的东西！" 
        },
        SANITY = {
            FULL = "人家的先锋意识比以往任何时候都要好！", 
            HIGH = "一个故事来缓解紧张气氛怎么样？", 
            MID = "你也听到了吗 沃比？", 
            LOW = "嘿，沃比，你看到了吗？！", 
            EMPTY = "人家的故事中的怪物是真实存在的！" 
        },
        HEALTH = {
            FULL = "这里没有瘀伤或蜜蜂叮蛰！", 
            HIGH = "没有松树先锋无法处理的事情！", 
            MID = "人家的急救培训即将派上用场！", 
            LOW = "沃比应该把我带到安全的地方！", 
            EMPTY = "这里危险！沃比..." 
        },
        WETNESS = {
            FULL = "现在我浑身都是褶皱！", 
            HIGH = "有没有人记得打包毛巾？", 
            MID = "我所有的徽章都湿透了！", 
            LOW = "只是一点水！", 
            EMPTY = "我经历过更糟糕的风暴！" 
        },
        WOBY = {
            FULL = "该出发了，伙伴！", 
            MID = "伙伴，要来些零食吗？", 
            LOW = "嘿，来这里，我们去找些吃的喵～󰀍" 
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
            FULL = "岂曰没饱，吃我一矛！",
            HIGH = "连呼吸都在渴望战斗喵～󰀍",
            MID = "猩红腐败的味道诱惑着我...",
            LOW = "我渴望一场盛宴！",
            EMPTY = "饿死也不吃素！"
        },
        SANITY = {
            FULL = "扫破天际，点落星辰！",
            HIGH = "世界都是人家的舞台喵～󰀍",
            MID = "此刻正是 审判之时喵～󰀍",
            LOW = "长矛失去了光泽，灵魂陷入腐败...",
            EMPTY = "诸神黄昏, 诸神黄昏！"
        },
        HEALTH = {
            FULL = "现在是女武神时间！",
            HIGH = "绝不退让！",
            MID = "再次拿起了武器，为了人家的伙伴喵～󰀍",
            LOW = "我可以被毁灭，但绝不会被打败！",
            EMPTY = "人家的人生演出迎来了小谢幕……"
        },
        WETNESS = {
            FULL = "我完全湿透了！",
            HIGH = "一个战士在这雨天无法战斗！",
            MID = "人家的护甲会生锈！",
            LOW = "让暴风雨来的更猛烈些吧喵～󰀍",
            EMPTY = "干澡够了继续战斗！"
        },
        INSPIRATION = {
            FULL = "我, WIGFRID，绝对的信仰!",
            HIGH = "愚蠢的对手！",
            MID = "众神指引着我，屈服吧!",
            LOW = "雅典娜为我祝福！",
            EMPTY = "让激战为我开嗓吧！"
        }
    },
    WENDY = {
        HUNGER = {
            FULL = "我和姐姐美玉无瑕喵～󰀍",
            HIGH = "姐姐，你要吃些零食吗？",
            MID = "这吃食儿是我一人的，还是别的姐姐都有？",
            LOW = "吃不饱饥荒风雨黄昏后，忘不了新愁与旧愁喵～󰀍",
            EMPTY = "姐姐，人家不能陪着你了！"
        },
        SANITY = {
            FULL = "气质美如兰，才华馥比仙喵～󰀍",
            HIGH = "温蒂如今也是冰雪聪明的喵～󰀍",
            MID = "心较比干多一窍，病如西子胜三分喵～󰀍",
            LOW = "姐姐，你看到它们了吗？快和我逃离这里！",
            EMPTY = "姐姐大人，对不起！"
        },
        HEALTH = {
            FULL = "天降大任托红颜，柔肩敢担，姐妹连环喵～󰀍",
            HIGH = "我是个多愁多病的身，姐姐是倾国倾城的貌喵～󰀍",
            MID = "态生两靥之愁，娇袭一身之病喵～󰀍",
            LOW = "花谢花飞飞满天，红消香断有谁怜？",
            EMPTY = "天尽头，何处有芳丘？"
        },
        WETNESS = {
            FULL = "想眼中有多少泪珠儿，怎经得秋流到冬尽，春流到夏！",
            HIGH = "这是雨水······还有人家的眼泪喵～󰀍",
            MID = "温蒂和姐姐都湿透了！",
            LOW = "水灵灵的温蒂喵～󰀍",
            EMPTY = "这是姐姐的眼泪吗？"
        },
        ABIGAIL = {
            FULL = "天降大任托红颜, 柔肩敢担, 姐妹连环喵～󰀍",
            HIGH = "人家多愁多病, 姐姐倾国倾城喵～󰀍",
            MID = "态生两靥之愁, 娇袭一身之病喵～󰀍",
            LOW = "花谢花飞飞满天, 红消香断有谁怜？",
            EMPTY = "天尽头, 何处有芳丘？"
        }
    },
    WOODIE = {
        HUNGER = {
            FULL = "全部都满了！",
            HIGH = "对于砍树仍然足够喵～󰀍",
            MID = "能力需要一个小吃！",
            LOW = "正餐铃响了！ ",
            EMPTY = "伍迪在挨饿！"
        },
        SANITY = {
            FULL = "伍迪可以演奏小提琴曲！",
            HIGH = "伍迪精力充足, 需要伍迪工作吗?",
            MID = "伍迪希望午睡后再工作喵～󰀍",
            LOW = "伍迪莫得精神, 伍迪无法工作",
            EMPTY = "所有恐惧都是真实的，还有伤害！"
        },
        HEALTH = {
            FULL = "啦啦啦, 我是砍树的小当家~",
            HIGH = "大难不死，必有后福喵～󰀍",
            MID = "可以和使用一些物品来变得健康",
            LOW = "这是痛苦真正的开始……",
            EMPTY = "真的.无法再..战斗了..."
        },
        WETNESS = {
            FULL = "这鬼天气导致我不能砍树喵～󰀍",
            HIGH = "因为这些雨水让格子花呢不再保暖喵～󰀍",
            MID = "我获得了相当的水分喵～󰀍",
            LOW = "格子花呢很温暖，也很潮湿喵～󰀍",
            EMPTY = "对我几乎不受影响喵～󰀍"
        }
    },
    
    ANIMAL = {
        
        HUNGER = {
            FULL = "野兽吃饱了！",
            HIGH = "野兽伺机而动喵～󰀍",
            MID = "野兽需要塞牙！",
            LOW = "野兽饿了！ ",
            EMPTY = "小动物在挨饿！"
        },
        SANITY = {
            FULL = "野兽精神充沛！",
            HIGH = "野兽精力充足",
            MID = "野兽希望能小憩",
            LOW = "野兽莫得精神, 野兽需要休息",
            EMPTY = "野兽需要冬眠..."
        },
        HEALTH = {
            FULL = "野兽非常健康喵～󰀍",
            HIGH = "野兽受到一些擦伤喵～󰀍",
            MID = "野兽在舔自己的伤口喵～󰀍",
            LOW = "野兽留了很多血喵～󰀍",
            EMPTY = "夹着尾巴逃跑了喵～󰀍"
        },
        WETNESS = {
            FULL = "野兽被淹没在水里喵～󰀍",
            HIGH = "野兽毛皮都湿了！",
            MID = "野兽讨厌水喵～󰀍",
            LOW = "野兽头上一点水滴喵～󰀍",
            EMPTY = "野兽不受影响喵～󰀍"
        }
    },

    
    
    MUSHA = {
        HUNGER = {
            FULL = "好饱呀~我真的一点都吃不下了",
            HIGH = "吃饱惹,我们去冒险吧！",
            MID = "小凤凰,你饿了吗我们去找吃的吧",
            LOW = "我真的好想吃美味的奶油苹果啊",
            EMPTY = "小凤凰看起来很好吃的样子，不行小凤凰是人家的好朋友"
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
            MID = "人家的笛子呢，音乐充满魔法可以治愈伤痕",
            LOW = "呜呜呜，好痛啊有人来帮帮我嘛",
            EMPTY = "快逃跑，躲起来！"
        },
        WETNESS = {
            FULL = "呜Musha湿透了，想要去换衣服", 
            HIGH = "全身湿哒哒的", 
            MID = "这好难弄干", 
            LOW = "我喜欢小凤凰在水里嘻嘻的样子", 
            EMPTY = "微风吹拂着细雨，夹杂着泥土的芬芳！" 
        },
        STAMINA = {
            FULL = "Musha有了力量就要干什么？教大家听话！", 
            HIGH = "我还不累我们继续冒险吧", 
            MID = "我有点累了，我想休息一下了", 
            LOW = "好困呀~感觉一闭眼就能睡着", 
            EMPTY = "我感觉意识都模糊了，我快要晕了" 
        },
        SPELLPOWER = {
            FULL = "风暴！火焰！大地！听从Musha的指挥！", 
            HIGH = "你惹错人惹！谁也别小看Musha", 
            MID = "人家的魔力不足了，我想休息一下了", 
            LOW = "呜~魔力快要枯竭了", 
            EMPTY = "人家的魔力护盾失效了，我真的一点魔力都没有了！" 
        }
    },
    
    
    ELAINA = {
        HUNGER = {
            FULL = "一切都准备好了，一起去旅行叭", 
            HIGH = "下午茶时间到", 
            MID = "有点饿了，沙耶酱快喂我吃牛角包", 
            LOW = "才不要吃蘑菇，我要吃烤欢猪！", 
            EMPTY = "好饿好饿，但是蘑菇不可以！" 
        },
        SANITY = {
            FULL = "聪明绝顶的美少女是谁？没错就是我", 
            HIGH = "头好痒啊，要长脑子了", 
            MID = "脑袋有点空空的，休息会吧", 
            LOW = "黑色恶魔，怎么还在虚张声势", 
            EMPTY = "来一场简单的试炼吧！" 
        },
        HEALTH = {
            FULL = "你竟敢弄伤我，我要让你好看", 
            HIGH = "你居然忍心看美少女流血，变态！", 
            MID = "该来个治愈魔法疗伤一下了呢", 
            LOW = "人家的旅途难道就要终止了吗", 
            EMPTY = "要被回旋镖榨干了" 
        },
        WETNESS = {
            FULL = "火焰啊，焚烧吧，驱散这无尽的雨", 
            HIGH = "喂，你是故意要看本美少女湿透的吗", 
            MID = "天青色等烟雨，而我在等你", 
            LOW = "雨越下越大，芙兰老师你还好吗", 
            EMPTY = "人家的魔女法袍呢" 
        },
        MAGIC = {
            FULL = "人家的魔法会把你们撕成碎片！", 
            HIGH = "勉强还可以给你来个粗糙强化，需要吗？需要吗？", 
            MID = "也许你需要我帮你读个月圆呢", 
            LOW = "小穹快把鸽子汤炫我嘴里", 
            EMPTY = "可以再吃一份鸽子汤吗" 
        }
    },
    
    SORA = {
        HUNGER = {
            FULL = "羊有跪乳之恩，鸦有反哺之义！", 
            HIGH = "蒸羊羔，蒸熊掌，蒸鹿尾儿，烧花鸭.....", 
            MID = "御厨 御厨  宫中可有吃食？", 
            LOW = "食不言  寝不语", 
            EMPTY = "来人 上菜  大肉丸吧 " 
        },
        SANITY = {
            FULL = "昼短苦夜长，何不秉烛夜游？", 
            HIGH = "我们终将失去年少的自己！", 
            MID = "君之喜怒哀乐即吾之春夏秋冬！", 
            LOW = " 三里清风三里路，步步清风再无你 ！", 
            EMPTY = "寡人倍感爱之所失" 
        },
        HEALTH = {
            FULL = "果果小队，正在待命", 
            HIGH = "勇往直前，果果万岁！", 
            MID = "刀下生，刀下死", 
            LOW = "是时候重拳出击了！", 
            EMPTY = "我命由我不由天！" 
        },
        WETNESS = {
            FULL = "温泉？泳池？夏威夷？", 
            HIGH = "人家的心好冷", 
            MID = "雨一直下，气氛不算融洽喵～󰀍喵～󰀍喵～󰀍", 
            LOW = "清泉幻化相思雨，惹得冰川泪几行！", 
            EMPTY = "雨静人心 静心听雨 夜雨养心" 
        }
    },

    
    XUANER = {
        HUNGER = {
            FULL = "璇儿吃的可饱了呢！", 
            HIGH = "师傅说，修行之人不可贪恋口舌之欲", 
            MID = "干饭人，干饭魂，璇儿要做人上人！干饭啦！", 
            LOW = "师傅不在，璇儿现在能吃下一整头牛", 
            EMPTY = "不给璇儿吃东西，璇儿就要饿死啦" 
        },
        SANITY = {
            FULL = "师傅说，修行之人切勿胡思乱想！", 
            HIGH = "遭了！璇儿要走火入魔啦！", 
            MID = "这是入魔的前兆吗？璇儿感觉不太好喵～󰀍", 
            LOW = "璇儿好像看见师傅了！", 
            EMPTY = "师傅，璇儿入魔了，快救救璇儿！" 
        },
        HEALTH = {
            FULL = "璇儿很健康也很强！", 
            HIGH = "一点小伤，不足畏惧！", 
            MID = "璇儿还能大战三百回合！", 
            LOW = "即使重伤，璇儿也绝不后退！", 
            EMPTY = "师傅，璇儿快不行了！" 
        },
        WETNESS = {
            FULL = "璇儿被淋成落汤鸡啦！", 
            HIGH = "璇儿湿透了，快找个地方避避雨吧", 
            MID = "可恶啊，这雨为何还不停！", 
            LOW = "待璇儿修行有成，区区小雨何足畏惧！", 
            EMPTY = "咦？似乎下雨了呢" 
        }
    },
    
    YANGJIAN = {
        HUNGER = {
            FULL = "辟谷之术，何需饮食喵～󰀍",
            HIGH = "我力诛八怪，各位想必听说过喵～󰀍",
            MID = "凡人食其物，仙人嗅其气喵～󰀍",
            LOW = "当返真君庙，受用香火喵～󰀍",
            EMPTY = "辟谷失术，不宜再战喵～󰀍"
        },
        SANITY = {
            FULL = "谦谦君子，温润如玉喵～󰀍",
            HIGH = "仪容清俊貌堂堂，两耳垂肩目有光喵～󰀍",
            MID = "似道非道，似俗非俗喵～󰀍",
            LOW = "母亲！舅舅竟这般无情喵～󰀍",
            EMPTY = "何方妖孽，乱吾心神！" 
        },
        HEALTH = {
            FULL = "修得八九玄中妙，任尔纵横在世间喵～󰀍",
            HIGH = "心高不认天家眷，性傲归神住灌江喵～󰀍",
            MID = "哮天犬，一起上吧！",
            LOW = "元神修在泥丸宫，肉身虽灭人不亡喵～󰀍",
            EMPTY = "梅山兄弟，速来助我！"
        },
        WETNESS = {
            FULL = "云清落雨，水澹生烟喵～󰀍", 
            HIGH = "昨夜观云不知意，今朝甘霖冷湿身！", 
            MID = "沾衣欲湿杏花雨喵～󰀍", 
            LOW = "何妨吟啸且徐行喵～󰀍", 
            EMPTY = "吹面不寒杨柳风喵～󰀍" 
        }
    },
    NEZA = {
        HUNGER = {
            FULL = "吃饱了，去东海耍耍？",
            HIGH = "我这力气不知拿不拿的动那金箍棒喵～󰀍",
            MID = "杀人不眨眼，吃人不放盐喵～󰀍",
            LOW = "吃点龙…猪肉吧！",
            EMPTY = "小爷我该回家吃饭了喵～󰀍"
        },
        SANITY = {
            FULL = "龙种自然非凡相，妙龄端不类凡尘喵～󰀍",
            HIGH = "天上麒麟子，烟霞彩凤仙喵～󰀍",
            MID = "神奇多敏悟，骨秀更清妍喵～󰀍",
            LOW = "李靖那厮，伤了我心喵～󰀍",
            EMPTY = "怎么，我三个头都疼了起来喵～󰀍"
        },
        HEALTH = {
            FULL = "身带六般神器械，飞腾变化广无边喵～󰀍",
            HIGH = "小妖怪们，我来找你们啦喵～󰀍",
            MID = "两眼是照妖镜，双腿是追风马喵～󰀍",
            LOW = "去他个鸟命！我命由我，不由天！",
            EMPTY = "若是有杨师兄相助就好了喵～󰀍"
        },
        WETNESS = {
            FULL = "梦回陈塘关喵～󰀍", 
            HIGH = "既是那老龙王能奈我何？", 
            MID = "带上混天绫去那河边痛快戏水去！", 
            LOW = "真是令人好兴致！", 
            EMPTY = "鱼戏莲叶东喵～󰀍" 
        }
    },
    MONKEY_KING = {
        HUNGER = {
            FULL = "俺可不像那呆子总想着吃喵～󰀍",
            HIGH = "可知俺的定海神针有多重喵～󰀍",
            MID = "蟠桃倒也中吃喵～󰀍",
            LOW = "孩儿们，为我备好宴席喵～󰀍",
            EMPTY = "师傅，我去化些斋饭喵～󰀍"
        },
        SANITY = {
            FULL = "身穿金甲亮堂堂，头戴金冠光映映喵～󰀍",
            HIGH = "叫俺美猴王！",
            MID = "一双怪眼似明星，两耳过肩查又硬喵～󰀍",
            LOW = "回想起困囚五行山喵～󰀍",
            EMPTY = "师傅莫要念那紧箍咒！"
        },
        HEALTH = {
            FULL = "你可知道你孙爷爷的手段喵～󰀍",
            HIGH = "上天入地,穿山过海,无所不至,无拘无束喵～󰀍",
            MID = "俺的金箍棒磕着就死，擦着就伤喵～󰀍",
            LOW = "人家的本领？嗯…都是无师自通的喵～󰀍",
            EMPTY = "好妖精，倒有些手段喵～󰀍"
        },
        WETNESS = {
            FULL = "风雨雷电，真是讨打喵～󰀍", 
            HIGH = "水滚出去!", 
            MID = "该死的湿漉漉！", 
            LOW = "人家的毛都湿了喵～󰀍", 
            EMPTY = "微风细雨，不知花果山变作怎样美景喵～󰀍" 
        }
    },
    MYTH_YUTU = {
        HUNGER = {
            FULL = "嫦娥姐姐，我吃饱了喵～󰀍",
            HIGH = "我有的是力气捣药喵～󰀍",
            MID = "吸残清露瑶天晓，捣药长生玉杵奇喵～󰀍",
            LOW = "我没想吃唐僧肉喵～󰀍",
            EMPTY = "我现在一口气能吃八百根大萝卜喵～󰀍"
        },
        SANITY = {
            FULL = "团身一块毛如玉，展足千山蹄若飞喵～󰀍",
            HIGH = "双睛红映，犹欺雪上点胭脂喵～󰀍",
            MID = "月有阴晴圆缺喵～󰀍",
            LOW = "月宫很美，也很孤寂喵～󰀍",
            EMPTY = "嫦娥姐姐，我好害怕！"
        },
        HEALTH = {
            FULL = "可以不用捣药了吗？玩去喽！",
            HIGH = "狡兔三窟，别想抓住我喵～󰀍",
            MID = "但愿人长久喵～󰀍",
            LOW = "打架别找我，去找那个金蟾喵～󰀍",
            EMPTY = "嘤, 我快要被打回原形了喵～󰀍"
        },
        WETNESS = {
            FULL = "这么湿滑，我还怎么蹦蹦跳跳喵～󰀍", 
            HIGH = "我现在是落汤兔，呜呜~", 
            MID = "兔子洞都快要被淹了喵～󰀍", 
            LOW = "人家的毛都被打湿了喵～󰀍", 
            EMPTY = "微风吹拂着细雨，夹杂着泥土的芬芳！" 
        }
    },
    WHITE_BONE = {
        HUNGER = {
            FULL = "怕什么，我现在不想吃你喵～󰀍",
            HIGH = "人心血肉，甚是美味喵～󰀍",
            MID = "不知那唐三藏何时路过此地喵～󰀍",
            LOW = "不知那唐三藏何时路过此地喵～󰀍",
            EMPTY = "没有肉吃我便要吃队友！"
        },
        SANITY = {
            FULL = "待吾略施小计，唐僧手到擒来",
            HIGH = "化作美人，冰肌藏玉骨，衫领露酥胸",
            MID = "我怎觉三魂不稳，七魄不定？",
            LOW = "我怎觉三魂不稳，七魄不定？",
            EMPTY = "附近仿佛有其它妖气喵～󰀍"
        },
        HEALTH = {
            FULL = "千年尸魔成精，阴风化雾藏形喵～󰀍",
            HIGH = "小的们留守洞中，我自有妙计喵～󰀍",
            MID = "我有“解尸法”，遇险好逃脱喵～󰀍",
            LOW = "我有“解尸法”，遇险好逃脱喵～󰀍",
            EMPTY = "风卷孤芳落，魂去尸骨无喵～󰀍"
        },
        WETNESS = {
            FULL = "高于75%…完全湿身！", 
            HIGH = "55%…我湿透了，哇！背包好隔水，把我装进去吧！", 
            MID = "35%…我很湿！我去，背包也湿了！", 
            LOW = "15%…我只湿了一小块，还不足为惧！", 
            EMPTY = "我有一点点潮湿……" 
        }
    },
    PIGSY = {
        HUNGER = {
            FULL = "别问俺有没有吃饱，好吃的都拿出来喵～󰀍",
            HIGH = "总是七分饱，都忘了吃饱是什么滋味喵～󰀍",
            MID = "俺老猪的肚子早就饿扁了喵～󰀍",
            LOW = "俺老猪的肚子早就饿扁了喵～󰀍",
            EMPTY = "走不动了，实在是走不动了喵～󰀍"
        },
        SANITY = {
            FULL = "粗柳簸箕细柳斗，世上谁嫌男人丑喵～󰀍",
            HIGH = "丈母娘！若是取经不成，俺还会回来的喵～󰀍",
            MID = "你回你的流沙河，我回人家的高老庄喵～󰀍",
            LOW = "你回你的流沙河，我回人家的高老庄喵～󰀍",
            EMPTY = "明明是位女菩萨，偏说她是妖精喵～󰀍"
        },
        HEALTH = {
            FULL = "俺老猪是上界的天蓬元帅下凡喵～󰀍",
            HIGH = "就是九天荡魔祖师来了我也不惧喵～󰀍",
            MID = "俺老猪皮糙肉厚的，不好吃喵～󰀍",
            LOW = "俺老猪皮糙肉厚的，不好吃喵～󰀍",
            EMPTY = "猴哥！快来救我！"
        },
        WETNESS = {
            FULL = "高于75%…完全湿身！", 
            HIGH = "55%…我湿透了，哇！背包好隔水，把我装进去吧！", 
            MID = "35%…我很湿！我去，背包也湿了！", 
            LOW = "15%…我只湿了一小块，还不足为惧！", 
            EMPTY = "我有一点点潮湿……" 
        }
    },
    MADAMEWEB = {
        HUNGER = {
            FULL = "飞鸟尽，蛛网藏喵～󰀍",
            HIGH = "人家才不想一天到晚趴在蛛网上喵～󰀍",
            MID = "蝴蝶松饼、盐焗蜗牛、炖兔子……",
            LOW = "是时候收网了喵～󰀍",
            EMPTY = "是时候收网了喵～󰀍"
        },
        HEALTH = {
            FULL = "千丝盖天罗，万缕铺地网喵～󰀍",
            HIGH = "求我网开一面？休想喵～󰀍",
            MID = "请师兄为我报仇雪恨喵～󰀍",
            LOW = "请师兄为我报仇雪恨喵～󰀍",
            EMPTY = "孩儿们，各自逃命去吧喵～󰀍"
        },
        SANITY = {
            FULL = "汗沾粉面花含露，尘染蛾眉柳带烟喵～󰀍",
            HIGH = "似嫦娥临下界，仙子落凡尘喵～󰀍",
            MID = "怎么不见我那六个姐妹喵～󰀍",
            LOW = "怎么不见我那六个姐妹喵～󰀍",
            EMPTY = "若是潜心修行，何至如此喵～󰀍"
        },
        WETNESS = {
            FULL = "高于75%…人家完全湿身了喵！", 
            HIGH = "55%…我湿透了，哇！背包好隔水，把我装进去吧！", 
            MID = "35%…我很湿！我去，背包也湿了！", 
            LOW = "15%…我只湿了一小块，还不足为惧！", 
            EMPTY = "我有一点点潮湿……" 
        }
    },
}
