// SPDX-License-Identifier: MIT. LMS player shortcut in the Sony home library grid.
import QtQuick 2.3
Rectangle {
 id: entry; objectName:"ZX300SonyLmsEntry"
 property var rootItem
 property var swipe
 property var nativeApp
 property var homeItem:null
 property var libraryPager:null
 property var scrollingPager:null
 property int librarySlot:-1
 property bool pageOpen:false
 property string key:""
 property int requestEpoch:0
 property string statusState:"waiting"
 property string statusDetail:""
 property string statusServer:""
 property string statusLabel:entry.statusState==="playing"?"正在播放":entry.statusState==="paused"?"已暂停":entry.statusState==="connected"?"LMS 已连接":entry.statusState==="stopped"?"已停止":"等待 LMS 连接"
 property string wifiText:""
 property var page:null
 property bool ztRunning:false
 property bool ztBusy:false
 property bool ztOnline:false
 property string ztNetStatus:""
 property string ztIp:""
 property string ztError:""
 property bool bandwidthPageOpen:false
 property int bandwidthRate:384000
 property bool bandwidthBusy:false
 property string bandwidthError:""
 property int bandwidthLast:192000

 property bool pendingPlayer:false
 property bool albumOpen:false
 property string albumId:""
 property string albumTitle:""
 property string albumArtist:""
 property string albumArtwork:""
 property var albumTracks:[]
 property bool albumLoading:false
 property string albumReturn:""
 property bool playerReturnArtist:false
 property int albumEpoch:0
 property int allPage:1
 property int allPageCount:1
 property int allTotal:0
 property int allBrowseEpoch:0
 property bool searchOpen:false
 property string searchQuery:""
 property string searchMode:"tracks"
 property var searchAlbums:[]
 property var searchArtists:[]
 property var searchTracks:[]
 property int searchTotal:0
 property int searchPage:1
 property int searchPageCount:1
 property bool pageJumpOpen:false
 property string pageJumpKind:"all"
 property string pageJumpValue:""
 property var pageJumpKeys:["1","2","3","4","5","6","7","8","9","清","0","退"]
 property bool searchLoading:false
 property int searchEpoch:0
 property bool searchInputOpen:false
 property string searchLang:"pinyin"
 property string searchPinyin:""
 property int searchLayout:0
 property bool searchCaps:false
 property var searchRows: entry.searchLayout===0?["qwertyuiop","asdfghjkl","zxcvbnm"]:entry.searchLayout===1?["1234567890","-/:;()$&@\"",".,?!'_"]:["#%*+<=>[]","{}|^~"+String.fromCharCode(92)+String.fromCharCode(96)]
 property var pinyinMap: ({"a":["阿","啊"],"ai":["愛","爱","乃","艾","哀","奇","埃","曖"],"an":["安","俺","岸","闇","广","暗","干","案","盒","陰","厂","谙"],"ang":["昂","仰"],"ao":["棍","奥","傲","嗷","熬"],"ba":["八","巴","把","伯","吧","拔","抜","芭","爸"],"bai":["白","百","派","柏","唄","佰","摆","伯","拜","拝","败","呗","啡","排","敗"],"ban":["版","坂","彬","伴","半","板","並","班","絆","办","斑","绊","般","阪"],"bang":["浜","邦","彭","並","旁","棒","帮","榜","膀"],"bao":["抱","保","爆","宝","薄","包","报","暴","堡","報","曝","砲","胞"],"bei":["波","北","唄","悲","背","杯","蓓","贝","拔","被","備","葡","呗","备"],"ben":["本","体","奔","笨"],"beng":["平","崩","旁","榜"],"bi":["波","彼","璧","秘","馥","閉","服","比","笔","筆","碧","被","必","避","拂","闭","佛","壁","毕","畢"],"bian":["変","变","辺","封","編","边","弁","便","编","變","蝙","遍","邉","邊"],"biao":["表","标","漂","標","彪"],"bie":["别","別","秘","拔"],"bin":["彬","浜","滨","斌","濱","份"],"bing":["平","并","並","兵","冰","炳","病","拼","氷","丙","柄"],"bo":["白","波","百","番","柏","跑","博","伯","爆","服","怕","玻","拔","潘","薄","暴","勃","拍","蒲","佛","募","泊","發","簸","膊","般"],"bu":["不","部","僕","歩","步","怖","布","薄","補","堡","捕","附"],"ca":["蔡"],"cai":["菜","彩","蔡","財","才","采","偲","採","裁","踩"],"can":["残","餐","燦","參","参","淺","灿"],"cang":["倉","藏","蒼","苍","仓"],"cao":["草","造","操"],"ce":["侧","側","测","策"],"cen":["岑","參","参"],"ceng":["曾","曽","層","增","层"],"cha":["茶","挿","土","差","接","插","斜","刹","察"],"chai":["差","柴"],"chan":["单","兔","蝉","産","單","漸","沾","缠"],"chang":["長","唱","場","场","常","长","尝","畅","昌","倘","厂","嘗","尚","暢","肠"],"chao":["超","潮","朝","巢","巣","吵","抄","濤"],"che":["車","车","池","宅","彻","澈"],"chen":["陳","陈","晨","塵","尘","辰","沈","臣","枕","橙","沉","跈"],"cheng":["盛","成","程","城","醒","诚","乘","乗","誠","丞","澄","橙","净","承","晟","鐺"],"chi":["喜","哆","离","赤","她","莉","治","提","吃","持","池","痴","飾","蛇","離","迟","喫","拖","匙","噭","歯","翅","遅","馳"],"chong":["重","种","蟲","虫","冲","憧","充","崇","沖","種","衝","銃"],"chou":["愁","丑","醜","仇"],"chu":["出","初","处","祝","触","絮","処","助","淑","著","柠","處","楚","厨","諸","雏"],"chuan":["川","传","船","穿","傳","團"],"chuang":["倉","创","創","窓","床","窗","闯"],"chui":["吹","垂","椎"],"chun":["春","纯","純","淳","蠢"],"chuo":["綴","荃"],"ci":["刺","司","慈","次","差","此","辞","兹","柴","賜","词","瓷","茨","詞","磁"],"cong":["聪","从","總","聡","窗","聰"],"cou":["奏","族","凑"],"cu":["卒","錯","且","蹴"],"cui":["催","卒","体","翠","察","崔","洒","衰"],"cun":["村","存"],"cuo":["最","差","错","錯","昔"],"da":["大","达","達","打","搭","塔","答","噠","胆","塌"],"dai":["大","带","代","帯","待","毒","袋","戴","帶","貸","黛"],"dan":["石","弾","单","蛋","単","弹","诞","但","誕","單","淡","胆","丹","担"],"dang":["場","当","當","荡","燙","蕩","鐺"],"dao":["島","道","嶌","鳥","岛","到","盗","受","刀","导","倒","嶋","稻","陶","導","悼","敦","濤","盜","稲","蹈"],"de":["的","地","得","徳","德","底","登"],"dei":["得"],"deng":["等","邓","灯","登","燈","澄","橙","瞪"],"di":["的","地","第","題","帝","締","約","底","提","蒂","滴","弟","敌","笛","逐","递","低","敵","哋","堤","抵","砥","糴","迪","頔"],"dian":["典","电","点","電","店","點","蜓","槇","澱","钿","殿","沾","颠"],"diao":["鳥","调","跳","鸟","刀","凋","調","趙","掉","敦","蜩"],"die":["哆","碟","蝶","至","哋","鐵"],"ding":["定","顶","丁","灯","町","钉","仃","叮","掟"],"diu":["丢"],"dong":["冬","東","动","东","動","筒","董","洞","懂","凍","働","冻"],"dou":["都","豆","斗","闘","讀","鬥"],"du":["独","度","都","土","渡","毒","読","獨","賭","宅","妬","杜","讀"],"duan":["端","段","断","短","斷"],"dui":["队","对","隊","対","追","堆","對","敦"],"dun":["俊","盾","豚","敦"],"duo":["多","澤","哆","度","點","杂","朵","夺","陀","堕","墮"],"e":["阿","啊","悪","偽","亞","哦","峨","恶","鹅","厄","娥","邑","餓","饿","鵝"],"en":["恩"],"er":["二","儿","尔","児","而","兒","耳","濡"],"fa":["发","法","拔","発","罰","髪","髮","發","罚"],"fan":["番","帆","范","凡","梵","仮","翻","犯","潘","反","饭","楓","烦","範","返","飯","幡","繁"],"fang":["方","放","房","芳","防","訪","彷","仿","坊","访"],"fei":["飞","菲","飛","非","緋","绯","霏","费","吠","废","廃","扉","翡","沸","拂","啡","妃"],"fen":["分","奔","份","芬","盼","愤","紛","氛","粉"],"feng":["風","风","方","峰","豊","逢","封","峯","缝","凤","疯","楓","馮","捧","蜂","讽","奉","枫","瘋"],"fo":["佛"],"fou":["不","否"],"fu":["不","富","还","福","怀","市","浮","輔","馥","夫","父","負","孵","服","付","傅","包","弗","腹","撫","沸","複","拂","符","褔","佛","報","复","府","復","抚","敷","腐","蝠","賦","附"],"ga":["嘎","伽","咖"],"gai":["盖","改","该","汽","咳","芥"],"gan":["个","感","乾","敢","干","幹","甘","橄","矸"],"gang":["剛","岡","港","钢","刚","冈","抗","綱"],"gao":["浩","告","高","糕"],"ge":["歌","合","个","可","浩","格","哥","盖","介","個","假","各","葛","割","咯","革","戈","擱"],"gei":["给","給"],"gen":["根","跟","痕"],"geng":["更","耕","颈","恆","硬"],"gong":["红","公","共","工","宮","虹","紅","供","宫","弓","恭","功"],"gou":["狗","篝","够","拘"],"gu":["家","谷","告","孤","古","故","枯","角","姑","離","骨","鼓","苦","呱","固","贾","股","菇","顧","顾"],"gua":["瓜","呱","挂","掛","舌"],"guai":["怪"],"guan":["菅","果","关","館","冠","貫","関","官","幹","管","观","惯","観","馆","權","關","慣","棺","灌","矜","舘","觀"],"guang":["光","廣","广","横","広"],"gui":["亀","祈","帰","圭","軌","轨","貴","贵","瑰","鬼","偽","归","娃","柜","檜","规","桂","诡"],"gun":["卷","棍","混","滚","滾"],"guo":["国","活","果","過","过","國","划","涡","郭","渦","锅"],"ha":["哈"],"hai":["海","还","孩","還","害","咳"],"han":["感","寒","翰","軒","幹","甘","含","涵","汉","厂","撖","旱","瀚","矸","韓"],"hang":["行","狼","航","珩"],"hao":["好","浩","豪","号","皓","灏","號","嚎","耗"],"he":["合","和","河","何","呼","格","害","赫","鶴","盒","哈","荷","渴","喝","禾","鹤"],"hei":["黒","黑","嘿"],"hen":["很","恨","痕"],"heng":["行","恒","横","衡","亨","恆","珩","哼","蘅"],"hng":["哼"],"hong":["弘","红","港","共","汪","虹","紅","鸿","洪","宏","鴻"],"hou":["后","後","候","逅","厚","猴"],"hu":["和","戸","虎","呼","戏","羽","乎","许","户","胡","蝴","冴","湖","忽","琥","祜","苦","护","瑚","戲","狐","糊","許","鬍"],"hua":["花","画","學","华","話","化","划","華","话","找","敌"],"huai":["怀","划","壊","坏","壞","徊","懷"],"huan":["还","幻","欢","還","环","援","環","眩","唤","奐","擐","歓","歡","灌","皖"],"huang":["黄","荒","皇","黃","晃","横","谎","徨","簧","惶","慌","芒","茫"],"hui":["会","回","慧","會","迴","恵","灰","惠","絵","虫","辉","暉","皓","輝","彗","廻","悔","晖","彙","檜","毁","堕","墮","壞","徊","戲","揮","溃"],"hun":["昏","魂","棍","混","婚","揮","昆"],"huo":["和","活","火","過","化","祸","惑","越","或","伙","隻"],"ji":["集","姫","辑","紀","纪","期","結","基","寂","記","吉","季","记","跡","既","级","冀","極","己","给","系","磯","棋","其","奇","疾","击","计","幾","機","祭","居","棘","齐","机","矶","继","計","极","迹","寄","激","即","及","継","繋","蜡","霽","齊","急","悸","技","革","倚","几","嫉","忌","撃","擊","洁","済","積","級","給","羁","蟻","蹟","际","際","騎","鸡"],"jia":["夏","家","嘉","佳","加","假","嫁","架","价","贾","伽","咖","甲","葭","頬","驾"],"jian":["前","見","见","健","間","菅","间","建","薦","件","堅","浅","軒","齊","兼","尖","渐","漸","濫","簡","錢","鍵","剑","剣","坚","淺","简","箭","箴","繭","肩","艦","蒹","諫","跈","鍊","键","險"],"jiang":["将","江","强","強","降","虹","紅","蒋","讲","僵","蔣","講","浆"],"jiao":["交","學","橋","校","觉","叫","角","教","脚","喬","妖","激","骄","礁","覺","噭","嬌","浇","焦","皎","矯","萩","較","较","郊"],"jie":["界","家","結","街","杰","她","差","傑","節","结","祖","接","届","階","节","介","假","解","姐","戒","价","契","截","渴","嗟","担","掲","洁","皆","芥","颉"],"jin":["金","今","津","進","近","进","尽","吟","紧","晋","緊","僅","劲","勁","烬","盡","矜","禁","肋"],"jing":["青","精","井","京","經","静","经","敬","景","境","晶","醒","璟","镜","颈","蜻","睛","靜","凈","惊","氏","浄","鏡","警","净","劲","勁","径","晟","痙","竟","箐","経","驚","鯨"],"jiu":["旧","久","酒","就","救","愁","九","究","舊","揪","蹴","鳩","鷲"],"ju":["剧","告","足","巨","車","车","劇","菊","具","居","俱","局","姐","柜","處","橘","距","驹","且","仇","屈","拘","狙","聚","舉"],"juan":["卷","甄","身","圈","巻","眩","捲","娟","擐","眷","蜷"],"jue":["狂","绝","决","觉","角","決","蛙","脚","覚","乙","穴","爵","絶","覺","嗟","屈","抉","訣","較","闕"],"jun":["君","卷","俊","军","钧","骏","菌"],"ka":["卡","咯","咖"],"kai":["开","開","凱","凯","喫","渴","喝"],"kan":["看","栞","勘","戡"],"kang":["荒","康","坑","抗"],"kao":["考","靠"],"ke":["可","刻","柯","客","克","科","颗","課","渴","课","咳","壳"],"kei":["刻"],"keng":["铿","坑"],"kong":["空","穹","孔","恐"],"kou":["口"],"ku":["古","裤","枯","堀","哭","圣","庫","窟","苦","酷","跨"],"kua":["華","夸","跨"],"kuai":["会","會","快","檜","魁","塊"],"kuan":["完"],"kuang":["狂","廣","匡","兄","旷","框","況","矿"],"kui":["葵","缺","頃","魁","溃","踩"],"kun":["混","頑","坤","困","昆"],"kuo":["會","廓","拡","燭","阔"],"la":["啦","拉","落","蓝","藍","蜡","辣","摺"],"lai":["来","瀬","來","籟","莱","赖","頼"],"lan":["連","蓝","兰","藍","嵐","篮","蘭","懒","岚","濫","覧","揽","榄","烂","煉","諫"],"lang":["郎","狼","浪","朗","廊"],"lao":["落","老","絡","佬","撩"],"le":["乐","楽","了","樂","肋"],"lei":["涙","泪","雷","蕾","淚","垒","盧","类","肋"],"leng":["冷"],"li":["李","里","理","栗","利","离","豊","力","位","丽","立","莉","列","泣","璃","礼","麗","黎","梨","笠","離","裏","裡","歴","沥","淚","禮","鯉","礫","粒","靂"],"lia":["俩"],"lian":["恋","戀","連","蓮","连","莲","脸","令","零","怜","憐","攣","煉","鍊","链"],"liang":["良","亮","梁","両","两","涼","惊","量","凉","俩","兩","椋"],"liao":["了","樂","佬","撩","料"],"lie":["栗","猎","列","烈","劣","裂","猟","膊"],"lin":["林","琳","任","麟","凛","燐","淋","临","凜","隣","臨","邻","霖"],"ling":["鈴","灵","綾","冷","霊","靈","领","令","另","領","凌","玲","零","龄","伶","岭","怜","泠","聆","菱","陵"],"liu":["流","留","游","刘","琉","六","柳","瑠","劉","陸","栁"],"lo":["咯"],"long":["龍","龙","隆","瀧","滝","竜","弄","籠","聋"],"lou":["楼","漏","露"],"lu":["录","鹿","麓","路","谷","绿","錄","六","禄","卢","鹭","角","録","鲁","緑","陸","露","庐","炉","璐","盧"],"luan":["乱","攣"],"lun":["倫","論","伦","论","轮","輪"],"luo":["罗","羅","路","落","樂","果","格","裸","洛","絡","萝","咯","礫","螺","逻"],"lv":["旅","鹿","绿","律","率","録","吕","呂","緑","履","盧"],"lve":["率"],"m":["唔"],"ma":["麻","馬","么","马","吗","妈","嗎","玛","麽","摩","犸"],"mai":["派","麦","邁","脉","买","咪","埋","売","脈","買","賣"],"man":["漫","幕","慢","满","満","曼","埋","蔓"],"mang":["龍","盲","忙","氓","芒","茫"],"mao":["猫","茅","卯","毛","矛","冒","昴","貓","帽","描","牟","耗","茂","髦"],"me":["末","么","没","麼","麽","沒"],"mei":["美","没","味","妹","霉","每","玫","莓","梅","毎","某","墨","昧","溦","谜","沒","魅"],"men":["们","們","门","汶","門"],"meng":["明","梦","夢","萌","霧","檬","儚","孟","猛","勐","氓","盟","蒙"],"mi":["迷","米","密","秘","蜜","糸","弥","觅","谧","咪","谜","摩","謎","謐"],"mian":["眠","面","棉","绵","冥","綿","免"],"miao":["猫","妙","紗","喵","庙","秒","缪","吵","描","苗"],"mie":["灭","滅","咪","乜"],"min":["眠","敏","民","玟","汶","罠"],"ming":["明","命","名","萌","鳴","鸣","冥","盟","銘","铭"],"miu":["缪"],"mo":["无","末","莫","百","万","魔","么","寞","没","無","佰","默","陌","伯","脉","模","沫","冒","墨","帕","撫","昧","勿","漠","麽","嘿","摩","摸","沒","脈","茉","蘑","黙"],"mou":["件","某","缪","谋","牟","謀"],"mu":["木","莫","幕","目","母","暮","模","墓","牧","姆","慕","沐","募","嘿","牟","牡"],"n":["唔"],"na":["南","那","内","哪","絮","娜","納","雫","呐","拿"],"nai":["乃","奈","能","那","哪","奶","妳","耐"],"nan":["南","男","难","難","囡","喃"],"nao":["脑","脳","悩","闹"],"ne":["那","哪","呐","呢"],"nei":["那","内","哪"],"neng":["能","而","竜","耐"],"ng":["唔"],"ni":["你","逆","泥","妳","倪","兒","尼","溺","匿","妮","呢","濘","睨","霓"],"nian":["年","念","跈"],"niang":["娘","醸","酿"],"niao":["鳥","鸟","溺","尿","蔦"],"nie":["幸","哪","泥","倪","囁","囡","乜","噛","捏"],"ning":["年","宁","凝","泥","冰","柠","寧","疑","咛","濘"],"niu":["牛","纽"],"nong":["农","侬","弄","浓","濃","農"],"nu":["怒","努"],"nuan":["暖","濡"],"nuo":["那","诺","哪","娜","難","諾","懦","掉","需","呐","濡"],"nv":["女","絮"],"o":["哦","喔"],"ou":["遇","呕","鸥","握","欧","偶","区","歐","紆","謳","鷗"],"pa":["派","把","吧","怕","帕","芭","琶"],"pai":["派","拍","牌","啡","徘","排"],"pan":["番","片","伴","彦","半","盤","弁","潘","盼","盘","胖","判","叛","繁","般","萠"],"pang":["方","乓","逢","房","彭","旁","庞","彷","胖","仿","榜","膀"],"pao":["跑","抱","泡","包","砲","胞"],"pei":["沛","陪","配","坏","培","佩","啡","妃","珮","胚"],"peng":["庄","朋","逢","彭","苹","旁","碰","亨","捧","榜"],"pi":["番","譬","比","皮","否","坏","培","被","匹","屁","拂","披","琵","疲","睥","闢","霹"],"pian":["篇","平","片","偏","便","蝙","骗"],"piao":["朴","漂","飘"],"pin":["品","拼"],"ping":["平","乒","苹","馮","憑"],"po":["番","朴","破","珀","坡","婆","泊","繁","膊"],"pou":["部","抱","培"],"pu":["僕","普","朴","譜","浦","暴","葡","堡","蒲","曝","砲"],"qi":["刺","崎","期","啓","気","七","祈","切","琪","起","己","器","气","綺","泣","棋","其","奇","枝","绮","吃","幾","斉","旗","齐","勤","企","宿","汽","启","妻","岐","齊","契","技","支","氣","淇","溪","騏","弃","抵","栖","棄","棲","漆","漬","砌","騎","骑","麒"],"qia":["卡","客","恰"],"qian":["千","前","谦","潜","欠","開","乾","浅","謙","倩","漸","牵","錢","撖","淺","潛","芊","茜","迁","钱","钳"],"qiang":["将","强","強","創","蔷","慶","薔","墙","枪","牆","箐","錆","锵"],"qiao":["橋","愁","校","雀","巧","悄","喬","桥","硝","窍","噭","壳","焦"],"qie":["切","怯","契","且","伽","妾","漆","砌","窃","竊"],"qin":["琴","秦","亲","親","勤","檎","芹","侵","矜"],"qing":["青","声","情","精","晴","傾","清","亲","親","頃","蜻","軽","慶","顷","倩","請","轻","倾","胜","请","輕","庆","箐","鯨"],"qiong":["穹"],"qiu":["球","秋","团","丘","邱","囚","求","仇","毬","糗","萩","鳩"],"qu":["曲","去","巨","組","駈","駆","蜡","取","区","屈"],"quan":["全","純","卷","犬","泉","圈","拳","捲","權","券","荃","蜷"],"que":["鳥","猎","缺","雀","決","却","屈","确","確","闕","阕"],"qun":["群"],"ran":["然","燃","染"],"rang":["譲","让","讓"],"rao":["繞","绕","饶"],"re":["若","热","熱","惹"],"ren":["人","儿","忍","仁","任","认"],"reng":["耳"],"ri":["日"],"rong":["荣","容","榮","頌","融","冗","溶"],"rou":["柔","宍","肉","揉"],"ru":["月","女","如","入","茹","乳","儒","肉","需","濡"],"ruan":["需","濡","阮"],"rui":["内","锐","瑞","芮"],"ruo":["若","芮","弱","溺","惹"],"sa":["殺","蔡","萨","洒"],"sai":["思","塞","赛"],"san":["三","散","傘","參","伞"],"sang":["喪","桑"],"sao":["哨","掃","騒","骚"],"se":["色","泣","塞","薔","漬"],"sen":["森","洒"],"sha":["沙","鲨","杀","殺","接","砂","刹","杉","紗","傻","哈","莎","啥","煞"],"shai":["色","殺"],"shan":["山","邓","单","杉","珊","閃","闪","彡","善","單","擅","煽"],"shang":["上","場","伤","傷","商","觴","賞","尚","觞"],"shao":["少","焼","烧","韶","邵","哨","召"],"she":["葉","社","碟","邪","蛇","射","捨","折","舍","設","摄","渉","舌"],"shei":["谁","誰"],"shen":["神","深","什","信","身","绅","沈","伸","參","震","参","审","燊","紳"],"sheng":["生","声","聖","盛","笙","昇","省","乘","聲","勝","圣","姓","丞","升","牲","胜","剰","晟","绳"],"shi":["世","是","时","時","士","石","詩","事","诗","澤","十","失","実","斯","誓","師","使","什","视","室","市","似","殺","始","提","嘘","式","矢","师","史","逝","实","視","赫","食","飾","试","寺","施","氏","侍","湿","舍","蒔","识","饰","駛","仕","勢","匙","堤","實","柿","汁","狮","莳","蚀","释"],"shou":["手","守","寿","收","首","受","壽","獣","兽","售","授","濤","熟","瘦"],"shu":["野","束","树","鼠","樹","叔","透","書","术","书","舒","数","朱","淑","數","豫","暑","術","售","嗽","属","庶","熟","疎","紓","贖"],"shua":["選","刷","耍"],"shuai":["率","帅","摔","衰"],"shuang":["双","瀧","霜","雙"],"shui":["水","睡","说","谁","誰","説"],"shun":["巡","俊","盾","瞬","顺","順"],"shuo":["说","数","說","説","數","碩","嗽"],"si":["以","私","台","斯","四","思","司","死","似","飴","糸","麗","已","丝","食","厮","寺","徙","偲","巳","絲","饲"],"song":["松","送","颂","宋","頌","菘"],"sou":["族","嗽"],"su":["苏","素","蘇","诉","宿","俗","速","訴","遡"],"suan":["選","撰","酸","算"],"sui":["碎","岁","隊","穗","彗","歳","穂","隧","隨","莎","遺","歲","随","尿","蓑","虽","邃"],"sun":["孙","餐","孫","隼"],"suo":["所","沙","些","鎖","索","莎","歲","锁","戲","抄","蓑","衰"],"ta":["太","达","他","達","拓","她","搭","塔","踏","哈","塌","它"],"tai":["大","太","台","能","泰","臺"],"tan":["坛","譚","談","探","弹","炎","但","坦","沈","曇","叹","單","嘆","淡","胆","谭","坍","滩","痰"],"tang":["堂","糖","唐","躺","倘","烫","燙","蕩","鐺"],"tao":["跳","逃","姚","淘","桃","讨","萄","陶","套","濤"],"te":["特","式","匿","貸"],"teng":["藤","疼","腾"],"ti":["是","题","达","題","提","体","弟","替","戻","折","梯","啼","堤","躰"],"tian":["田","天","典","甜","町","恬","畑","鎮","钿","沾","添","跈"],"tiao":["超","调","跳","姚","桃","調","条","條","蜩"],"tie":["蝶","鉄","铁","占","貼","鐵"],"ting":["听","停","庭","聽","町","廷","蜓","婷","聴","亭"],"tong":["同","童","重","瞳","痛","彤","蟲","筒","通","洞","慟","统"],"tou":["透","偷","头","頭","愉"],"tu":["吐","土","余","途","図","兔","突","图","徒","菟","圖","杜","禿"],"tuan":["団","团","團","敦"],"tui":["追","推","退","弟","脱","褪"],"tun":["吴","純","豚","逐","敦","褪"],"tuo":["他","拓","池","蛇","説","脱","托","拖","陀","它","脫","駄"],"wa":["蛙","娃","鞋","瓦"],"wai":["外","歪"],"wan":["万","晚","玩","完","丸","园","萬","頑","貫","菀","婉","晩","關","免","宛","弯","挽","皖","腕","蔓","顽"],"wang":["王","忘","望","方","往","汪","皇","匡","亡","网","妄","旺","芒"],"wei":["有","未","蔚","猬","尾","遗","魏","位","于","偉","立","卫","味","唯","微","为","萎","玮","薇","蝟","威","巍","梶","机","维","偽","為","伪","溦","衛","遺","尉","危","围","堤","惟","畏","胃","谓","鮪"],"wen":["文","眼","聞","温","限","吻","玟","问","汶","問","昧","穏","免","溫"],"weng":["翁"],"wo":["我","涡","卧","渦","沃","握","喔","蜗"],"wu":["无","舞","物","五","吴","乌","吳","午","悟","武","屋","吾","無","伍","霧","母","嗚","亡","呉","恶","於","务","勿","雾","唔","喔","烏","误"],"xi":["西","喜","夕","希","既","戏","猎","系","袭","汐","息","義","錯","吸","隙","細","嬉","惜","昔","细","羲","习","徙","氣","溪","潟","熙","係","席","戲","擊","栖","棲","洒","洗","淅","牺","犠","膝","茜"],"xia":["夏","下","呼","假","斜","霞","侠","呀","狭","給","葭"],"xian":["先","見","见","現","線","嫻","弦","献","省","现","限","探","贤","线","軒","賢","县","彡","憲","顕","仙","娴","嫌","显","洒","洗","肩","险","険","險"],"xiang":["想","香","相","響","象","向","洋","祥","乡","像","降","响","箱","翔","樣","郷","鄉","亨","項"],"xiao":["小","笑","晓","咲","呼","消","号","校","効","肖","萧","宵","效","暁","硝","哨","孝","篠","霄","曉","潇","較"],"xie":["叶","殺","邂","接","邪","谢","写","屑","斜","些","血","解","协","械","脇","豫","契","歇","鞋","協","摺","汁","泻","耶","蟹","謝","颉"],"xin":["心","新","欣","信","昕","尋","辛","寻","興"],"xing":["星","行","性","幸","杏","醒","形","省","研","姓","兴","刑","型","胜","興"],"xiong":["雄","能","熊","兄","匂","胸","汹"],"xiu":["秀","修","休","朽","宿","羞"],"xu":["旭","続","呼","于","緒","徐","余","虚","许","嘘","邪","序","絮","绪","休","续","姐","叙","墟","需","芋","蓄","許","謳","須"],"xuan":["选","絢","萱","玄","轩","昕","選","還","撰","盤","漩","暖","旋","宣","軒","悬","炫","眩","券","擐"],"xue":["学","雪","薛","學","決","血","穴","靴"],"xun":["巡","絢","迅","尋","循","薰","孫","寻","洒","薫"],"ya":["雅","吾","亚","顔","邪","鸦","芽","亜","亞","呀","娅","崖","御","压","歇","鴨","烏","牙","鸭"],"yan":["演","巡","言","燕","眼","彦","顔","研","俺","岩","广","炎","這","但","厌","煙","延","雁","颜","验","嚴","宴","淡","烟","焰","艳","艶","魇","厂","塩","焉","筵","菸","險","驗"],"yang":["映","羊","英","陽","洋","阳","样","様","昂","楊","杨","樣","央","泱","仰","氧","鸯"],"yao":["由","要","么","樂","摇","遥","約","幼","姚","约","垚","腰","薬","妖","耀","謡","遙","曜","陶","揺","谣"],"ye":["夜","野","也","業","葉","叶","邪","斜","业","页","射","爺","喝","椰","耶"],"yi":["一","忆","衣","崎","也","澤","以","尾","艺","奕","台","失","遗","意","夕","听","艾","宜","憶","怡","依","伊","綺","壱","議","奇","轶","飴","翼","義","义","易","已","異","食","駅","儀","蛇","乙","印","呓","役","汽","億","夷","射","施","礒","遺","刈","叹","擇","熙","疑","仪","倚","医","它","巳","彝","戲","溢","焉","蟻","詣","谊","邑"],"yin":["音","言","银","听","銀","众","闇","因","隐","引","阴","印","吟","烟","陰","飲","寅","荫","隠","饮"],"ying":["映","英","桜","影","櫻","景","莹","颖","璎","瑛","央","应","樱","瑩","穎","萤","蛍","营","迎","鷹","應","盈","硬","螢"],"yo":["育"],"yong":["永","詠","用","泳","遇","容","勇","拥","咏","踊","擁","雍"],"you":["友","有","由","佑","游","優","祐","又","幽","幼","遊","优","奥","酉","右","忧","憂","侑","悠","叹","柚","油","莸","诱"],"yu":["雨","与","宇","王","蔚","玉","谷","語","语","吳","鱼","于","吾","癒","遇","余","羽","娱","奥","予","魚","舒","郁","预","愚","浴","裕","獄","與","菀","鬱","或","隅","御","愈","愉","於","谕","豫","込","驭","尉","誉","域","宛","寓","欲","渔","渝","狱","紆","育","芋","菸","虞"],"yuan":["渕","原","元","遠","園","院","圆","远","园","愿","袁","願","穿","源","员","圓","援","缘","猿","員","宛","怨","淵","渊","緣","阮","鳶","鸢","鸳"],"yue":["乐","月","樂","说","約","约","跃","越","粤","説","粵","悅"],"yun":["运","雲","伝","温","運","盾","云","菀","员","尉","韵","員","宛","怨","芸","韻"],"za":["杂","雑","扎"],"zai":["在","再","载","哉","仔","才","災"],"zan":["贊","暂","赞","淺","讃"],"zang":["藏","葬"],"zao":["草","早","噪","躁","造","遭"],"ze":["澤","择","沢","泽","侧","側","択","擇","则","則"],"zen":["怎"],"zeng":["曾","増","增","赠"],"zha":["哆","插","扎","蜡","乍","炸","眨"],"zhai":["度","择","柴","祭","侧","側","斎","齊","宅","擇","齋","窄"],"zhan":["站","戦","點","战","謙","展","戰","占","單","霑","沾"],"zhang":["長","张","張","长","章","彰","丈","掌"],"zhao":["着","朝","桃","找","赵","兆","昭","照","著","趙","召","曌","沼","罩","肇"],"zhe":["者","着","这","哲","這","囁","著","折","庶","摺","轍","遮"],"zhei":["这","這"],"zhen":["真","姫","陳","珍","甄","陣","贞","振","镇","針","眞","槇","枕","鎮","震","偵","戡","榛","箴","貞","阵"],"zheng":["正","丁","郑","町","争","症","拯","筝","丞","征","整","证","鄭","偵","凧","承","掙","掟","貞"],"zhi":["之","知","志","置","直","拓","織","紙","只","止","治","枝","指","制","智","鉄","至","致","凪","埃","芝","軽","纸","氏","支","植","滞","製","识","實","执","抵","汁","砥","秩","稚","织","隻","鳩"],"zhong":["中","終","童","重","终","众","种","蟲","钟","董","塚","仲","鐘","衆","忠","鍾","種"],"zhou":["周","宙","祝","昼","州","注","調","侏","逐","洲","舟","週","呪","柚","轴","咒","晝","育"],"zhu":["之","主","住","宁","朝","竹","术","祝","予","築","助","珠","朱","注","渚","侏","猪","著","逐","斗","柠","柱","筑","丶","属","庶","燭","諸","诸","駐"],"zhuai":["转"],"zhuan":["专","传","撰","転","傳","转","砖"],"zhuang":["庄","壮","憧","装","撞","妆","状","粧","荘","裝"],"zhui":["綴","隊","追","垂","椎","致","隧","坠","墜"],"zhun":["純","淳","准","準","敦"],"zhuo":["着","卓","濁","著","捉","浊","準","桌"],"zi":["子","事","紫","自","次","姿","純","字","兹","柴","髭","仔","齊","姊","漬"],"zong":["宗","从","总","棕","總","踪"],"zou":["走","奏","族"],"zu":["足","組","祖","卒","族","姐","组","蹴"],"zuan":["钻"],"zui":["最","罪","醉","嘴","酔","堆"],"zun":["遵"],"zuo":["作","做","座","佐","左","昨","坐","乍"]})
 property var searchCandidates: (entry.searchLang==="pinyin"&&entry.searchPinyin.length>0)?(entry.pinyinMap[entry.searchPinyin]||[]):[]
 property var searchResults: entry.searchMode==="albums"?entry.searchAlbums:(entry.searchMode==="artists"?entry.searchArtists:entry.searchTracks)
 property bool artistOpen:false
 property string artistId:""
 property string artistName:""
 property var artistAlbums:[]
 property var artistTracks:[]
 property bool artistLoading:false
 property int artistEpoch:0

 // The LMS entry owns its own WiFi panel, mirroring the File Sharing page's
 // zxdav WiFi selector. It does not depend on the File Sharing UI being open.
 property bool wifiPending:false
 property bool wifiUp:false
 property bool wifiWanted:false
 property int lmsBattery:-1
 property double lmsBatteryAt:0
 property int lmsBatteryRaw:-1
 property bool screenOn:true
 property bool screenKnown:false
 property bool wifiIdleOff:false
 property double wifiIdleSince:0
 property double queuePollAt:0
 onQueueOpenChanged:if(queueOpen)queuePollAt=0
 property bool wifiPageOpen:false
 property bool wifiScanning:false
 property bool wifiScanBusy:false
 property int wifiScanTicks:0
 property var wifiNetworks:[]
 property string wifiScanError:""
 property bool wifiPasswordMode:false
 property string wifiTarget:""
 property string wifiPassword:""
 property bool wifiCaps:false
 property int wifiLayout:0
 property var wifiRows: entry.wifiLayout===0?["qwertyuiop","asdfghjkl","zxcvbnm"]:entry.wifiLayout===1?["1234567890","-/:;()$&@\"",".,?!'_"]:["#%*+<=>[]","{}|^~"+String.fromCharCode(92)+String.fromCharCode(96)]
 property bool wifiConnectBusy:false
 property bool wifiConnectWaiting:false
 property bool wifiConnectPolling:false
 property string wifiConnectError:""
 property string wifiConnectTarget:""
 property int wifiEpoch:0
 // Sony's native effects. LMS has a third persisted profile, separate from
 // Walkman (stock) and from NetEase's cloud profile; the bridge switches on
 // TAKEOVER and restores Walkman when playback returns to the stock player.
 property bool fxPageOpen:false
 property bool fxReachable:false
 property bool fxProbed:false
 property bool fxEnabled:false
 property bool fxDirect:false
 property bool fxDn:false
 property bool fxEq:false
 property bool fxDc:false
 property bool fxVinyl:false
 property int fxDcFilter:2
 property int fxVinylType:2
 property int fxDseeMode:1
 property var fxEqBands:[0,0,0,0,0,0,0,0,0,0]
 // ---- LMS browser / player UI ----
 property string lmsMac:"02:08:22:94:c9:fc"
 property bool libraryOpen:false
 property bool allOpen:false
 property bool playerOpen:false
 property bool queueOpen:false
 property string allMode:"albums"
 property bool libraryLoading:false
 property int libraryReqCount:0
 property var randomAlbums:[]
 property var recentAlbums:[]
 property var libraryPlaylists:[]
 property var playlistArt: ({})
 property var playlistArtQueue: []
 property var playlistArtTries: ({})
 property bool playlistArtBusy: false
 property bool playlistArtPaused: false
 property var libraryAlbums:[]
 property var allAlbums:[]
 property var allPlaylists:[]
 property bool allLoading:false
 property bool uiStatusBusy:false
 property int lmsReqId:1
 property var lmsQueue:[]
 property int lmsCurIndex:-1
 property string lmsMode:"stop"
 property int lmsModeEpoch:0
 property bool lmsModePending:false
 property double lmsModeGuardUntil:0
 property int lmsShuffle:0
 property int lmsRepeat:0
 property real lmsTime:0
 property real lmsDuration:0
 property string lmsTitle:""
 property string lmsArtist:""
 property string lmsAlbum:""
 property string lmsArtwork:""
 property string lmsFormat:""
 property string lmsBitrate:""
 property string lmsSampleRate:""
 property string lmsSampleSize:""
 property string lmsAudioBadge:""
 property bool lmsHiRes:false
 property int lmsTrackId:-1
 property var lyricsLines:[]
 property bool lyricsSynced:false
 property bool lyricsOnCover:false
 property int lyricsIndex:-1
 property string lyricsState:"idle"
 property string lyricsMessage:""
 property string lyricsTrackId:""
 property int lmsVolume:50
 property bool lmsVolumeReachable:false
 property bool lmsHold:false
 property bool volumeDragging:false
 property int volumePending:-1
 property bool seekDragging:false
 property real seekPreview:0
 x:libraryPager&&librarySlot>=0?Math.floor(librarySlot/libraryPager.iconCountPerPage)*libraryPager.width+librarySlot%libraryPager.columnCount*width:0
 y:libraryPager&&librarySlot>=0?Math.floor((librarySlot%libraryPager.iconCountPerPage)/libraryPager.columnCount)*height:0
 width:libraryPager?libraryPager.cellWidth:240;height:libraryPager?libraryPager.cellHeight:100;z:91
 color:hit.pressed?"#202020":"transparent"
 visible:!pageOpen&&homeItem!==null&&librarySlot>=0&&homeItem.visible&&libraryPager&&!libraryPager.iconAnimation&&nativeApp&&!nativeApp.visible
 onVisibleChanged:if(visible)entry.ztRefresh()
 function placeInLibrary(home){
  var queue=[home],grid=null,pager=null;
  for(var n=0;n<queue.length&&n<250;n++){
   var item=queue[n];if(item===entry)continue;
   if(typeof item.gridViewBinding==="function"&&item.contentItem)grid=item;
   if(item.objectName==="ZX300SonyHomeMotion")pager=item;
   var children=item.children||[];for(var j=0;j<children.length;j++)queue.push(children[j]);
  }
  librarySlot=-1;
  if(!grid||!home.icon_list||typeof home.icon_list.get!=="function")return false;
  var model=home.icon_list,count=typeof model.count==="function"?model.count():model.count;
  var sensme=-1,folder=-1;
  for(var i=0;i<count;i++){
   var row=model.get(i);
   var label=String(row.icon_name_oneline||row.icon_name||"");
   var file=String(row.file_name||"");
   if(label.toLowerCase().indexOf("sensme")>=0||file.toLowerCase().indexOf("sensme")>=0)sensme=i;
   if(label==="文件夹"||file.indexOf("filter_folders")>=0)folder=i;
  }
  var base=sensme>=0?sensme:folder;
  if(base<0)return false;
  var slot=base+grid.columnCount-(sensme>=0?0:1);
  if(Math.floor(base/grid.iconCountPerPage)!==Math.floor(slot/grid.iconCountPerPage)||slot<count)return false;
  homeItem=home;libraryPager=grid;scrollingPager=pager||grid;
  parent=scrollingPager.contentItem;librarySlot=slot;return true;
 }
 function refresh(){
  try{
   var c=swipe.children[0].children[0].children;
   for(var i=0;i<c.length;i++){
    var p=c[i].item;
    if(p&&typeof p.daIconClicked==="function"&&p.icon_list!==undefined){homeItem=p;placeInLibrary(p);return;}
   }
  }catch(e){}
  homeItem=null;librarySlot=-1;
 }
 function ztApply(text){
  var lines=String(text||"").split("\n"),o={};
  for(var i=0;i<lines.length;i++){var p=lines[i].indexOf("=");if(p>0)o[lines[i].substring(0,p)]=lines[i].substring(p+1);}
  entry.ztRunning=o.running==="1";entry.ztOnline=o.online==="1";entry.ztNetStatus=o.status||"";
  entry.ztIp=(o.ip&&o.ip!=="-")?o.ip:"";entry.ztError=o.error||"";
 }
 function ztRefresh(){
  if(entry.ztBusy)return;
  var xhr=new XMLHttpRequest();
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4)return;
   if(xhr.status===200)entry.ztApply(xhr.responseText);else entry.ztError="控制服务不可用";
  };
  xhr.open("GET","http://127.0.0.1:18090/status",true);xhr.send();
 }
 function ztToggle(){
  if(entry.ztBusy)return;
  var want=!entry.ztRunning;entry.ztBusy=true;entry.ztError="";
  var xhr=new XMLHttpRequest();
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4)return;
   entry.ztBusy=false;
   if(xhr.status===200){entry.ztApply(xhr.responseText);if(want)ztRefreshDelay.restart();}else entry.ztError="控制服务不可用";
  };
  xhr.open("GET","http://127.0.0.1:18090"+(want?"/start":"/stop"),true);xhr.send();
 }
 function bandwidthLabel(v){
  if(v>=384000)return "384 kHz";
  if(v===176400)return "176.4 kHz";
  if(v===88200)return "88.2 kHz";
  return (v/1000)+" kHz";
 }
 function bandwidthParse(text){
  var m=String(text||"").match(/rate=(\d+)/);if(!m)return false;
  var r=parseInt(m[1]);entry.bandwidthRate=r;if(r<384000)entry.bandwidthLast=r;return true;
 }
 function bandwidthLoad(){
  if(entry.bandwidthBusy)return;
  entry.bandwidthBusy=true;entry.bandwidthError="";
  var xhr=new XMLHttpRequest();
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4)return;
   entry.bandwidthBusy=false;
   if(xhr.status===200){if(!entry.bandwidthParse(xhr.responseText))entry.bandwidthError="采样率状态无效";}
   else entry.bandwidthError="采样率控制服务不可用";
  };
  xhr.open("GET","http://127.0.0.1:18091/max-rate",true);xhr.send();
 }
 function bandwidthSet(rate){
  if(entry.bandwidthBusy)return;
  entry.bandwidthBusy=true;entry.bandwidthError="";
  var xhr=new XMLHttpRequest();
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4)return;
   entry.bandwidthBusy=false;
   if(xhr.status===200){entry.bandwidthParse(xhr.responseText);}
   else entry.bandwidthError="无法设置采样率上限";
  };
  xhr.open("GET","http://127.0.0.1:18091/max-rate?value="+rate,true);xhr.send();
 }
 function bandwidthToggle(){
  if(entry.bandwidthBusy)return;
  entry.bandwidthSet(entry.bandwidthRate<384000?384000:(entry.bandwidthLast||192000));
 }
 function openBandwidthPage(){
  entry.bandwidthPageOpen=true;entry.bandwidthLoad();
 }
 function readKey(){
  var xhr=new XMLHttpRequest(),epoch=requestEpoch;
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4||epoch!==requestEpoch||!entry.pageOpen)return;
   var k=String(xhr.responseText||"").replace(/[\r\n]/g,"");
   var m=k.match(/\/[0-9a-f]{32}\//);
   if(m){entry.key=m[0];entry.wifiOn();}
   else{entry.wifiText="文件共享服务未就绪";}
   entry.readStatus();
  };
  xhr.open("GET","file:///data/zx-dav2/key");xhr.send();
 }
 function applyBattery(raw,now){
  if(!isFinite(raw)||raw<0||raw>100)return;
  if(entry.lmsBattery<0){entry.lmsBattery=raw;entry.lmsBatteryAt=now;return;}
  if(Math.abs(raw-entry.lmsBattery)>=5){entry.lmsBattery=raw;entry.lmsBatteryAt=now;return;}
  var elapsed=now-entry.lmsBatteryAt;if(!isFinite(elapsed)||elapsed<0)elapsed=0;
  var steps=Math.floor(elapsed/10000);if(steps<1)steps=1;if(steps>100)steps=100;
  if(raw>entry.lmsBattery)entry.lmsBattery=entry.lmsBattery+Math.min(raw-entry.lmsBattery,steps);
  else if(raw<entry.lmsBattery)entry.lmsBattery=entry.lmsBattery-Math.min(entry.lmsBattery-raw,1);
  entry.lmsBatteryAt=now;
 }
 function screenSleep(){entry.wifiIdleSince=0;}
 function screenWake(){entry.wifiIdleSince=0;entry.readFx();if(entry.wifiIdleOff){entry.wifiIdleOff=false;entry.wifiOn();}}
 function screenIdleTick(){
  if(entry.statusState==="playing"){entry.wifiIdleSince=0;if(entry.wifiIdleOff){entry.wifiIdleOff=false;entry.wifiOn();}return;}
  if(entry.wifiIdleOff)return;
  if(!entry.wifiUp&&!entry.wifiWanted)return;
  var now=Date.now();
  if(!entry.wifiIdleSince){entry.wifiIdleSince=now;return;}
  if(now-entry.wifiIdleSince>=60000){entry.wifiIdleOff=true;entry.wifiOff();}
 }
 function wifiOn(){
  if(!entry.pageOpen||!entry.key||entry.wifiPending)return;
  entry.wifiWanted=true;entry.wifiText="正在连接 WiFi…";entry.wifiPending=true;
  var xhr=new XMLHttpRequest(),epoch=requestEpoch;
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4||epoch!==requestEpoch||!entry.pageOpen)return;
   entry.wifiPending=false;
   if(xhr.status!==200){entry.wifiText="WiFi 控制不可用";return;}
   entry.wifiText="正在连接 WiFi…";entry.refreshWifi();
  };
  xhr.open("POST","http://127.0.0.1:18084"+entry.key+"wifi/on");xhr.send();
 }
 function wifiOff(){
  entry.wifiWanted=false;entry.wifiUp=false;entry.wifiText="WiFi 已关闭";
  if(!entry.key)return;
  try{var xhr=new XMLHttpRequest();xhr.open("POST","http://127.0.0.1:18084"+entry.key+"wifi/off");xhr.send();}catch(e){}
 }
 function refreshWifi(){
  if(!entry.pageOpen||!entry.key||entry.wifiPending)return;
  entry.wifiPending=true;
  var xhr=new XMLHttpRequest(),epoch=requestEpoch;
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4||epoch!==requestEpoch||!entry.pageOpen)return;
   entry.wifiPending=false;
   if(xhr.status!==200){entry.wifiUp=false;entry.wifiText="WiFi 状态不可用";return;}
   var s=String(xhr.responseText||"").replace(/\s/g,"");
   entry.wifiUp=(s==="CONNECTED");
   if(entry.wifiUp)entry.wifiText="WiFi 已连接";
   else entry.wifiText=entry.wifiWanted?"正在连接 WiFi…":"WiFi 已关闭";
  };
  xhr.open("GET","http://127.0.0.1:18084"+entry.key+"wifi");xhr.send();
 }
 function toggleWifi(){
  if(entry.wifiPending||!entry.key)return;
  if(entry.wifiUp||entry.wifiWanted)entry.wifiOff();else entry.wifiOn();
 }
 function decodeWifiSsid(s){
  try{return decodeURIComponent(String(s).replace(/\\x([0-9a-fA-F]{2})/g,"%$1"));}catch(e){return String(s);}
 }
 function wifiSecurity(flags){
  var f=String(flags||"");
  if(/WPA3|SAE/.test(f))return "WPA3";
  if(/WPA2/.test(f))return "WPA2";
  if(/WPA/.test(f))return "WPA";
  if(/WEP/.test(f))return "WEP";
  return "开放";
 }
 function parseWifiText(text){
  var found=[],by={},lines=String(text||"").split("\n");
  for(var i=0;i<lines.length;i++){
   var line=lines[i].replace(/\r$/,"");
   if(!line||line.indexOf("bssid /")===0||line.indexOf("NVRAM WARNING")>=0)continue;
   var f=line.split("\t");if(f.length<5)continue;
   var ssid=entry.decodeWifiSsid(String(f[4]).replace(/\r$/,""));if(!ssid)continue;
   var sig=parseInt(f[2],10);if(isNaN(sig))sig=-999;
   var sec=entry.wifiSecurity(f[3]);
   if(by[ssid]!==undefined){var old=found[by[ssid]];if(sig>old.signal){old.signal=sig;old.security=sec;}continue;}
   by[ssid]=found.length;found.push({name:ssid,security:sec,signal:sig});
  }
  found.sort(function(a,b){return b.signal-a.signal;});
  return found;
 }
 function resetWifiPanel(){
  entry.wifiEpoch++;
  entry.wifiPageOpen=false;entry.wifiPasswordMode=false;entry.wifiTarget="";entry.wifiPassword="";entry.wifiCaps=false;entry.wifiLayout=0;
  entry.wifiScanning=false;entry.wifiScanBusy=false;entry.wifiScanTicks=0;entry.wifiScanError="";entry.wifiNetworks=[];
  entry.wifiConnectBusy=false;entry.wifiConnectWaiting=false;entry.wifiConnectPolling=false;entry.wifiConnectError="";entry.wifiConnectTarget="";
 }
 function closeWifiPage(){entry.resetWifiPanel();}
 function openWifiPage(){
  if(!entry.pageOpen||!entry.key)return;
  entry.resetWifiPanel();entry.wifiPageOpen=true;entry.scanWifi();
 }
 function scanWifi(){
  if(!entry.pageOpen||!entry.key||entry.wifiScanBusy)return;
  entry.wifiScanBusy=true;entry.wifiScanning=true;entry.wifiScanTicks=0;entry.wifiScanError="";entry.wifiConnectError="";entry.wifiNetworks=[];
  var xhr=new XMLHttpRequest(),epoch=wifiEpoch;
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4||epoch!==entry.wifiEpoch||!entry.pageOpen||!entry.wifiPageOpen)return;
   entry.wifiScanBusy=false;
   if(xhr.status!==202&&xhr.status!==200){entry.wifiScanning=false;entry.wifiScanError="WiFi 扫描不可用";}
  };
  xhr.open("POST","http://127.0.0.1:18084"+entry.key+"wifi/scan");xhr.send();
 }
 function pollWifiScan(){
  if(!entry.pageOpen||!entry.key||!entry.wifiPageOpen||!entry.wifiScanning||entry.wifiScanBusy)return;
  entry.wifiScanBusy=true;
  var xhr=new XMLHttpRequest(),epoch=wifiEpoch;
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4||epoch!==entry.wifiEpoch||!entry.pageOpen||!entry.wifiPageOpen)return;
   entry.wifiScanBusy=false;
   if(xhr.status!==200){entry.wifiScanning=false;entry.wifiScanError="WiFi 扫描不可用";return;}
   var s=String(xhr.responseText||"").replace(/^\s+|\s+$/g,"");
   if(s===""||s==="PENDING"){entry.wifiScanTicks++;if(entry.wifiScanTicks>20){entry.wifiScanning=false;entry.wifiScanError="扫描超时，请重试";}return;}
   if(s.indexOf("ERROR")===0){entry.wifiScanning=false;entry.wifiScanError="扫描失败，请重试";return;}
   entry.wifiNetworks=entry.parseWifiText(s);entry.wifiScanError=entry.wifiNetworks.length?"":"未发现 WiFi";entry.wifiScanning=false;
  };
  xhr.open("GET","http://127.0.0.1:18084"+entry.key+"wifi/scan");xhr.send();
 }
 function wifiPick(index){
  if(entry.wifiConnectBusy||!entry.wifiNetworks[index])return;
  var n=entry.wifiNetworks[index];entry.wifiConnectTarget=n.name;entry.wifiConnectError="";
  if(n.security==="开放"){entry.connectWifi(n.name,"",false);return;}
  entry.wifiTarget=n.name;entry.wifiPassword="";entry.wifiCaps=false;entry.wifiLayout=0;entry.wifiPasswordMode=true;
 }
 function wifiBackToList(){entry.wifiPasswordMode=false;entry.wifiTarget="";entry.wifiPassword="";entry.wifiConnectError="";}
 function wifiAppend(ch){
  if(!entry.wifiPasswordMode||entry.wifiConnectBusy||entry.wifiPassword.length>=63)return;
  entry.wifiPassword+=ch;entry.wifiConnectError="";
 }
 function wifiBackspace(){
  if(!entry.wifiPasswordMode||entry.wifiConnectBusy)return;
  entry.wifiPassword=entry.wifiPassword.slice(0,-1);
 }
 function wifiCycles(){entry.wifiLayout=(entry.wifiLayout+1)%3;}
 function wifiSubmit(){
  if(!entry.wifiPasswordMode||entry.wifiConnectBusy||!entry.wifiTarget)return;
  if(entry.wifiPassword.length<8){entry.wifiConnectError="密码需为 8–63 位";return;}
  entry.connectWifi(entry.wifiTarget,entry.wifiPassword,true);
 }
 function connectWifi(ssid,password,secure){
  if(!entry.pageOpen||!entry.key||entry.wifiConnectBusy)return;
  entry.wifiConnectBusy=true;entry.wifiConnectWaiting=false;entry.wifiConnectPolling=false;entry.wifiConnectError="";entry.wifiConnectTarget=ssid;
  var body=encodeURIComponent(ssid)+"\n"+encodeURIComponent(password)+"\n"+(secure?"1":"0");
  var xhr=new XMLHttpRequest(),epoch=wifiEpoch;
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4||epoch!==entry.wifiEpoch||!entry.pageOpen||!entry.wifiPageOpen)return;
   if(xhr.status!==202&&xhr.status!==200){entry.wifiConnectBusy=false;entry.wifiConnectError="连接服务不可用";return;}
   entry.wifiPasswordMode=false;entry.wifiConnectWaiting=true;
  };
  xhr.open("POST","http://127.0.0.1:18084"+entry.key+"wifi/connect");xhr.send(body);
 }
 function pollWifiConnect(){
  if(!entry.pageOpen||!entry.key||!entry.wifiPageOpen||!entry.wifiConnectBusy||!entry.wifiConnectWaiting||entry.wifiConnectPolling)return;
  entry.wifiConnectPolling=true;
  var xhr=new XMLHttpRequest(),epoch=wifiEpoch;
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4||epoch!==entry.wifiEpoch||!entry.pageOpen||!entry.wifiPageOpen)return;
   entry.wifiConnectPolling=false;
   if(xhr.status!==200){entry.wifiConnectBusy=false;entry.wifiConnectWaiting=false;entry.wifiConnectError="连接状态不可用";return;}
   var s=String(xhr.responseText||"").replace(/^\s+|\s+$/g,"");
   if(s===""||s==="PENDING")return;
   entry.wifiConnectBusy=false;entry.wifiConnectWaiting=false;
   if(s==="OK"){entry.wifiConnectError="";entry.closeWifiPage();entry.refreshWifi();return;}
   entry.wifiConnectError=s==="FAIL"?"连接失败，请检查密码或信号":s;
  };
  xhr.open("GET","http://127.0.0.1:18084"+entry.key+"wifi/connect");xhr.send();
 }
 function dseeTypeName(v){return ({0:"标准",1:"女声",2:"男声",3:"打击乐",4:"弦乐"})[v]||"?";}
 function dcTypeName(v){return ({0:"A Low",1:"A Standard",2:"A High",3:"B Low",4:"B Standard",5:"B High"})[v]||"?";}
 function vinylTypeName(v){return ({0:"标准",1:"转盘共振",2:"唱臂共振",3:"音纹杂音"})[v]||"?";}
 function eqFreqName(i){return ["31","62","125","250","500","1k","2k","4k","8k","16k"][i]||"";}
 function eqBandValue(i){return (entry.fxEqBands&&entry.fxEqBands[i])||0;}
 function applyFx(d){
  if(!d)return;
  entry.fxReachable=true;entry.fxProbed=true;
  entry.fxEnabled=!!d.enabled;entry.fxDirect=!!d.sourceDirect;entry.fxDn=!!d.dn;entry.fxEq=!!d.eq;
  entry.fxDc=!!d.dc;entry.fxVinyl=!!d.vinyl;
  if(typeof d.dseeMode==="number")entry.fxDseeMode=d.dseeMode;
  if(typeof d.dcFilter==="number")entry.fxDcFilter=d.dcFilter;
  if(typeof d.vinylType==="number")entry.fxVinylType=d.vinylType;
  if(d.eqBands&&d.eqBands.length===10)entry.fxEqBands=d.eqBands;
  if(typeof d.volume==="number"){entry.lmsVolumeReachable=true;if(!entry.volumeDragging)entry.lmsVolume=d.volume;}else entry.lmsVolumeReachable=false;if(typeof d.hold==="number"||typeof d.hold==="boolean")entry.lmsHold=!!d.hold;
 }
 function readFx(){
  if(!entry.pageOpen)return;
  var xhr=new XMLHttpRequest(),epoch=requestEpoch;
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4||epoch!==requestEpoch||!entry.pageOpen)return;
   if(xhr.status!==200){entry.fxReachable=false;entry.fxProbed=true;return;}
   try{entry.applyFx(JSON.parse(xhr.responseText));}catch(e){entry.fxReachable=false;entry.fxProbed=true;}
  };
  xhr.open("GET","http://127.0.0.1:18756/lms-status");xhr.send();
 }
 function fxSet(url){
  var xhr=new XMLHttpRequest(),epoch=requestEpoch;
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4||epoch!==entry.requestEpoch||!entry.pageOpen)return;
   if(xhr.status!==200){entry.fxReachable=false;return;}
   try{entry.applyFx(JSON.parse(xhr.responseText));}catch(e){entry.fxReachable=false;}
  };
  xhr.open("GET",url);xhr.send();
 }
 function setDsee(on){entry.fxSet("http://127.0.0.1:18756/lms-dsee?on="+(on?1:0));}
 function setDirect(on){entry.fxSet("http://127.0.0.1:18756/lms-direct?on="+(on?1:0));}
 function setFx(dn,eq,dc,vinyl){
  if(dc===undefined)dc=entry.fxDc;if(vinyl===undefined)vinyl=entry.fxVinyl;
  entry.fxSet("http://127.0.0.1:18756/lms-fx?dn="+(dn?1:0)+"&eq="+(eq?1:0)+"&dc="+(dc?1:0)+"&vinyl="+(vinyl?1:0));
 }
 function setType(kind,value){entry.fxSet("http://127.0.0.1:18756/lms-type?kind="+kind+"&value="+value);}
 function cycleDcType(){entry.setType("dc",entry.fxDcFilter>=5?0:entry.fxDcFilter+1);}
 function cycleVinylType(){entry.setType("vinyl",entry.fxVinylType>=3?0:entry.fxVinylType+1);}
 function cycleDseeType(){entry.setType("dsee",entry.fxDseeMode>=4?0:entry.fxDseeMode+1);}
 function setEqBand(i,v){v=Math.max(-10,Math.min(10,v));entry.fxSet("http://127.0.0.1:18756/lms-eq?band="+i+"&value="+v);}
 function fxSummary(){
  if(!entry.fxReachable)return entry.fxProbed?"音效服务未就绪（先播放一次）":"正在读取音效状态…";
  var s=[];
  if(entry.fxEnabled)s.push("DSEE "+entry.dseeTypeName(entry.fxDseeMode));
  if(entry.fxDirect)s.push("直接源");
  if(entry.fxDn)s.push("音量均衡");
  if(entry.fxEq)s.push("均衡器");
  if(entry.fxDc)s.push("DC 相位");
  if(entry.fxVinyl)s.push("黑胶");
  return s.length?s.join(" · "):"全部关闭";
 }
 function uiOpen(){return entry.libraryOpen||entry.allOpen||entry.playerOpen||entry.queueOpen||entry.albumOpen||entry.searchOpen||entry.artistOpen;}
 function refreshPaint(){
  try{entry.update();}catch(e){}
  try{if(entry.rootItem)entry.rootItem.update();}catch(e){}
  try{if(entry.page)entry.page.update();}catch(e){}
 }
 function coverUrl(id,size){
  if(!id)return "";
  var s=parseInt(size,10);if(!s||s<16)s=64;
  // Keep the display-sized variants: decoding a 400px cover just to paint a
  // 56/64/126px thumbnail would cost extra CPU, network and image-cache RAM.
  // No cross-size dedupe is done; Qt's image cache still reuses equal URLs.
  return "http://192.168.1.186:9000/music/"+id+"/cover_"+s+"x"+s+".jpg";
 }
 function storePlaylistArt(id,art){
  if(!id||!art)return;
  var m={},k;for(k in entry.playlistArt)m[k]=entry.playlistArt[k];
  m[id]=art;entry.playlistArt=m;
 }
 function pumpPlaylistArt(){
  if(entry.playlistArtBusy||entry.playlistArtPaused||!entry.playlistArtQueue.length)return;
  var id=entry.playlistArtQueue[0];entry.playlistArtBusy=true;
  entry.lmsRpc("-",["playlisttracks",0,1,"playlist_id:"+id],function(ok,r){
   entry.playlistArtBusy=false;
   var art="";
   if(ok&&r&&r.playlisttracks_loop&&r.playlisttracks_loop.length)
    art=r.playlisttracks_loop[0].artwork_track_id||r.playlisttracks_loop[0].id||"";
   if(entry.playlistArtQueue.length&&entry.playlistArtQueue[0]===id)
    entry.playlistArtQueue=entry.playlistArtQueue.slice(1);
   if(art){entry.storePlaylistArt(id,art);delete entry.playlistArtTries[id];}
   else if(!ok){
    var tries=(entry.playlistArtTries[id]||0)+1;entry.playlistArtTries[id]=tries;
    if(tries<=3){
     entry.playlistArtQueue.push(id);entry.playlistArtPaused=true;playlistArtRetryTimer.restart();
    }
   }
   if(!entry.playlistArtPaused)entry.pumpPlaylistArt();
  });
 }
 function queuePlaylistCovers(list){
  if(!list)return;
  var q=entry.playlistArtQueue;
  for(var i=0;i<list.length;i++){
   var p=list[i];if(!p||!p.id)continue;
   if(p.artwork_track_id){entry.storePlaylistArt(p.id,p.artwork_track_id);continue;}
   if(entry.playlistArt[p.id])continue;
   if(q.indexOf(p.id)<0)q.push(p.id);
  }
  entry.playlistArtQueue=q;
  if(!entry.playlistArtPaused)entry.pumpPlaylistArt();
 }
 function fmtTime(sec){sec=Math.max(0,Math.floor(sec||0));var m=Math.floor(sec/60),s=sec%60;return m+":"+(s<10?"0":"")+s;}
 function audioFormatLabel(t){
  t=String(t||"").toLowerCase();if(!t)return "";
  var map={flc:"FLAC",fla:"FLAC",mp3:"MP3",aac:"AAC",ogg:"OGG",ogf:"OGG",ops:"OPUS",opus:"OPUS",wma:"WMA",wav:"WAV",aif:"AIFF",aiff:"AIFF",aifc:"AIFF",ape:"APE",dsf:"DSF",dff:"DFF",dsd:"DSD",m4a:"M4A",mp4:"M4A",alac:"ALAC",mpc:"MPC",wv:"WavPack",wvp:"WavPack"};
  return map[t]||t.toUpperCase();
 }
 function audioBitrateLabel(b){
  b=String(b||"").trim();if(!b)return "";
  if(/^\d+$/.test(b))return b+" kbps";
  return b.replace(/(\d+(?:\.\d+)?)\s*kbps/i,"$1 kbps");
 }
 function audioSampleRateLabel(v){
  v=Number(v);if(!isFinite(v)||v<=0)return "";
  return String(Math.round(v/100)/10)+"kHz";
 }
 function audioSampleSizeLabel(v){
  v=parseFloat(v);return isFinite(v)&&v>0?Math.round(v)+"bit":"";
 }
 function audioBadgeText(){
  var s="";
  if(entry.lmsFormat)s=entry.lmsFormat;
  var resolution=(entry.lmsSampleRate&&entry.lmsSampleSize)?entry.lmsSampleRate+"/"+entry.lmsSampleSize:(entry.lmsSampleRate||entry.lmsSampleSize);
  if(resolution)s+=(s?" ":"")+resolution;
  if(entry.lmsBitrate)s+=(s?" ":"")+entry.lmsBitrate;
  return s;
 }
 function lmsRpc(player,params,cb){
  var xhr=new XMLHttpRequest(),finished=false;
  function done(ok,data){if(finished)return;finished=true;cb(ok,data);}
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4)return;
   if(xhr.status!==200){done(false,null);return;}
   var j;try{j=JSON.parse(xhr.responseText);}catch(e){done(false,null);return;}
   done(true,j.result||{});
  };
  xhr.onerror=function(){done(false,null);};
  xhr.ontimeout=function(){done(false,null);};
  try{
   xhr.open("POST","http://192.168.1.186:9000/jsonrpc.js",true);
   xhr.setRequestHeader("Content-Type","application/json");
   try{xhr.timeout=20000;}catch(e){}
   xhr.send(JSON.stringify({id:entry.lmsReqId++,method:"slim.request",params:[player,params]}));
  }catch(e){done(false,null);}
 }
 function fetchLibrary(){
  entry.libraryLoading=true;entry.libraryReqCount=4;
  function finish(){entry.libraryReqCount--;if(entry.libraryReqCount<=0)entry.libraryLoading=false;}
  entry.lmsRpc("-",["albums",0,20,"sort:random","tags:alyj"],function(ok,r){if(ok&&r.albums_loop)entry.randomAlbums=r.albums_loop;finish();});
  entry.lmsRpc("-",["albums",0,20,"sort:changed","tags:alyj"],function(ok,r){if(ok&&r.albums_loop)entry.recentAlbums=r.albums_loop;finish();});
  entry.lmsRpc("-",["playlists",0,8,"tags:u"],function(ok,r){if(ok&&r&&r.playlists_loop){entry.libraryPlaylists=r.playlists_loop;entry.queuePlaylistCovers(r.playlists_loop);}finish();});
  entry.lmsRpc("-",["albums",0,8,"sort:album","tags:alyj"],function(ok,r){if(ok&&r.albums_loop)entry.libraryAlbums=r.albums_loop;finish();});
 }
 function fetchRandom(){
  entry.lmsRpc("-",["albums",0,20,"sort:random","tags:alyj"],function(ok,r){if(ok&&r.albums_loop)entry.randomAlbums=r.albums_loop;});
 }
 function openLibrary(){
  if(!entry.pageOpen)return;
  entry.allOpen=false;entry.playerOpen=false;entry.queueOpen=false;entry.albumOpen=false;entry.searchOpen=false;entry.searchInputOpen=false;entry.artistOpen=false;entry.libraryOpen=true;
  entry.fetchLibrary();entry.pollUiStatus();
 }
 function closeLibrary(){entry.playerOpen=false;entry.queueOpen=false;entry.allOpen=false;entry.albumOpen=false;entry.searchOpen=false;entry.searchInputOpen=false;entry.artistOpen=false;entry.libraryOpen=false;}
 function openAll(kind,page){
  if(!entry.pageOpen)return;
  entry.allOpen=true;entry.libraryOpen=false;entry.playerOpen=false;entry.queueOpen=false;entry.albumOpen=false;entry.searchOpen=false;entry.searchInputOpen=false;entry.artistOpen=false;
  entry.allMode=kind;entry.allPage=Math.max(1,page||1);entry.allPageCount=1;entry.allTotal=0;entry.allAlbums=[];entry.allPlaylists=[];entry.allLoading=true;entry.allBrowseEpoch++;
  entry.fetchAllPage();
 }
 function fetchAllPage(){
  var ep=entry.allBrowseEpoch,page=entry.allPage,mode=entry.allMode,pageSize=(mode==="playlists"?10:12),start=(page-1)*pageSize;
  if(mode==="playlists"){
   entry.lmsRpc("-",["playlists",start,pageSize,"tags:u"],function(ok,r){
    if(ep!==entry.allBrowseEpoch)return;
    entry.allLoading=false;if(!ok||!r)return;
    var total=typeof r.count==="number"?r.count:0;
    entry.allTotal=total;entry.allPageCount=Math.max(1,Math.ceil(total/pageSize));entry.allPlaylists=r.playlists_loop||[];entry.queuePlaylistCovers(entry.allPlaylists);
   });
   return;
  }
  var sort=mode==="recent"?"sort:changed":"sort:album";
  entry.lmsRpc("-",["albums",start,pageSize,sort,"tags:alyj"],function(ok,r){
   if(ep!==entry.allBrowseEpoch)return;
   entry.allLoading=false;if(!ok||!r)return;
   var total=typeof r.count==="number"?r.count:0;
   var capped=mode==="recent"?Math.min(total,200):total;
   entry.allTotal=capped;entry.allPageCount=Math.max(1,Math.ceil(capped/pageSize));entry.allAlbums=r.albums_loop||[];
  });
 }
 function allGoPage(p){
  p=Math.max(1,Math.min(entry.allPageCount||1,p));
  if(p===entry.allPage&&entry.allLoading)return;
  entry.allPage=p;entry.allLoading=true;entry.allBrowseEpoch++;
  if(entry.allMode==="playlists")entry.allPlaylists=[];else entry.allAlbums=[];
  entry.fetchAllPage();
 }
 function allPrev(){entry.allGoPage(entry.allPage-1);}
 function allNext(){entry.allGoPage(entry.allPage+1);}
 function allJump(d){entry.allGoPage(entry.allPage+d);}
 function openAlbum(id,title,artist,art){
  if(!id)return;
  if(entry.artistOpen){entry.albumReturn="artist";entry.artistOpen=false;}
  else if(entry.searchOpen)entry.albumReturn="search";
  else if(entry.allOpen)entry.albumReturn="all";
  else {entry.albumReturn="library";entry.libraryOpen=false;}
  entry.albumId=String(id);entry.albumTitle=title||"";entry.albumArtist=artist||"";entry.albumArtwork=art||"";entry.albumOpen=true;entry.albumTracks=[];entry.albumLoading=true;entry.albumEpoch++;
  var ep=entry.albumEpoch;
  entry.lmsRpc("-",["tracks",0,500,"album_id:"+id,"tags:galdJ","sort:tracknum"],function(ok,r){
   if(ep!==entry.albumEpoch)return;
   entry.albumLoading=false;
   var t=(ok&&r&&r.titles_loop)?r.titles_loop:[];
   entry.albumTracks=t;
   if(t.length){
    if(!entry.albumTitle)entry.albumTitle=t[0].album||"";
    if(!entry.albumArtist)entry.albumArtist=t[0].artist||"";
    if(!entry.albumArtwork)entry.albumArtwork=t[0].artwork_track_id||t[0].id||"";
   }
  });
 }
 function closeAlbum(){var ret=entry.albumReturn;entry.albumOpen=false;if(ret==="artist")entry.artistOpen=true;else if(ret==="search")entry.searchOpen=true;else if(ret==="all")entry.allOpen=true;else entry.libraryOpen=true;entry.albumReturn="";}
 function openSearch(){
  if(!entry.pageOpen)return;
  entry.allOpen=false;entry.playerOpen=false;entry.queueOpen=false;entry.albumOpen=false;entry.artistOpen=false;entry.libraryOpen=false;
  entry.searchOpen=true;entry.searchInputOpen=false;
 }
 function closeSearch(){entry.searchOpen=false;entry.searchInputOpen=false;entry.searchPinyin="";entry.libraryOpen=true;}
 function openSearchInput(){entry.searchInputOpen=true;entry.searchPinyin="";}
 function closeSearchInput(){entry.searchInputOpen=false;entry.searchPinyin="";}
 function searchSetMode(m){entry.searchMode=m;entry.runSearch(1);}
 function searchSetLang(lang){
  if(lang===entry.searchLang)return;
  if(entry.searchLang==="pinyin"&&entry.searchPinyin.length>0)entry.searchQuery=(entry.searchQuery+entry.searchPinyin).slice(0,64);
  entry.searchPinyin="";entry.searchLang=lang;
 }
 function searchKeyAppend(ch){
  if(ch===undefined||ch===null)return;
  ch=String(ch);
  if(entry.searchLang==="pinyin"){
   if(/^[a-zA-Z]$/.test(ch)){entry.searchPinyin=(entry.searchPinyin+ch.toLowerCase()).slice(-16);}
   else if(ch===" "){return;}
   else{entry.searchQuery=(entry.searchQuery+ch).slice(0,64);}
  }else{
   entry.searchQuery=(entry.searchQuery+ch).slice(0,64);
  }
 }
 function searchKeyBackspace(){
  if(entry.searchLang==="pinyin"&&entry.searchPinyin.length>0)entry.searchPinyin=entry.searchPinyin.slice(0,-1);
  else if(entry.searchQuery.length>0)entry.searchQuery=entry.searchQuery.slice(0,-1);
 }
 function searchKeyClear(){entry.searchQuery="";entry.searchPinyin="";}
 function searchKeyCandidate(ch){
  if(!ch)return;
  entry.searchQuery=(entry.searchQuery+ch).slice(0,64);entry.searchPinyin="";
 }
 function searchKeySubmit(){
  if(entry.searchQuery.replace(/^\s+|\s+$/g,"")==="")return;
  entry.searchInputOpen=false;entry.searchPinyin="";entry.runSearch(1);
 }
 function searchCycleLayout(){entry.searchLayout=(entry.searchLayout+1)%3;}
 function searchCycleCaps(){entry.searchCaps=!entry.searchCaps;}
 function searchGoPage(p){
  p=Math.max(1,Math.min(entry.searchPageCount||1,p));
  if(p===entry.searchPage&&entry.searchLoading)return;
  entry.searchPage=p;entry.runSearch(p);
 }
 function searchPrev(){entry.searchGoPage(entry.searchPage-1);}
 function searchNext(){entry.searchGoPage(entry.searchPage+1);}
 function searchJump(d){entry.searchGoPage(entry.searchPage+d);}
 function openPageJump(kind){
  if(kind==="all"&&!entry.allOpen)return;
  if(kind==="search"&&!entry.searchOpen)return;
  entry.pageJumpKind=kind;entry.pageJumpValue="";entry.pageJumpOpen=true;
 }
 function closePageJump(){entry.pageJumpOpen=false;entry.pageJumpValue="";}
 function pageJumpAppend(d){
  d=String(d||"");
  if(entry.pageJumpValue.length>=4)return;
  if(entry.pageJumpValue===""&&d==="0")return;
  entry.pageJumpValue+=d;
 }
 function pageJumpBackspace(){entry.pageJumpValue=entry.pageJumpValue.slice(0,-1);}
 function pageJumpClear(){entry.pageJumpValue="";}
 function pageJumpConfirm(){
  if(!entry.pageJumpOpen)return;
  var p=parseInt(entry.pageJumpValue,10);
  if(isNaN(p)||p<1)return;
  var kind=entry.pageJumpKind;
  entry.pageJumpOpen=false;entry.pageJumpValue="";
  if(kind==="all"){var m=Math.max(1,entry.allPageCount);entry.allGoPage(Math.min(p,m));}
  else{var m2=Math.max(1,entry.searchPageCount);entry.searchGoPage(Math.min(p,m2));}
 }
 function runSearch(page){
  var q=String(entry.searchQuery||"").replace(/^\s+|\s+$/g,"");
  page=Math.max(1,page||1);
  entry.searchPage=page;entry.searchInputOpen=false;entry.searchPinyin="";
  var ep=++entry.searchEpoch,mode=entry.searchMode,start=(page-1)*10;
  if(!q){entry.searchAlbums=[];entry.searchArtists=[];entry.searchTracks=[];entry.searchTotal=0;entry.searchPageCount=1;entry.searchLoading=false;return;}
  entry.searchLoading=true;
  entry.lmsRpc("-",mode==="albums"?["albums",start,10,"search:"+q,"tags:alyj"]:(mode==="artists"?["artists",start,10,"search:"+q]:["songs",start,10,"search:"+q,"tags:galdJ"]),function(ok,r){
   if(ep!==entry.searchEpoch)return;
   entry.searchLoading=false;
   var total=(ok&&r&&typeof r.count==="number")?r.count:0;
   entry.searchTotal=total;entry.searchPageCount=Math.max(1,Math.ceil(total/10));
   if(mode==="albums")entry.searchAlbums=(ok&&r&&r.albums_loop)?r.albums_loop:[];
   else if(mode==="artists")entry.searchArtists=(ok&&r&&r.artists_loop)?r.artists_loop:[];
   else entry.searchTracks=(ok&&r&&r.titles_loop)?r.titles_loop:[];
  });
 }
 function playTrackId(id){
  if(!id)return;
  if(entry.artistOpen){entry.playerReturnArtist=true;entry.artistOpen=false;}else entry.playerReturnArtist=false;
  entry.lmsRpc(entry.lmsMac,["playlistcontrol","cmd:load","track_id:"+id],function(ok){if(ok){entry.pendingPlayer=true;playerOpenTimer.restart();}});
 }
 function openArtist(id,name){
  if(!id)return;
  entry.artistId=String(id);entry.artistName=name||"";entry.artistAlbums=[];entry.artistTracks=[];entry.artistLoading=true;entry.artistOpen=true;entry.artistEpoch++;
  var ep=entry.artistEpoch;
  entry.lmsRpc("-",["albums",0,100,"artist_id:"+id,"tags:alyj"],function(ok,r){
   if(ep!==entry.artistEpoch)return;
   if(ok&&r&&r.albums_loop)entry.artistAlbums=r.albums_loop;
  });
  entry.lmsRpc("-",["songs",0,200,"artist_id:"+id,"tags:galdJ"],function(ok,r){
   if(ep!==entry.artistEpoch)return;
   entry.artistLoading=false;
   if(ok&&r&&r.titles_loop){entry.artistTracks=r.titles_loop;if(!entry.artistName&&r.titles_loop.length)entry.artistName=r.titles_loop[0].artist||"";}
  });
 }
 function closeArtist(){entry.artistOpen=false;}
 function playAlbumTrack(index){
  if(!entry.albumId)return;
  var id=entry.albumId;
  var target=(index>=0&&index<entry.albumTracks.length)?entry.albumTracks[index].id:"";
  entry.lmsRpc(entry.lmsMac,["playlistcontrol","cmd:load","album_id:"+id],function(ok){
   if(!ok)return;
   if(!target){entry.pendingPlayer=true;playerOpenTimer.restart();return;}
   entry.lmsRpc(entry.lmsMac,["status",0,500,"tags:galdJ"],function(ok2,r){
    var pos=-1;
    if(ok2&&r&&r.playlist_loop){
     for(var i=0;i<r.playlist_loop.length;i++){
      if(String(r.playlist_loop[i].id)===String(target)){pos=parseInt(r.playlist_loop[i]["playlist index"],10);break;}
     }
    }
    if(pos<0){entry.pendingPlayer=true;playerOpenTimer.restart();return;}
    entry.lmsRpc(entry.lmsMac,["playlist","index",String(pos)],function(ok3){if(ok3){entry.pendingPlayer=true;playerOpenTimer.restart();}});
   });
  });
 }
 function playAlbumId(id){
  if(!id)return;
  entry.lmsRpc(entry.lmsMac,["playlistcontrol","cmd:load","album_id:"+id],function(ok,r){if(ok){entry.pendingPlayer=true;playerOpenTimer.restart();}});
 }
 function playPlaylistId(id){
  if(!id)return;
  entry.lmsRpc(entry.lmsMac,["playlistcontrol","cmd:load","playlist_id:"+id],function(ok,r){if(ok){entry.pendingPlayer=true;playerOpenTimer.restart();}});
 }
 function playQueueIndex(index){
  entry.lmsRpc(entry.lmsMac,["playlist","index",String(index)],function(ok,r){if(ok){entry.pendingPlayer=true;playerOpenTimer.restart();}});
 }
 function togglePlay(){
  var old=entry.lmsMode;
  var cmd=old==="play"?["pause","1"]:(old==="pause"?["pause","0"]:["play"]);
  var epoch=++entry.lmsModeEpoch;
  entry.lmsMode=old==="play"?"pause":"play";
  entry.lmsModePending=true;
  entry.lmsModeGuardUntil=Date.now()+1200;
  entry.lmsRpc(entry.lmsMac,cmd,function(ok){
   if(epoch!==entry.lmsModeEpoch)return;
   entry.lmsModePending=false;
   if(!ok){entry.lmsModeEpoch++;entry.lmsMode=old;entry.lmsModeGuardUntil=0;entry.pollUiStatus();return;}
   entry.pollUiStatus();
  });
 }
 function nextTrack(){entry.lmsRpc(entry.lmsMac,["playlist","index","+1"],function(){});}
 function prevTrack(){entry.lmsRpc(entry.lmsMac,["playlist","index","-1"],function(){});}
 function toggleCoverLyrics(){entry.lyricsOnCover=!entry.lyricsOnCover;entry.refreshPaint();}
 function modeLabel(){if(entry.lmsRepeat===2||entry.lmsRepeat===1)return "循环";if(entry.lmsShuffle>0)return "随机";return "顺序";}
 function setPlayMode(mode){
  var sh=0,rep=0;
  if(mode==="random")sh=1;else if(mode==="loop")rep=2;
  entry.lmsRpc(entry.lmsMac,["playlist","shuffle",String(sh)],function(){});
  entry.lmsRpc(entry.lmsMac,["playlist","repeat",String(rep)],function(){});
 }
 function cycleMode(){var m=entry.modeLabel();entry.setPlayMode(m==="顺序"?"random":(m==="随机"?"loop":"order"));}
 function seekTo(sec){if(entry.lmsDuration<=0)return;sec=Math.max(0,Math.min(entry.lmsDuration,sec));entry.lmsTime=sec;entry.lmsRpc(entry.lmsMac,["time",String(Math.round(sec))],function(){});}
 function setSeekFromX(x,w){if(entry.lmsDuration>0)entry.seekPreview=Math.max(0,Math.min(1,x/w));}
 function commitSeek(){entry.seekDragging=false;entry.seekTo(entry.seekPreview*entry.lmsDuration);}
 function closePlayer(){entry.queueOpen=false;entry.playerOpen=false;entry.libraryOpen=true;if(entry.playerReturnArtist){entry.artistOpen=true;entry.playerReturnArtist=false;}}
 function closeQueue(){entry.queueOpen=false;entry.playerOpen=true;}
 function closeAll(){entry.allOpen=false;entry.libraryOpen=true;entry.pollUiStatus();}
 function pollUiStatus(){
  if(!entry.pageOpen||!entry.uiOpen()||entry.uiStatusBusy)return;
  entry.uiStatusBusy=true;
  var modeEpoch=entry.lmsModeEpoch;
  var useQueue=entry.queueOpen;
  if(useQueue){var nowQ=Date.now();if(entry.queuePollAt&&nowQ-entry.queuePollAt<3000)useQueue=false;else entry.queuePollAt=nowQ;}
  var cmd=useQueue?["status",0,100,"tags:galdJroTI"]:["status","-",1,"tags:galdJroTI"];
  entry.lmsRpc(entry.lmsMac,cmd,function(ok,r){
   entry.uiStatusBusy=false;
   if(!ok||!r)return;
   var prevTrack=entry.lmsTrackId,prevIndex=entry.lmsCurIndex;
   if(modeEpoch===entry.lmsModeEpoch&&!entry.lmsModePending&&Date.now()>=entry.lmsModeGuardUntil)entry.lmsMode=r.mode||"stop";
   entry.lmsShuffle=parseInt(r["playlist shuffle"]||0,10)||0;
   entry.lmsRepeat=parseInt(r["playlist repeat"]||0,10)||0;
   entry.lmsDuration=parseFloat(r.duration||0);
   var cur=parseInt(r.playlist_cur_index,10);if(isNaN(cur))cur=-1;entry.lmsCurIndex=cur;
   var q=r.playlist_loop||[],item=null,i;
   if(useQueue){entry.lmsQueue=q;for(i=0;i<q.length;i++){if(parseInt(q[i]["playlist index"],10)===cur){item=q[i];break;}}}
   else if(q.length)item=q[0];
   if(item){
    entry.lmsTitle=item.title||"";entry.lmsArtist=item.artist||"";entry.lmsAlbum=item.album||"";entry.lmsArtwork=item.artwork_track_id||"";entry.lmsTrackId=item.id||-1;
    var sr=parseFloat(item.samplerate||"")||0,sb=parseFloat(item.samplesize||"")||0;
    var rawFormat=String(item.type||"").toLowerCase(),isDsd=(rawFormat==="dsf"||rawFormat==="dff"||rawFormat==="dsd");
    entry.lmsFormat=entry.audioFormatLabel(rawFormat);entry.lmsSampleRate=entry.audioSampleRateLabel(sr);entry.lmsSampleSize=entry.audioSampleSizeLabel(sb);entry.lmsBitrate=isDsd?"":entry.audioBitrateLabel(item.bitrate||"");entry.lmsHiRes=isDsd||(sr>=44100&&sb>=24);entry.lmsAudioBadge=entry.audioBadgeText();
   }else{entry.lmsFormat="";entry.lmsSampleRate="";entry.lmsSampleSize="";entry.lmsBitrate="";entry.lmsHiRes=false;entry.lmsAudioBadge="";}
   var t=parseFloat(r.time||0);
   var trackChanged=(String(prevTrack)!==String(entry.lmsTrackId))||prevIndex!==cur;
   if(r.mode!=="play"||entry.lmsMode!=="play"||trackChanged||Math.abs(t-entry.lmsTime)>2.0)entry.lmsTime=t;
   if(entry.playerOpen&&entry.lmsTrackId>0&&String(entry.lmsTrackId)!==String(entry.lyricsTrackId))entry.fetchLyrics(entry.lmsTrackId);
   if(entry.lyricsSynced)entry.updateLyricsIndex();
  });
 }
 function fetchLyrics(id){
  if(!id||String(id)===String(entry.lyricsTrackId))return;
  entry.lyricsTrackId=String(id);entry.lyricsState="loading";entry.lyricsMessage="歌词加载中…";entry.lyricsLines=[];entry.lyricsSynced=false;entry.lyricsIndex=-1;
  entry.lmsRpc(entry.lmsMac,["musicartistinfo","lyrics","track_id:"+id,"timestamps:1"],function(ok,r){
   if(String(entry.lyricsTrackId)!==String(id))return;
   if(!ok||!r||!r.lyrics){entry.lyricsState="none";entry.lyricsMessage="暂无歌词";entry.lyricsLines=[];return;}
   entry.parseLyrics(String(r.lyrics));
  });
 }
 function parseLyrics(text){
  var raw=String(text||"").replace(/\r\n/g,"\n").replace(/\r/g,"\n"),lines=raw.split("\n"),timed=[],plain=[],i;
  for(i=0;i<lines.length;i++){
   var line=lines[i].replace(/^\s+|\s+$/g,"");
   if(!line)continue;
   if(/^\[(ti|ar|al|by|offset|re|ve|length):/i.test(line))continue;
   var rest=line,stamps=[],m;
   while((m=/^\[(\d{1,2}):(\d{1,2})(?:[.:](\d{1,3}))?\]\s*/.exec(rest))){
    var t=parseInt(m[1],10)*60+parseInt(m[2],10);
    if(m[3]){var frac=m[3];if(frac.length===1)t+=parseInt(frac,10)/10;else if(frac.length===2)t+=parseInt(frac,10)/100;else t+=parseInt(frac,10)/1000;}
    stamps.push(t);rest=rest.substring(m[0].length);
   }
   if(stamps.length){var txt=rest.replace(/^\s+|\s+$/g,"");if(txt)for(var j=0;j<stamps.length;j++)timed.push({t:stamps[j],text:txt});}
   else plain.push({t:-1,text:line});
  }
  if(timed.length){timed.sort(function(a,b){return a.t-b.t;});entry.lyricsLines=timed;entry.lyricsSynced=true;entry.lyricsState="ok";entry.lyricsMessage="";}
  else if(plain.length){entry.lyricsLines=plain;entry.lyricsSynced=false;entry.lyricsState="ok";entry.lyricsMessage="";}
  else {entry.lyricsLines=[];entry.lyricsSynced=false;entry.lyricsState="none";entry.lyricsMessage="暂无歌词";}
 }
 function updateLyricsIndex(){
  if(!entry.lyricsSynced||entry.lyricsLines.length===0){entry.lyricsIndex=-1;return;}
  var idx=-1,t=entry.lmsTime+0.2;
  for(var i=0;i<entry.lyricsLines.length;i++){var lt=entry.lyricsLines[i].t;if(lt>=0&&lt<=t)idx=i;else if(lt>t)break;}
  entry.lyricsIndex=idx;
 }
 function sendVolume(){
  var v=entry.volumePending;if(v<0)return;entry.volumePending=-1;
  entry.fxSet("http://127.0.0.1:18756/lms-volume?value="+Math.round(v));
 }
 function setVolumeValue(v){
  v=Math.max(0,Math.min(120,Math.round(v)));entry.lmsVolume=v;entry.volumePending=v;volumeSendTimer.restart();
 }
 function setVolumeFromX(x,w){if(w>0)entry.setVolumeValue(x/w*120);}
 function volumeRelease(){entry.volumeDragging=false;if(entry.volumePending>=0){volumeSendTimer.stop();entry.sendVolume();}}
 function readStatus(){
  if(!entry.pageOpen)return;
  var xhr=new XMLHttpRequest(),epoch=requestEpoch;
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4||epoch!==requestEpoch||!entry.pageOpen)return;
   if(xhr.status!==200&&xhr.status!==0)return;
   var lines=String(xhr.responseText||"").split(/\r?\n/),values={};
   for(var i=0;i<lines.length;i++){var p=lines[i].indexOf("=");if(p>0)values[lines[i].substring(0,p)]=lines[i].substring(p+1);}
   if(values.state){entry.statusState=values.state;entry.statusDetail=values.detail||"";entry.statusServer=values.server||"";}
   if(values.battery!==undefined&&values.battery!==""){
    var b=parseInt(values.battery,10);
    if(isFinite(b)){var nowB=Date.now();if(entry.lmsBattery<0||b!==entry.lmsBatteryRaw||nowB-entry.lmsBatteryAt>=10000){entry.lmsBatteryRaw=b;entry.applyBattery(b,nowB);}}
   }
   if(values.screen!==undefined&&values.screen!==""){
    var on=values.screen!=="0";
    if(!entry.screenKnown){entry.screenKnown=true;entry.screenOn=on;if(!on)entry.screenSleep();}
    else if(on!==entry.screenOn){entry.screenOn=on;if(on)entry.screenWake();else entry.screenSleep();}
    if(!on)entry.screenIdleTick();
   }
  };
  xhr.open("GET","file:///tmp/lms-player.status");xhr.send();
 }
 function openPage(){
  if(entry.pageOpen||!entry.rootItem)return;
  entry.resetWifiPanel();entry.fxPageOpen=false;entry.bandwidthPageOpen=false;
  entry.pageOpen=true;entry.requestEpoch++;entry.key="";entry.wifiText="正在连接 WiFi…";entry.bandwidthLoad();
  entry.wifiUp=false;entry.wifiWanted=false;entry.wifiPending=false;
  entry.statusState="waiting";entry.statusDetail="";entry.statusServer="";
  entry.fxReachable=false;entry.fxProbed=false;entry.fxEnabled=false;entry.fxDirect=false;entry.fxDn=false;entry.fxEq=false;entry.fxDc=false;entry.fxVinyl=false;
  entry.fxEqBands=[0,0,0,0,0,0,0,0,0,0];
  entry.libraryOpen=false;entry.allOpen=false;entry.playerOpen=false;entry.queueOpen=false;entry.albumOpen=false;entry.allMode="albums";entry.albumId="";entry.albumTitle="";entry.albumArtist="";entry.albumArtwork="";entry.albumTracks=[];entry.albumLoading=false;entry.allPage=1;entry.allPageCount=1;entry.allTotal=0;entry.albumReturn="";entry.playerReturnArtist=false;entry.searchOpen=false;entry.searchInputOpen=false;entry.searchQuery="";entry.searchAlbums=[];entry.searchArtists=[];entry.searchTracks=[];entry.searchTotal=0;entry.searchPage=1;entry.searchPageCount=1;entry.searchLoading=false;entry.searchPinyin="";entry.artistOpen=false;entry.artistId="";entry.artistName="";entry.artistAlbums=[];entry.artistTracks=[];entry.artistLoading=false;
  entry.lmsQueue=[];entry.lmsTitle="";entry.lmsArtist="";entry.lmsAlbum="";entry.lmsArtwork="";entry.lmsTrackId=-1;entry.lmsFormat="";entry.lmsSampleRate="";entry.lmsSampleSize="";entry.lmsBitrate="";entry.lmsAudioBadge="";entry.lmsHiRes=false;
  entry.lyricsLines=[];entry.lyricsSynced=false;entry.lyricsIndex=-1;entry.lyricsState="idle";entry.lyricsMessage="";entry.lyricsTrackId="";entry.lyricsOnCover=false;entry.pageJumpOpen=false;entry.pageJumpValue="";
  entry.lmsVolumeReachable=false;entry.volumeDragging=false;entry.volumePending=-1;entry.seekDragging=false;entry.seekPreview=0;
  entry.lmsBattery=-1;entry.lmsBatteryAt=0;entry.lmsBatteryRaw=-1;entry.screenOn=true;entry.screenKnown=false;entry.wifiIdleOff=false;entry.wifiIdleSince=0;entry.queuePollAt=0;entry.lmsModePending=false;entry.lmsModeGuardUntil=0;
  entry.page=pageComponent.createObject(entry.rootItem,{});
  if(!entry.page){entry.pageOpen=false;return;}
  entry.readKey();entry.readFx();
 }
 function closePage(){
  if(!entry.pageOpen)return;
  if(entry.statusState==="playing"||entry.statusState==="paused")entry.lmsRpc(entry.lmsMac,["stop"],function(){});
  entry.wifiOff();
  entry.closeWifiPage();entry.fxPageOpen=false;entry.bandwidthPageOpen=false;entry.libraryOpen=false;entry.allOpen=false;entry.playerOpen=false;entry.queueOpen=false;entry.albumOpen=false;entry.albumReturn="";entry.playerReturnArtist=false;entry.searchOpen=false;entry.searchInputOpen=false;entry.artistOpen=false;entry.volumeDragging=false;entry.volumePending=-1;entry.seekDragging=false;entry.pageJumpOpen=false;entry.pageJumpValue="";
  entry.pageOpen=false;entry.requestEpoch++;entry.wifiPending=false;entry.screenOn=true;entry.screenKnown=false;entry.wifiIdleOff=false;entry.wifiIdleSince=0;entry.queuePollAt=0;
  if(entry.page){entry.page.destroy();entry.page=null;}
 }
 function uninstall(){entry.closePage();}
 Component.onCompleted:entry.ztRefresh()
 Component.onDestruction:uninstall()
 Timer {interval:1500;repeat:true;running:!entry.homeItem||(entry.homeItem.visible&&entry.nativeApp&&!entry.nativeApp.visible);onTriggered:entry.refresh()}
 Timer {interval:1000;repeat:true;running:entry.pageOpen;triggeredOnStart:true;onTriggered:entry.readStatus()}
 Timer {interval:1000;repeat:true;running:entry.pageOpen&&entry.screenOn;onTriggered:entry.readFx()}
 Timer {interval:(entry.statusState==="playing")?1000:(entry.uiOpen()?2000:3000);repeat:true;running:entry.pageOpen&&entry.screenOn;onTriggered:{if(entry.uiOpen())entry.pollUiStatus();entry.refreshPaint();}}
 Timer {interval:(entry.wifiPageOpen||entry.wifiConnectBusy||entry.wifiConnectWaiting||!entry.wifiUp)?2000:10000;repeat:true;running:entry.pageOpen&&entry.screenOn&&entry.key!=="";onTriggered:entry.refreshWifi()}
 Timer {interval:700;repeat:true;running:entry.wifiPageOpen&&entry.wifiScanning&&entry.screenOn;onTriggered:entry.pollWifiScan()}
 Timer {interval:700;repeat:true;running:entry.wifiPageOpen&&entry.wifiConnectBusy&&entry.wifiConnectWaiting&&entry.screenOn;onTriggered:entry.pollWifiConnect()}
 Timer {interval:250;repeat:true;running:entry.playerOpen&&entry.lmsMode==="play"&&entry.lmsDuration>0&&!entry.seekDragging&&entry.screenOn;onTriggered:{if(entry.lmsTime<entry.lmsDuration)entry.lmsTime=Math.min(entry.lmsDuration,entry.lmsTime+0.25);entry.updateLyricsIndex();}}
 Timer {id:volumeSendTimer;interval:120;repeat:false;onTriggered:entry.sendVolume()}
 Timer {id:ztRefreshDelay;interval:2500;repeat:false;onTriggered:entry.ztRefresh()}
 Timer {id:playlistArtRetryTimer;interval:2000;repeat:false;onTriggered:{entry.playlistArtPaused=false;entry.pumpPlaylistArt();}}
 Timer {id:playerOpenTimer;interval:300;repeat:false;onTriggered:{if(entry.pendingPlayer){entry.pendingPlayer=false;entry.libraryOpen=false;entry.playerOpen=true;entry.queueOpen=false;if(!entry.albumOpen)entry.allOpen=false;entry.pollUiStatus();}}}
 Timer {interval:2500;repeat:true;running:entry.pageOpen&&entry.libraryOpen&&entry.randomAlbums.length===0&&entry.screenOn;onTriggered:{if(entry.wifiUp&&!entry.libraryLoading)entry.fetchLibrary();}}
 Item {x:12;y:(entry.height-height)/2;width:64;height:64;scale:Math.min(1,Math.max(0,(entry.height-4)/64))
  Rectangle {anchors.fill:parent;radius:32;color:"#000000";border.color:"#83dfc6";border.width:2;antialiasing:true}
  Text {anchors.centerIn:parent;text:"LMS";color:"#83dfc6";font.pixelSize:20;font.bold:true;font.letterSpacing:1}
 }
 Text {x:84;width:Math.max(0,entry.width-96);anchors.verticalCenter:parent.verticalCenter;text:"LMS";color:"#eeeeee";font.pixelSize:24;elide:Text.ElideRight}
 Item {parent:entry.scrollingPager?entry.scrollingPager.contentItem:null;width:entry.width;height:entry.height;x:entry.x+entry.width;y:entry.y;z:99
  visible:entry.visible&&entry.libraryPager&&entry.librarySlot>=0&&entry.libraryPager.columnCount>1&&(entry.librarySlot%entry.libraryPager.columnCount)+1<entry.libraryPager.columnCount&&Math.floor((entry.librarySlot+1)/entry.libraryPager.iconCountPerPage)===Math.floor(entry.librarySlot/entry.libraryPager.iconCountPerPage)
  Rectangle {x:12;y:(parent.height-64)/2;width:64;height:64;radius:32;color:"#000000";border.width:2;antialiasing:true
   border.color:(entry.ztRunning||entry.ztBusy)?"#83dfc6":"#8b96a3"
   Text {anchors.centerIn:parent;text:entry.ztBusy?"…":"ZT";color:(entry.ztRunning||entry.ztBusy)?"#83dfc6":"#8b96a3";font.pixelSize:20;font.bold:true}
  }
  Text {x:84;y:19;width:Math.max(0,parent.width-96);text:"ZeroTier";color:(entry.ztRunning||entry.ztBusy)?"#eeeeee":"#9aa5b1";font.pixelSize:23;elide:Text.ElideRight}
  Text {x:84;y:52;width:Math.max(0,parent.width-96);text:entry.ztBusy?"处理中…":(entry.ztRunning?(entry.ztIp?entry.ztIp:(entry.ztNetStatus==="REQUESTING_CONFIGURATION"?"获取配置中":(entry.ztNetStatus==="ACCESS_DENIED"?"等待授权":(entry.ztOnline?"已连接":"已开启")))):(entry.ztError?"控制服务不可用":"已关闭"));color:(entry.ztRunning||entry.ztBusy)?"#83dfc6":"#a3acb8";font.pixelSize:13;elide:Text.ElideRight}
  MouseArea {anchors.fill:parent;enabled:!entry.ztBusy;onClicked:entry.ztToggle()}
 }
 MouseArea {id:hit;objectName:"SonyLmsHit";anchors.fill:parent;enabled:!entry.pageOpen;onClicked:entry.openPage()}
 function paintGlyph(canvas){
  if(!canvas||!canvas.available||!canvas.visible||!entry.pageOpen)return;
  var c=canvas.getContext("2d");if(!c)return;
  var w=canvas.width,h=canvas.height;if(w<=0||h<=0)return;
  var ink=canvas.ink||"#eaeef3",name=canvas.name||"play";
  c.reset();c.clearRect(0,0,w,h);
  c.strokeStyle=ink;c.fillStyle=ink;c.lineWidth=2;c.lineCap="round";c.lineJoin="round";
  c.save();c.translate(w/2,h/2);c.scale(Math.min(w,h)/32,Math.min(w,h)/32);
  if(name==="play"){c.beginPath();c.moveTo(-5,-10);c.lineTo(10,0);c.lineTo(-5,10);c.closePath();c.fill();}
  else if(name==="pause"){c.fillRect(-8,-9,5,18);c.fillRect(3,-9,5,18);}
  else if(name==="next"||name==="previous"){if(name==="previous")c.scale(-1,1);c.beginPath();c.moveTo(-9,-9);c.lineTo(4,0);c.lineTo(-9,9);c.closePath();c.fill();c.fillRect(6,-9,3,18);}
  c.restore();
 }
 Component {id:lmsGlyph
  Canvas {id:lmsGlyphCanvas
   property string name: parent&&parent.symbol?parent.symbol:"play"
   property color ink: parent&&parent.ink?parent.ink:"#eaeef3"
   onNameChanged:requestPaint()
   onInkChanged:requestPaint()
   onVisibleChanged:if(visible)requestPaint()
   onWidthChanged:requestPaint()
   onHeightChanged:requestPaint()
   onPaint:entry.paintGlyph(lmsGlyphCanvas)
  }
 }
 Component {id:pageComponent
  Rectangle {
   objectName:"SonyLmsPage";anchors.fill:parent;z:100000;color:"#101418"
   MouseArea {anchors.fill:parent}
   Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
    Text {x:24;y:27;text:"LMS";color:"#83dfc6";font.pixelSize:30;font.bold:true}
    Text {x:24;y:66;text:"WALKMAN · ZX300 · SlimProto";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
    Rectangle {objectName:"LmsClose";x:parent.width-106;y:40;width:82;height:56;radius:28;color:closeHit.pressed?"#34424f":"#222b34"
     Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
     MouseArea {id:closeHit;anchors.fill:parent;onClicked:entry.closePage()}
    }
   }
   Text {objectName:"LmsState";x:24;y:128;width:parent.width-48;text:entry.statusLabel;color:"#eaeef3";font.pixelSize:26;font.bold:true;elide:Text.ElideRight}
   Text {objectName:"LmsDetail";x:24;y:168;width:parent.width-48;text:entry.statusDetail||"等待 ZX300A-LMS 注册";color:"#a3acb8";font.pixelSize:17;wrapMode:Text.Wrap}
   Rectangle {objectName:"LmsMusicCard";x:24;y:218;width:parent.width-48;height:112;radius:16;color:musicHit.pressed?"#1e242b":"#171b20";border.width:1;border.color:"#28313a"
    Text {x:18;y:10;width:parent.width-130;text:"音乐";color:"#83dfc6";font.pixelSize:16;font.letterSpacing:1}
    Text {x:18;y:34;width:parent.width-130;text:"ZX300A-LMS";color:"#eaeef3";font.pixelSize:23;font.bold:true}
    Text {x:18;y:66;width:parent.width-130;text:"随机专辑 · 最近更新 · 播放列表 · 专辑";color:"#a3acb8";font.pixelSize:12;elide:Text.ElideRight}
    Text {x:18;y:86;width:parent.width-130;text:"服务器  "+(entry.statusServer||"192.168.1.186:3483");color:"#a3acb8";font.pixelSize:12;elide:Text.ElideRight}
    Rectangle {x:parent.width-104;y:22;width:86;height:38;radius:19;color:"#222b34"
     Text {anchors.centerIn:parent;text:"打开";color:"#eaeef3";font.pixelSize:17}
    }
    MouseArea {id:musicHit;anchors.fill:parent;onClicked:entry.openLibrary()}
   }
   Rectangle {objectName:"LmsVolumeRow";x:24;y:344;width:parent.width-48;height:52;radius:16;color:"#171b20";opacity:entry.lmsVolumeReachable?1:0.55
    Text {x:18;y:16;text:"音量";color:"#eaeef3";font.pixelSize:16;font.letterSpacing:1}
    Rectangle {x:78;y:20;width:270;height:12;radius:6;color:"#28313a"
     Rectangle {width:parent.width*Math.max(0,Math.min(1,entry.lmsVolume/120));height:parent.height;radius:6;color:"#83dfc6"}
     MouseArea {anchors.fill:parent;enabled:entry.lmsVolumeReachable;onPressed:{entry.volumeDragging=true;entry.setVolumeFromX(mouse.x,parent.width);}onPositionChanged:{if(pressed)entry.setVolumeFromX(mouse.x,parent.width);}onReleased:entry.volumeRelease()}
    }
    Text {x:parent.width-64;y:14;width:50;horizontalAlignment:Text.AlignRight;text:entry.lmsVolumeReachable?Math.round(entry.lmsVolume):"--";color:entry.lmsVolumeReachable?"#83dfc6":"#a3acb8";font.pixelSize:16}
   }
   Text {x:24;y:410;text:"设置";color:"#83dfc6";font.pixelSize:16;font.letterSpacing:1}
   Rectangle {objectName:"LmsFxRow";x:24;y:436;width:parent.width-48;height:86;radius:16;color:fxRowHit.pressed?"#1e242b":"#171b20";border.width:1;border.color:"#28313a"
    Text {x:18;y:10;text:"音效";color:"#eaeef3";font.pixelSize:24;font.bold:true}
    Text {x:18;y:42;width:parent.width-130;text:entry.fxSummary();color:entry.fxReachable?"#83dfc6":"#a3acb8";font.pixelSize:15;elide:Text.ElideRight}
    Text {x:18;y:63;width:parent.width-130;text:"Sony 原生音效 · 与主系统、网易云分开保存";color:"#a3acb8";font.pixelSize:12;elide:Text.ElideRight}
    Rectangle {x:parent.width-104;y:24;width:86;height:38;radius:19;color:"#222b34"
     Text {anchors.centerIn:parent;text:"打开";color:"#eaeef3";font.pixelSize:17}
    }
    MouseArea {id:fxRowHit;anchors.fill:parent;onClicked:{entry.fxPageOpen=true;entry.readFx();}}
   }
   Rectangle {objectName:"LmsWifiBar";x:24;y:536;width:parent.width-48;height:58;radius:16;color:"#171b20"
    Text {objectName:"LmsWifiText";x:14;anchors.verticalCenter:parent.verticalCenter;width:parent.width-204;text:entry.wifiText;color:entry.wifiUp?"#83dfc6":"#c8c4d0";font.pixelSize:17;elide:Text.ElideRight}
    Rectangle {objectName:"LmsWifiChoose";x:parent.width-188;y:12;width:78;height:34;radius:17;color:wifiChooseHit.pressed?"#34424f":"#222b34"
     Text {anchors.centerIn:parent;text:"选择";color:"#eaeef3";font.pixelSize:16}
     MouseArea {id:wifiChooseHit;anchors.fill:parent;enabled:entry.key!==""&&entry.pageOpen;onClicked:entry.openWifiPage()}
    }
    Rectangle {objectName:"LmsWifiToggle";x:parent.width-98;y:12;width:86;height:34;radius:17;color:wifiHit.pressed?"#34424f":"#222b34"
     Text {anchors.centerIn:parent;text:entry.wifiUp?"断开":(entry.wifiWanted?"取消":"连接");color:"#eaeef3";font.pixelSize:16}
     MouseArea {id:wifiHit;anchors.fill:parent;enabled:!entry.wifiPending&&entry.key!==""&&entry.pageOpen;onClicked:entry.toggleWifi()}
    }
   }
   Rectangle {objectName:"LmsBandwidthRow";x:24;y:604;width:parent.width-48;height:70;radius:16;color:bwRowHit.pressed?"#1e242b":"#171b20";border.width:1;border.color:"#28313a"
    Text {x:18;y:8;text:"带宽优化";color:"#eaeef3";font.pixelSize:23;font.bold:true}
    Text {x:18;y:38;width:parent.width-130;text:entry.bandwidthRate<384000?"采样率上限 "+entry.bandwidthLabel(entry.bandwidthRate):"关闭（原生 384 kHz）";color:entry.bandwidthRate<384000?"#83dfc6":"#a3acb8";font.pixelSize:14;elide:Text.ElideRight}
    Rectangle {x:parent.width-104;y:17;width:86;height:36;radius:18;color:"#222b34"
     Text {anchors.centerIn:parent;text:"打开";color:"#eaeef3";font.pixelSize:16}
    }
    MouseArea {id:bwRowHit;anchors.fill:parent;onClicked:entry.openBandwidthPage()}
   }
   Text {x:24;y:686;width:parent.width-48;color:"#a3acb8";font.pixelSize:14;lineHeight:1.3;wrapMode:Text.Wrap
    text:"进入本页按需连接 WiFi，离开断开；开机不自动联网。\n带宽优化只限制采样率，不转换 DSD/格式。"
   }
   Text {x:24;y:parent.height-54;width:parent.width-48;text:"LMS · SLIMPROTO";color:"#83dfc6";font.pixelSize:15;font.letterSpacing:2;horizontalAlignment:Text.AlignRight}

   // ---- Sony native effects page (single scroll, LMS-only profile) ----
   Rectangle {objectName:"LmsEffectsPage";anchors.fill:parent;visible:entry.fxPageOpen;z:20;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:"音效";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:"LMS · SONY NATIVE FX";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsFxBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:fxBackHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
      MouseArea {id:fxBackHit;anchors.fill:parent;onClicked:entry.fxPageOpen=false}
     }
    }
    Flickable {objectName:"LmsEffectsScroll";x:24;y:116;width:432;height:parent.height-116;contentWidth:432;contentHeight:fxColumn.height+20;clip:true;boundsBehavior:Flickable.StopAtBounds;flickDeceleration:2000
     Column {id:fxColumn;width:432;spacing:8
      Text {width:432;height:18;font.pixelSize:14;color:"#83dfc6";text:"Walkman DSEE"}
      Rectangle {width:432;height:128;radius:16;color:"#171b20";border.width:1;border.color:"#28313a"
       Text {x:18;y:14;font.pixelSize:21;color:"#eaeef3";text:"DSEE HX"}
       Text {x:18;y:46;width:300;font.pixelSize:15;color:"#a3acb8";text:entry.fxReachable?(entry.fxEnabled?("当前 DSEE HX "+entry.dseeTypeName(entry.fxDseeMode)):"DSEE HX 已关闭"):"音效服务未就绪";elide:Text.ElideRight}
       Text {x:18;y:74;width:300;font.pixelSize:13;color:"#a3acb8";text:"与 Walkman 主系统音效分开保存";elide:Text.ElideRight}
       Text {x:18;y:100;width:300;font.pixelSize:14;color:"#83dfc6";text:"类型："+entry.dseeTypeName(entry.fxDseeMode)+" >";elide:Text.ElideRight}
       MouseArea {x:18;y:97;width:300;height:26;preventStealing:true;onClicked:entry.cycleDseeType()}
       Rectangle {x:344;y:34;width:52;height:30;radius:15;color:entry.fxEnabled?"#83dfc6":"#33414d";border.width:1;border.color:"#33414d"
        Rectangle {x:entry.fxEnabled?25:3;y:3;width:24;height:24;radius:12;color:"#ffffff"}
        MouseArea {anchors.fill:parent;preventStealing:true;onClicked:entry.setDsee(!entry.fxEnabled)}
       }
      }
      Text {width:432;height:18;font.pixelSize:14;color:"#83dfc6";text:"直接源"}
      Rectangle {width:432;height:92;radius:16;color:"#171b20";border.width:1;border.color:"#28313a"
       Text {x:18;y:14;width:300;font.pixelSize:21;color:"#eaeef3";text:"直接源"}
       Text {x:18;y:44;width:300;font.pixelSize:14;color:"#a3acb8";text:"绕过全部 DSP 与音效（Source Direct）";elide:Text.ElideRight}
       Rectangle {x:344;y:30;width:52;height:30;radius:15;color:entry.fxDirect?"#83dfc6":"#33414d";border.width:1;border.color:"#33414d"
        Rectangle {x:entry.fxDirect?25:3;y:3;width:24;height:24;radius:12;color:"#ffffff"}
        MouseArea {anchors.fill:parent;preventStealing:true;onClicked:entry.setDirect(!entry.fxDirect)}
       }
      }
      Text {width:432;height:18;font.pixelSize:14;color:"#83dfc6";text:"Sony 原生音效"}
      Rectangle {width:432;height:132;radius:16;color:"#171b20";border.width:1;border.color:"#28313a"
       Text {x:18;y:8;width:300;font.pixelSize:20;color:"#eaeef3";text:"动态音量均衡器"}
       Text {x:18;y:36;width:300;font.pixelSize:14;color:"#a3acb8";text:"音量均衡（Dynamic Normalizer）"}
       Rectangle {x:344;y:17;width:52;height:30;radius:15;color:entry.fxDn?"#83dfc6":"#33414d";border.width:1;border.color:"#33414d"
        Rectangle {x:entry.fxDn?25:3;y:3;width:24;height:24;radius:12;color:"#ffffff"}
        MouseArea {anchors.fill:parent;preventStealing:true;onClicked:entry.setFx(!entry.fxDn,entry.fxEq,entry.fxDc,entry.fxVinyl)}
       }
       Rectangle {x:18;y:64;width:396;height:1;color:"#28313a"}
       Text {x:18;y:72;width:300;font.pixelSize:20;color:"#eaeef3";text:"均衡器"}
       Text {x:18;y:100;width:300;font.pixelSize:14;color:"#a3acb8";text:"均衡器（下方增益可调）"}
       Rectangle {x:344;y:81;width:52;height:30;radius:15;color:entry.fxEq?"#83dfc6":"#33414d";border.width:1;border.color:"#33414d"
        Rectangle {x:entry.fxEq?25:3;y:3;width:24;height:24;radius:12;color:"#ffffff"}
        MouseArea {anchors.fill:parent;preventStealing:true;onClicked:entry.setFx(entry.fxDn,!entry.fxEq,entry.fxDc,entry.fxVinyl)}
       }
      }
      Text {width:432;height:18;font.pixelSize:14;color:"#83dfc6";text:"均衡器增益"}
      Rectangle {width:432;height:144;radius:16;color:"#171b20";border.width:1;border.color:"#28313a"
       Text {x:18;y:8;width:396;font.pixelSize:13;color:"#a3acb8";text:"-10 ~ +10 dB · 实时生效"}
       Repeater {model:10
        Item {x:12+index*40;y:32;width:36;height:108
         Text {anchors.horizontalCenter:parent.horizontalCenter;y:0;font.pixelSize:11;color:"#a3acb8";text:entry.eqFreqName(index)}
         Text {anchors.horizontalCenter:parent.horizontalCenter;y:20;font.pixelSize:13;color:"#eaeef3";text:(entry.eqBandValue(index)>0?"+":"")+entry.eqBandValue(index)}
         Rectangle {x:6;y:46;width:24;height:24;radius:6;color:"#28313a"
          Text {anchors.centerIn:parent;font.pixelSize:17;color:"#eaeef3";text:"+"}
          MouseArea {anchors.fill:parent;preventStealing:true;onClicked:entry.setEqBand(index,entry.eqBandValue(index)+1)}
         }
         Rectangle {x:6;y:78;width:24;height:24;radius:6;color:"#28313a"
          Text {anchors.centerIn:parent;font.pixelSize:17;color:"#eaeef3";text:"-"}
          MouseArea {anchors.fill:parent;preventStealing:true;onClicked:entry.setEqBand(index,entry.eqBandValue(index)-1)}
         }
        }
       }
      }
      Text {width:432;height:18;font.pixelSize:14;color:"#83dfc6";text:"其他 Sony 滤镜"}
      Rectangle {width:432;height:128;radius:16;color:"#171b20";border.width:1;border.color:"#28313a"
       Text {x:18;y:8;width:300;font.pixelSize:20;color:"#eaeef3";text:"DC 相位线性器"}
       Text {x:18;y:36;width:300;font.pixelSize:14;color:"#83dfc6";text:"类型："+entry.dcTypeName(entry.fxDcFilter)+" >";elide:Text.ElideRight}
       MouseArea {x:18;y:34;width:300;height:26;preventStealing:true;onClicked:entry.cycleDcType()}
       Rectangle {x:344;y:17;width:52;height:30;radius:15;color:entry.fxDc?"#83dfc6":"#33414d";border.width:1;border.color:"#33414d"
        Rectangle {x:entry.fxDc?25:3;y:3;width:24;height:24;radius:12;color:"#ffffff"}
        MouseArea {anchors.fill:parent;preventStealing:true;onClicked:entry.setFx(entry.fxDn,entry.fxEq,!entry.fxDc,entry.fxVinyl)}
       }
       Rectangle {x:18;y:64;width:396;height:1;color:"#28313a"}
       Text {x:18;y:72;width:300;font.pixelSize:20;color:"#eaeef3";text:"黑胶唱片处理器"}
       Text {x:18;y:100;width:300;font.pixelSize:14;color:"#83dfc6";text:"类型："+entry.vinylTypeName(entry.fxVinylType)+" >";elide:Text.ElideRight}
       MouseArea {x:18;y:98;width:300;height:26;preventStealing:true;onClicked:entry.cycleVinylType()}
       Rectangle {x:344;y:81;width:52;height:30;radius:15;color:entry.fxVinyl?"#83dfc6":"#33414d";border.width:1;border.color:"#33414d"
        Rectangle {x:entry.fxVinyl?25:3;y:3;width:24;height:24;radius:12;color:"#ffffff"}
        MouseArea {anchors.fill:parent;preventStealing:true;onClicked:entry.setFx(entry.fxDn,entry.fxEq,entry.fxDc,!entry.fxVinyl)}
       }
      }
      Text {width:432;font.pixelSize:14;color:"#a3acb8";wrapMode:Text.Wrap;lineHeight:1.3
       text:"LMS 与 Walkman 主系统、网易云分别保存音效；播放 LMS 时自动切换。"
      }
     }
    }
   }

   // ---- WiFi selector (same zxdav backend as File Sharing) ----
   Rectangle {objectName:"LmsWifiPage";anchors.fill:parent;z:30;visible:entry.wifiPageOpen;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:"选择 WiFi";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:"LMS · WIFI";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsWifiBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:wifiBackHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
      MouseArea {id:wifiBackHit;anchors.fill:parent;onClicked:entry.closeWifiPage()}
     }
    }
    Text {objectName:"LmsWifiScanState";x:24;y:132;width:parent.width-200;font.pixelSize:24;font.bold:true;color:entry.wifiConnectError!==""?"#f0a0a0":"#eaeef3";elide:Text.ElideRight
     text:entry.wifiConnectError!==""?entry.wifiConnectError:(entry.wifiConnectBusy?"正在连接…":(entry.wifiScanning?"正在扫描…":(entry.wifiScanError?entry.wifiScanError:(entry.wifiNetworks.length?"附近的 WiFi":"未发现 WiFi"))))
    }
    Text {x:24;y:168;width:parent.width-48;text:"选择附近的网络；加密网络需要输入密码。";color:"#a3acb8";font.pixelSize:16;elide:Text.ElideRight}
    Rectangle {objectName:"LmsWifiRescan";x:parent.width-156;y:128;width:132;height:44;radius:22;color:wifiScanHit.pressed?"#34424f":"#222b34";opacity:entry.wifiScanning||entry.wifiConnectBusy?0.45:1
     Text {anchors.centerIn:parent;text:entry.wifiScanning?"扫描中…":"重新扫描";color:"#eaeef3";font.pixelSize:18}
     MouseArea {id:wifiScanHit;anchors.fill:parent;enabled:!entry.wifiScanning&&!entry.wifiConnectBusy;onClicked:entry.scanWifi()}
    }
    ListView {id:wifiList;objectName:"LmsWifiList";x:24;y:210;width:parent.width-48;height:parent.height-210;clip:true;spacing:10;model:entry.wifiNetworks;visible:!entry.wifiPasswordMode
     delegate: Rectangle {width:wifiList.width;height:86;radius:16;color:wifiPickHit.pressed?"#2b3742":"#171b20";border.width:1;border.color:"#28313a"
      property var net:entry.wifiNetworks[index]
      Text {x:16;y:14;width:parent.width-32;text:net?net.name:"";color:"#eaeef3";font.pixelSize:23;elide:Text.ElideRight}
      Text {x:16;y:48;width:parent.width-32;text:net?net.security+" · "+net.signal+" dBm":" ";color:"#a3acb8";font.pixelSize:16;elide:Text.ElideRight}
      MouseArea {id:wifiPickHit;anchors.fill:parent;enabled:!entry.wifiConnectBusy;onClicked:entry.wifiPick(index)}
     }
    }
    Text {x:24;y:320;width:parent.width-48;horizontalAlignment:Text.AlignHCenter;visible:entry.wifiNetworks.length===0&&!entry.wifiScanning&&!entry.wifiPasswordMode;text:"点“重新扫描”查找 WiFi";color:"#a3acb8";font.pixelSize:20}
    Rectangle {objectName:"LmsWifiPwPage";anchors.fill:parent;visible:entry.wifiPasswordMode;color:"#101418";z:5
     MouseArea {anchors.fill:parent}
     Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
      Text {x:24;y:27;text:"连接 WiFi";color:"#83dfc6";font.pixelSize:30;font.bold:true}
      Text {x:24;y:66;text:"输入密码以连接此网络";color:"#a3acb8";font.pixelSize:15}
      Rectangle {objectName:"LmsWifiPwBack";x:parent.width-140;y:22;width:116;height:56;radius:28;color:pwBackHit.pressed?"#34424f":"#222b34"
       Text {anchors.centerIn:parent;text:"返回列表";color:"#eaeef3";font.pixelSize:17}
       MouseArea {id:pwBackHit;anchors.fill:parent;enabled:!entry.wifiConnectBusy;onClicked:entry.wifiBackToList()}
      }
     }
     Text {objectName:"LmsWifiTarget";x:24;y:120;width:parent.width-48;text:entry.wifiTarget;color:"#eaeef3";font.pixelSize:22;font.bold:true;elide:Text.ElideRight}
     Rectangle {x:24;y:174;width:parent.width-48;height:56;radius:12;color:"#171b20";border.width:1;border.color:"#33414d"
      Text {x:12;anchors.verticalCenter:parent.verticalCenter;text:entry.wifiPassword.length>0?entry.wifiPassword.replace(/./g,"•"):"输入密码";color:entry.wifiPassword.length>0?"#eaeef3":"#68737f";font.pixelSize:22;elide:Text.ElideRight;width:parent.width-24}
     }
     Text {x:24;y:242;width:parent.width-48;text:entry.wifiConnectError!==""?entry.wifiConnectError:"密码 8–63 位；支持大小写、数字和符号。";color:entry.wifiConnectError!==""?"#f0a0a0":"#a3acb8";font.pixelSize:13;wrapMode:Text.Wrap}
     Rectangle {x:0;y:300;width:parent.width;height:500;color:"#171b20"
      Column {x:5;y:16;spacing:8
       Repeater {model:entry.wifiRows
        Row {x:(470-modelData.length*47)/2;height:58;spacing:3
         Repeater {model:modelData.split("")
          Rectangle {width:44;height:58;radius:6;color:keyHit.pressed?"#34424f":"#222b34"
           Text {anchors.centerIn:parent;text:entry.wifiCaps&&entry.wifiLayout===0?modelData.toUpperCase():modelData;color:"#eaeef3";font.pixelSize:25}
           MouseArea {id:keyHit;anchors.fill:parent;onClicked:entry.wifiAppend(entry.wifiCaps&&entry.wifiLayout===0?modelData.toUpperCase():modelData)}
          }
         }
        }
       }
      }
      Row {x:5;y:224;height:58;spacing:5
       Rectangle {width:80;height:58;radius:8;color:ctlHit.pressed?"#34424f":"#222b34"
        Text {anchors.centerIn:parent;text:entry.wifiLayout===0?"123":(entry.wifiLayout===1?"符号":"abc");color:"#eaeef3";font.pixelSize:20}
        MouseArea {id:ctlHit;anchors.fill:parent;onClicked:entry.wifiCycles()}
       }
       Rectangle {width:80;height:58;radius:8;color:shiftHit.pressed?"#34424f":"#222b34"
        Text {anchors.centerIn:parent;text:entry.wifiCaps?"小写":"大写";color:"#eaeef3";font.pixelSize:20}
        MouseArea {id:shiftHit;anchors.fill:parent;onClicked:entry.wifiCaps=!entry.wifiCaps}
       }
       Rectangle {width:128;height:58;radius:8;color:spaceHit.pressed?"#34424f":"#222b34"
        Text {anchors.centerIn:parent;text:"空格";color:"#eaeef3";font.pixelSize:20}
        MouseArea {id:spaceHit;anchors.fill:parent;onClicked:entry.wifiAppend(" ")}
       }
       Rectangle {width:80;height:58;radius:8;color:backHit.pressed?"#34424f":"#222b34"
        Text {anchors.centerIn:parent;text:"退格";color:"#eaeef3";font.pixelSize:20}
        MouseArea {id:backHit;anchors.fill:parent;onClicked:entry.wifiBackspace()}
       }
       Rectangle {width:80;height:58;radius:8;color:connectHit.pressed?"#6bc9b2":"#8ce5cc";opacity:entry.wifiConnectBusy?0.45:1
        Text {anchors.centerIn:parent;text:"连接";color:"#10251d";font.pixelSize:21;font.bold:true}
        MouseArea {id:connectHit;anchors.fill:parent;enabled:!entry.wifiConnectBusy;onClicked:entry.wifiSubmit()}
       }
      }
     }
    }
   }
   // ---- LMS music library / player UI ----
   Rectangle {objectName:"LmsBandwidthPage";anchors.fill:parent;z:40;visible:entry.bandwidthPageOpen;color:"#101418"
 MouseArea {anchors.fill:parent}
 Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
  Text {x:24;y:27;text:"带宽优化";color:"#83dfc6";font.pixelSize:30;font.bold:true}
  Text {x:24;y:66;text:"LMS · SAMPLE RATE LIMIT";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
  Rectangle {objectName:"LmsBandwidthBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:bwBackHit.pressed?"#34424f":"#222b34"
   Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
   MouseArea {id:bwBackHit;anchors.fill:parent;onClicked:entry.bandwidthPageOpen=false}
  }
 }
 Rectangle {x:24;y:128;width:parent.width-48;height:96;radius:16;color:"#171b20";border.width:1;border.color:"#28313a"
  Text {x:18;y:14;text:"启用采样率上限";color:"#eaeef3";font.pixelSize:23;font.bold:true}
  Text {x:18;y:50;width:parent.width-150;text:entry.bandwidthError!==""?entry.bandwidthError:"关闭时为原生 384 kHz；开启后由 LMS 服务端重采样";color:entry.bandwidthError!==""?"#f0a0a0":"#a3acb8";font.pixelSize:13;elide:Text.ElideRight}
  Rectangle {x:parent.width-130;y:26;width:110;height:44;radius:22;color:bwToggleHit.pressed?"#34424f":(entry.bandwidthRate<384000?"#83dfc6":"#222b34");opacity:entry.bandwidthBusy?0.55:1
   Text {anchors.centerIn:parent;text:entry.bandwidthRate<384000?"已开启":"已关闭";color:entry.bandwidthRate<384000?"#101418":"#eaeef3";font.pixelSize:17}
   MouseArea {id:bwToggleHit;anchors.fill:parent;enabled:!entry.bandwidthBusy;onClicked:entry.bandwidthToggle()}
  }
 }
 Text {x:24;y:248;width:parent.width-48;text:"上限采样率";color:"#83dfc6";font.pixelSize:16;font.letterSpacing:1}
 Repeater {model:[44100,48000,88200,96000,176400,192000]
  delegate: Rectangle {x:24+(index%2)*((parent.width-60)/2+12);y:282+Math.floor(index/2)*64;width:(parent.width-60)/2;height:54;radius:16
   color:entry.bandwidthRate===modelData?"#83dfc6":(bwRateHit.pressed?"#2b3742":"#171b20");border.width:1;border.color:entry.bandwidthRate===modelData?"#83dfc6":"#28313a";opacity:entry.bandwidthBusy?0.55:1
   Text {anchors.centerIn:parent;text:entry.bandwidthLabel(modelData);color:entry.bandwidthRate===modelData?"#101418":"#eaeef3";font.pixelSize:22;font.bold:entry.bandwidthRate===modelData}
   MouseArea {id:bwRateHit;anchors.fill:parent;enabled:!entry.bandwidthBusy;onClicked:entry.bandwidthSet(modelData)}
  }
 }
 Text {x:24;y:486;width:parent.width-48;text:"切换上限后 lms-player 会重新向 LMS 注册，当前播放可能中断；DSD 仍保持原生，不转成 PCM。";color:"#a3acb8";font.pixelSize:15;lineHeight:1.3;wrapMode:Text.Wrap}
 Text {x:24;y:parent.height-54;width:parent.width-48;text:"LMS · SLIMPROTO";color:"#83dfc6";font.pixelSize:15;font.letterSpacing:2;horizontalAlignment:Text.AlignRight}
}
Rectangle {objectName:"LmsLibraryPage";anchors.fill:parent;visible:entry.libraryOpen;z:400000;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:"音乐";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:"LMS · 曲库";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsSearchButton";x:parent.width-206;y:40;width:82;height:56;radius:28;color:libSearchHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"搜索";color:"#eaeef3";font.pixelSize:18}
      MouseArea {id:libSearchHit;anchors.fill:parent;onClicked:entry.openSearch()}
     }
     Rectangle {objectName:"LmsLibraryBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:libBackHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
      MouseArea {id:libBackHit;anchors.fill:parent;onClicked:entry.closeLibrary()}
     }
    }
    Flickable {objectName:"LmsLibraryScroll";x:24;y:100;width:432;height:parent.height-176;contentWidth:432;contentHeight:libColumn.height+16;clip:true;boundsBehavior:Flickable.StopAtBounds;flickDeceleration:2000
     Column {id:libColumn;width:432;spacing:10
      Text {width:432;height:24;font.pixelSize:19;font.bold:true;color:"#eaeef3";text:"随机专辑"}
      Flickable {width:432;height:164;contentWidth:randomRow.width;contentHeight:164;clip:true;boundsBehavior:Flickable.StopAtBounds
       Row {id:randomRow;spacing:10
        Repeater {model:entry.randomAlbums
         Item {width:136;height:164
          Rectangle {x:5;y:0;width:126;height:126;radius:10;color:"#171b20"
           Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:50}
          }
          Loader {x:5;y:0;width:126;height:126;sourceComponent:lmsCover
           property string coverId:modelData.artwork_track_id||modelData.id
           onLoaded:if(item){item.artworkId=coverId}
           onCoverIdChanged:if(item)item.artworkId=coverId
          }
          Text {x:0;y:130;width:136;height:18;text:modelData.album;color:"#eaeef3";font.pixelSize:16;elide:Text.ElideRight}
          Text {x:0;y:148;width:136;height:14;text:modelData.artist;color:"#a3acb8";font.pixelSize:13;elide:Text.ElideRight}
          MouseArea {anchors.fill:parent;onClicked:entry.openAlbum(modelData.id,modelData.album,modelData.artist,modelData.artwork_track_id||modelData.id)}
         }
        }
       }
      }
      Rectangle {x:0;y:0;width:432;height:36;radius:18;color:"#1e242b"
       Text {x:16;anchors.verticalCenter:parent.verticalCenter;text:"换一批随机专辑";color:"#a3acb8";font.pixelSize:15}
       MouseArea {anchors.fill:parent;onClicked:entry.fetchRandom()}
      }
      Row {width:432;height:32
       Text {width:330;height:32;verticalAlignment:Text.AlignVCenter;font.pixelSize:19;font.bold:true;color:"#eaeef3";text:"最近更新"}
       Rectangle {width:86;height:32;radius:16;color:"#1e242b"
        Text {anchors.centerIn:parent;text:"全部";color:"#83dfc6";font.pixelSize:15}
        MouseArea {anchors.fill:parent;onClicked:entry.openAll("recent")}
       }
      }
      Flickable {width:432;height:164;contentWidth:recentRow.width;contentHeight:164;clip:true;boundsBehavior:Flickable.StopAtBounds
       Row {id:recentRow;spacing:10
        Repeater {model:entry.recentAlbums
         Item {width:136;height:164
          Rectangle {x:5;y:0;width:126;height:126;radius:10;color:"#171b20"
           Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:50}
          }
          Loader {x:5;y:0;width:126;height:126;sourceComponent:lmsCover
           property string coverId:modelData.artwork_track_id||modelData.id
           onLoaded:if(item){item.artworkId=coverId}
           onCoverIdChanged:if(item)item.artworkId=coverId
          }
          Text {x:0;y:130;width:136;height:18;text:modelData.album;color:"#eaeef3";font.pixelSize:16;elide:Text.ElideRight}
          Text {x:0;y:148;width:136;height:14;text:modelData.artist;color:"#a3acb8";font.pixelSize:13;elide:Text.ElideRight}
          MouseArea {anchors.fill:parent;onClicked:entry.openAlbum(modelData.id,modelData.album,modelData.artist,modelData.artwork_track_id||modelData.id)}
         }
        }
       }
      }
      Row {width:432;height:32
       Text {width:330;height:32;verticalAlignment:Text.AlignVCenter;font.pixelSize:19;font.bold:true;color:"#eaeef3";text:"播放列表"}
       Rectangle {width:86;height:32;radius:16;color:"#1e242b"
        Text {anchors.centerIn:parent;text:"全部";color:"#83dfc6";font.pixelSize:15}
        MouseArea {anchors.fill:parent;onClicked:entry.openAll("playlists")}
       }
      }
      Column {width:432;spacing:6
       Repeater {model:entry.libraryPlaylists
        Rectangle {width:432;height:82;radius:12;color:libPlayHit.pressed?"#1e242b":"#171b20";border.width:1;border.color:"#28313a"
         property string artId: entry.playlistArt[modelData.id]||modelData.artwork_track_id||modelData.id

         Rectangle {x:8;y:9;width:64;height:64;radius:8;color:"#222b34"
          Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:30}
         }
         Loader {x:8;y:9;width:64;height:64;sourceComponent:lmsCover
          property string coverId:artId
          onLoaded:if(item){item.artworkId=coverId}
          onCoverIdChanged:if(item)item.artworkId=coverId
         }
         Text {x:80;y:10;width:310;text:modelData.playlist;color:"#eaeef3";font.pixelSize:20;elide:Text.ElideRight}
         Text {x:80;y:40;width:310;text:"播放列表";color:"#a3acb8";font.pixelSize:14}
         Text {x:parent.width-42;y:28;text:"▶";color:"#83dfc6";font.pixelSize:20}
         MouseArea {id:libPlayHit;anchors.fill:parent;onClicked:entry.playPlaylistId(modelData.id)}
        }
       }
      }
      Row {width:432;height:32
       Text {width:330;height:32;verticalAlignment:Text.AlignVCenter;font.pixelSize:19;font.bold:true;color:"#eaeef3";text:"专辑"}
       Rectangle {width:86;height:32;radius:16;color:"#1e242b"
        Text {anchors.centerIn:parent;text:"全部";color:"#83dfc6";font.pixelSize:15}
        MouseArea {anchors.fill:parent;onClicked:entry.openAll("albums")}
       }
      }
      Flickable {width:432;height:164;contentWidth:albumRow.width;contentHeight:164;clip:true;boundsBehavior:Flickable.StopAtBounds
       Row {id:albumRow;spacing:10
        Repeater {model:entry.libraryAlbums
         Item {width:136;height:164
          Rectangle {x:5;y:0;width:126;height:126;radius:10;color:"#171b20"
           Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:50}
          }
          Loader {x:5;y:0;width:126;height:126;sourceComponent:lmsCover
           property string coverId:modelData.artwork_track_id||modelData.id
           onLoaded:if(item){item.artworkId=coverId}
           onCoverIdChanged:if(item)item.artworkId=coverId
          }
          Text {x:0;y:130;width:136;height:18;text:modelData.album;color:"#eaeef3";font.pixelSize:16;elide:Text.ElideRight}
          Text {x:0;y:148;width:136;height:14;text:modelData.artist;color:"#a3acb8";font.pixelSize:13;elide:Text.ElideRight}
          MouseArea {anchors.fill:parent;onClicked:entry.openAlbum(modelData.id,modelData.album,modelData.artist,modelData.artwork_track_id||modelData.id)}
         }
        }
       }
      }
      Item {width:432;height:8}
     }
    }
    Rectangle {x:0;y:parent.height-76;width:parent.width;height:76;color:"#14191e"
     Rectangle {x:0;y:0;width:parent.width;height:1;color:"#28313a"}
     MouseArea {width:parent.width-160;height:parent.height;onClicked:{entry.pendingPlayer=true;playerOpenTimer.restart();}}
     Rectangle {x:16;y:10;width:56;height:56;radius:8;color:"#171b20"
      Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:30}
     }
     Loader {x:16;y:10;width:56;height:56;sourceComponent:lmsCover
      property string coverId:entry.lmsArtwork
      onLoaded:if(item){item.artworkId=coverId}
      onCoverIdChanged:if(item)item.artworkId=coverId
     }
     Text {x:82;y:8;width:parent.width-232;text:entry.lmsTitle||"还没有播放";color:"#eaeef3";font.pixelSize:18;elide:Text.ElideRight}
     Text {x:82;y:36;width:parent.width-232;text:entry.lmsArtist||"从曲库选择一张专辑";color:"#a3acb8";font.pixelSize:15;elide:Text.ElideRight}
     Rectangle {x:parent.width-132;y:16;width:56;height:44;radius:12;color:"#222b34"
      Loader {anchors.centerIn:parent;width:28;height:28;sourceComponent:lmsGlyph;property string symbol:entry.lmsMode==="play"?"pause":"play";property color ink:"#eaeef3"}
      MouseArea {anchors.fill:parent;onClicked:entry.togglePlay()}
     }
     Rectangle {x:parent.width-66;y:16;width:56;height:44;radius:12;color:"#222b34"
      Loader {anchors.centerIn:parent;width:28;height:28;sourceComponent:lmsGlyph;property string symbol:"next";property color ink:"#eaeef3"}
      MouseArea {anchors.fill:parent;onClicked:entry.nextTrack()}
     }
    }
   }

  Rectangle {id:allPage;objectName:"LmsAllListPage";anchors.fill:parent;visible:entry.allOpen;z:450000;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:entry.allMode==="recent"?"最近更新":(entry.allMode==="albums"?"全部专辑":"全部播放列表");color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:entry.allMode==="recent"?("LMS · 最近 "+entry.allTotal+" 张"):(entry.allMode==="albums"?("LMS · 共 "+entry.allTotal+" 张"):("LMS · 共 "+entry.allTotal+" 个"));color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsAllBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:allBackHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
      MouseArea {id:allBackHit;anchors.fill:parent;onClicked:entry.closeAll()}
     }
    }
    GridView {objectName:"LmsAllGrid";visible:entry.allMode!=="playlists";x:24;y:102;width:432;height:parent.height-102-58;clip:true;cellWidth:144;cellHeight:160;model:entry.allAlbums
     delegate: Item {width:140;height:160
      Rectangle {x:7;y:0;width:126;height:126;radius:10;color:"#171b20"
       Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:50}
      }
      Loader {x:7;y:0;width:126;height:126;sourceComponent:lmsCover
       property string coverId:modelData.artwork_track_id||modelData.id
       onLoaded:if(item){item.artworkId=coverId}
       onCoverIdChanged:if(item)item.artworkId=coverId
      }
      Text {x:0;y:128;width:140;height:18;text:modelData.album;color:"#eaeef3";font.pixelSize:16;elide:Text.ElideRight}
      Text {x:0;y:146;width:140;height:14;text:modelData.artist;color:"#a3acb8";font.pixelSize:13;elide:Text.ElideRight}
      MouseArea {anchors.fill:parent;onClicked:entry.openAlbum(modelData.id,modelData.album,modelData.artist,modelData.artwork_track_id||modelData.id)}
     }
    }
    ListView {objectName:"LmsAllPlaylistList";visible:entry.allMode==="playlists";x:24;y:116;width:432;height:parent.height-116-64;clip:true;spacing:6;model:entry.allPlaylists
     delegate: Rectangle {width:432;height:82;radius:12;color:allPlayHit.pressed?"#1e242b":"#171b20";border.width:1;border.color:"#28313a"
      property string artId: entry.playlistArt[modelData.id]||modelData.artwork_track_id||modelData.id

      Rectangle {x:8;y:9;width:64;height:64;radius:8;color:"#222b34"
       Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:30}
      }
      Loader {x:8;y:9;width:64;height:64;sourceComponent:lmsCover
       property string coverId:artId
       onLoaded:if(item){item.artworkId=coverId}
       onCoverIdChanged:if(item)item.artworkId=coverId
      }
      Text {x:80;y:10;width:310;text:modelData.playlist;color:"#eaeef3";font.pixelSize:20;elide:Text.ElideRight}
      Text {x:80;y:40;width:310;text:"播放列表";color:"#a3acb8";font.pixelSize:14}
      Text {x:parent.width-42;y:28;text:"▶";color:"#83dfc6";font.pixelSize:20}
      MouseArea {id:allPlayHit;anchors.fill:parent;onClicked:entry.playPlaylistId(modelData.id)}
     }
    }
    Text {x:24;y:300;width:432;horizontalAlignment:Text.AlignHCenter;visible:entry.allLoading;text:"加载中…";color:"#a3acb8";font.pixelSize:20}
    Text {x:24;y:300;width:432;horizontalAlignment:Text.AlignHCenter;visible:!entry.allLoading&&((entry.allMode==="playlists"?entry.allPlaylists.length:entry.allAlbums.length)===0);text:"没有内容";color:"#a3acb8";font.pixelSize:20}
    Row {x:24;y:parent.height-58;width:432;height:44;spacing:8
     Rectangle {width:38;height:44;radius:12;color:"#222b34";opacity:entry.allPage<=1||entry.allLoading?0.45:1
      Text {anchors.centerIn:parent;text:"«";color:"#eaeef3";font.pixelSize:20}
      MouseArea {anchors.fill:parent;enabled:entry.allPage>1&&!entry.allLoading;onClicked:entry.allJump(-10)}
     }
     Rectangle {width:94;height:44;radius:12;color:"#222b34";opacity:entry.allPage<=1||entry.allLoading?0.45:1
      Text {anchors.centerIn:parent;text:"上一页";color:"#eaeef3";font.pixelSize:15}
      MouseArea {anchors.fill:parent;enabled:entry.allPage>1&&!entry.allLoading;onClicked:entry.allPrev()}
     }
     Rectangle {objectName:"LmsAllPageJump";width:132;height:44;radius:12;color:allJumpHit.pressed?"#222b34":"#171b20"
      Column {anchors.centerIn:parent;spacing:-2
       Text {text:"第 "+entry.allPage+" / "+Math.max(1,entry.allPageCount)+" 页";color:"#eaeef3";font.pixelSize:14}
      }
      MouseArea {id:allJumpHit;anchors.fill:parent;onClicked:entry.openPageJump("all")}
     }
     Rectangle {width:94;height:44;radius:12;color:"#222b34";opacity:entry.allPage>=entry.allPageCount||entry.allLoading?0.45:1
      Text {anchors.centerIn:parent;text:"下一页";color:"#eaeef3";font.pixelSize:15}
      MouseArea {anchors.fill:parent;enabled:entry.allPage<entry.allPageCount&&!entry.allLoading;onClicked:entry.allNext()}
     }
     Rectangle {width:38;height:44;radius:12;color:"#222b34";opacity:entry.allPage>=entry.allPageCount||entry.allLoading?0.45:1
      Text {anchors.centerIn:parent;text:"»";color:"#eaeef3";font.pixelSize:20}
      MouseArea {anchors.fill:parent;enabled:entry.allPage<entry.allPageCount&&!entry.allLoading;onClicked:entry.allJump(10)}
     }
    }
   }

   Rectangle {id:searchPage;objectName:"LmsSearchPage";anchors.fill:parent;visible:entry.searchOpen;z:460000;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:"搜索";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:"LMS · 专辑 / 艺术家 / 单曲";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsSearchBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:searchBackHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
      MouseArea {id:searchBackHit;anchors.fill:parent;onClicked:entry.closeSearch()}
     }
    }
    Rectangle {objectName:"LmsSearchField";x:24;y:112;width:432;height:56;radius:28;color:"#171b20";border.width:1;border.color:"#28313a"
     Text {x:20;anchors.verticalCenter:parent.verticalCenter;width:parent.width-40;text:entry.searchQuery.length>0?entry.searchQuery:"搜索专辑 / 艺术家 / 单曲";color:entry.searchQuery.length>0?"#eaeef3":"#68737f";font.pixelSize:20;elide:Text.ElideRight}
     MouseArea {anchors.fill:parent;onClicked:entry.openSearchInput()}
    }
    Row {x:24;y:180;width:432;height:38;spacing:12
     Rectangle {width:136;height:38;radius:19;color:entry.searchMode==="albums"?"#83dfc6":"#222b34"
      Text {anchors.centerIn:parent;text:"专辑";color:entry.searchMode==="albums"?"#10251d":"#eaeef3";font.pixelSize:17}
      MouseArea {anchors.fill:parent;onClicked:entry.searchSetMode("albums")}
     }
     Rectangle {width:136;height:38;radius:19;color:entry.searchMode==="artists"?"#83dfc6":"#222b34"
      Text {anchors.centerIn:parent;text:"艺术家";color:entry.searchMode==="artists"?"#10251d":"#eaeef3";font.pixelSize:17}
      MouseArea {anchors.fill:parent;onClicked:entry.searchSetMode("artists")}
     }
     Rectangle {width:136;height:38;radius:19;color:entry.searchMode==="tracks"?"#83dfc6":"#222b34"
      Text {anchors.centerIn:parent;text:"单曲";color:entry.searchMode==="tracks"?"#10251d":"#eaeef3";font.pixelSize:17}
      MouseArea {anchors.fill:parent;onClicked:entry.searchSetMode("tracks")}
     }
    }
    Text {x:24;y:226;width:432;height:22;text:entry.searchLoading?"搜索中…":(entry.searchQuery.length===0?"输入关键词后点搜索":(entry.searchTotal>0?("找到 "+entry.searchTotal+" 条"):"没有找到结果"));color:"#a3acb8";font.pixelSize:15;elide:Text.ElideRight}
    ListView {objectName:"LmsSearchList";x:24;y:254;width:432;height:parent.height-254-64;clip:true;spacing:6;model:entry.searchResults
     delegate: Rectangle {width:432;height:86;radius:12;color:searchRowHit.pressed?"#1e242b":"#171b20";border.width:1;border.color:"#28313a"
      Rectangle {visible:entry.searchMode==="artists";x:8;y:9;width:68;height:68;radius:34;color:"#222b34"
       Text {anchors.centerIn:parent;text:modelData.artist?modelData.artist.substring(0,1):"艺";color:"#83dfc6";font.pixelSize:28;font.bold:true}
      }
      Rectangle {visible:entry.searchMode!=="artists";x:8;y:9;width:68;height:68;radius:8;color:"#222b34"
       Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:30}
      }
      Loader {visible:entry.searchMode!=="artists";active:entry.searchMode!=="artists";x:8;y:9;width:68;height:68;sourceComponent:lmsCover
       property string coverId:modelData.artwork_track_id||modelData.id
       onLoaded:if(item){item.artworkId=coverId}
       onCoverIdChanged:if(item)item.artworkId=coverId
      }
      Text {x:84;y:12;width:332;text:entry.searchMode==="albums"?modelData.album:(entry.searchMode==="artists"?modelData.artist:modelData.title);color:"#eaeef3";font.pixelSize:20;elide:Text.ElideRight}
      Text {x:84;y:42;width:332;text:entry.searchMode==="albums"?modelData.artist:(entry.searchMode==="artists"?"艺术家":((modelData.artist||"")+(modelData.album?" · "+modelData.album:"")));color:"#a3acb8";font.pixelSize:14;elide:Text.ElideRight}
      MouseArea {id:searchRowHit;anchors.fill:parent;onClicked:{if(entry.searchMode==="albums")entry.openAlbum(modelData.id,modelData.album,modelData.artist,modelData.artwork_track_id||modelData.id);else if(entry.searchMode==="artists")entry.openArtist(modelData.id,modelData.artist);else entry.playTrackId(modelData.id);}}
     }
    }
    Row {x:24;y:parent.height-58;width:432;height:44;spacing:8
     Rectangle {width:38;height:44;radius:12;color:"#222b34";opacity:entry.searchPage<=1||entry.searchLoading?0.45:1
      Text {anchors.centerIn:parent;text:"«";color:"#eaeef3";font.pixelSize:20}
      MouseArea {anchors.fill:parent;enabled:entry.searchPage>1&&!entry.searchLoading;onClicked:entry.searchJump(-10)}
     }
     Rectangle {width:94;height:44;radius:12;color:"#222b34";opacity:entry.searchPage<=1||entry.searchLoading?0.45:1
      Text {anchors.centerIn:parent;text:"上一页";color:"#eaeef3";font.pixelSize:15}
      MouseArea {anchors.fill:parent;enabled:entry.searchPage>1&&!entry.searchLoading;onClicked:entry.searchPrev()}
     }
     Rectangle {objectName:"LmsSearchPageJump";width:132;height:44;radius:12;color:searchJumpHit.pressed?"#222b34":"#171b20"
      Column {anchors.centerIn:parent;spacing:-2
       Text {text:"第 "+entry.searchPage+" / "+Math.max(1,entry.searchPageCount)+" 页";color:"#eaeef3";font.pixelSize:14}
      }
      MouseArea {id:searchJumpHit;anchors.fill:parent;onClicked:entry.openPageJump("search")}
     }
     Rectangle {width:94;height:44;radius:12;color:"#222b34";opacity:entry.searchPage>=entry.searchPageCount||entry.searchLoading?0.45:1
      Text {anchors.centerIn:parent;text:"下一页";color:"#eaeef3";font.pixelSize:15}
      MouseArea {anchors.fill:parent;enabled:entry.searchPage<entry.searchPageCount&&!entry.searchLoading;onClicked:entry.searchNext()}
     }
     Rectangle {width:38;height:44;radius:12;color:"#222b34";opacity:entry.searchPage>=entry.searchPageCount||entry.searchLoading?0.45:1
      Text {anchors.centerIn:parent;text:"»";color:"#eaeef3";font.pixelSize:20}
      MouseArea {anchors.fill:parent;enabled:entry.searchPage<entry.searchPageCount&&!entry.searchLoading;onClicked:entry.searchJump(10)}
     }
    }

    // ---- Search text/keyboard overlay ----
    Rectangle {objectName:"LmsSearchInputPage";anchors.fill:parent;visible:entry.searchInputOpen;z:900000;color:"#101418"
     MouseArea {anchors.fill:parent}
     Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
      Text {x:24;y:27;text:"搜索输入";color:"#83dfc6";font.pixelSize:30;font.bold:true}
      Text {x:24;y:66;text:"LMS · 拼音 / 英文";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
      Rectangle {objectName:"LmsSearchInputBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:searchInputBackHit.pressed?"#34424f":"#222b34"
       Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
       MouseArea {id:searchInputBackHit;anchors.fill:parent;onClicked:entry.closeSearchInput()}
      }
     }
     Rectangle {x:24;y:112;width:432;height:56;radius:28;color:"#171b20";border.width:1;border.color:"#33414d"
      Text {x:20;anchors.verticalCenter:parent.verticalCenter;width:parent.width-40;text:(entry.searchQuery.length>0?entry.searchQuery:"输入搜索词")+(entry.searchInputOpen?"｜":"");color:entry.searchQuery.length>0?"#eaeef3":"#68737f";font.pixelSize:22;elide:Text.ElideRight}
     }
     Text {x:24;y:174;width:432;height:24;text:entry.searchLang==="pinyin"?(entry.searchPinyin.length>0?("拼音  "+entry.searchPinyin):"逐字输入拼音，点候选汉字"):"英文输入";color:"#83dfc6";font.pixelSize:16;elide:Text.ElideRight}
     Flickable {x:24;y:202;width:432;height:56;contentWidth:searchCandidateRow.width;contentHeight:56;clip:true;boundsBehavior:Flickable.StopAtBounds
      Row {id:searchCandidateRow;spacing:6
       Repeater {model:entry.searchCandidates
        Rectangle {width:52;height:48;radius:8;color:searchCandHit.pressed?"#34424f":"#222b34"
         Text {anchors.centerIn:parent;text:modelData;color:"#eaeef3";font.pixelSize:24}
         MouseArea {id:searchCandHit;anchors.fill:parent;onClicked:entry.searchKeyCandidate(modelData)}
        }
       }
      }
     }
     Text {x:24;y:216;width:432;height:30;visible:entry.searchLang==="pinyin"&&entry.searchPinyin.length>0&&entry.searchCandidates.length===0;text:"无候选，请重新输入拼音";color:"#f0a0a0";font.pixelSize:15}
     Row {x:24;y:268;width:432;height:42;spacing:8
      Rectangle {width:74;height:42;radius:21;color:entry.searchLang==="pinyin"?"#83dfc6":"#222b34"
       Text {anchors.centerIn:parent;text:"拼音";color:entry.searchLang==="pinyin"?"#10251d":"#eaeef3";font.pixelSize:16}
       MouseArea {anchors.fill:parent;onClicked:entry.searchSetLang("pinyin")}
      }
      Rectangle {width:74;height:42;radius:21;color:entry.searchLang==="abc"?"#83dfc6":"#222b34"
       Text {anchors.centerIn:parent;text:"英文";color:entry.searchLang==="abc"?"#10251d":"#eaeef3";font.pixelSize:16}
       MouseArea {anchors.fill:parent;onClicked:entry.searchSetLang("abc")}
      }
      Rectangle {width:96;height:42;radius:21;color:searchClearHit.pressed?"#34424f":"#222b34"
       Text {anchors.centerIn:parent;text:"清空";color:"#eaeef3";font.pixelSize:16}
       MouseArea {id:searchClearHit;anchors.fill:parent;onClicked:entry.searchKeyClear()}
      }
     }
     Column {x:5;y:322;spacing:8
      Repeater {model:entry.searchRows
       Row {x:(470-modelData.length*47)/2;height:58;spacing:3
        Repeater {model:modelData.split("")
         Rectangle {width:44;height:58;radius:6;color:searchKeyHit.pressed?"#34424f":"#222b34"
          Text {anchors.centerIn:parent;text:entry.searchCaps?modelData.toUpperCase():modelData;color:"#eaeef3";font.pixelSize:25}
          MouseArea {id:searchKeyHit;anchors.fill:parent;onClicked:entry.searchKeyAppend(entry.searchCaps?modelData.toUpperCase():modelData)}
         }
        }
       }
      }
     }
     Row {x:5;y:522;height:58;spacing:5
      Rectangle {width:80;height:58;radius:8;color:searchLayoutHit.pressed?"#34424f":"#222b34"
       Text {anchors.centerIn:parent;text:entry.searchLayout===0?"123":(entry.searchLayout===1?"符号":"abc");color:"#eaeef3";font.pixelSize:20}
       MouseArea {id:searchLayoutHit;anchors.fill:parent;onClicked:entry.searchCycleLayout()}
      }
      Rectangle {width:80;height:58;radius:8;color:searchShiftHit.pressed?"#34424f":"#222b34"
       Text {anchors.centerIn:parent;text:entry.searchCaps?"小写":"大写";color:"#eaeef3";font.pixelSize:20}
       MouseArea {id:searchShiftHit;anchors.fill:parent;onClicked:entry.searchCycleCaps()}
      }
      Rectangle {width:128;height:58;radius:8;color:searchSpaceHit.pressed?"#34424f":"#222b34"
       Text {anchors.centerIn:parent;text:"空格";color:"#eaeef3";font.pixelSize:20}
       MouseArea {id:searchSpaceHit;anchors.fill:parent;onClicked:entry.searchKeyAppend(" ")}
      }
      Rectangle {width:80;height:58;radius:8;color:searchBackspaceHit.pressed?"#34424f":"#222b34"
       Text {anchors.centerIn:parent;text:"退格";color:"#eaeef3";font.pixelSize:20}
       MouseArea {id:searchBackspaceHit;anchors.fill:parent;onClicked:entry.searchKeyBackspace()}
      }
      Rectangle {width:80;height:58;radius:8;color:"#83dfc6"
       Text {anchors.centerIn:parent;text:"搜索";color:"#10251d";font.pixelSize:20;font.bold:true}
       MouseArea {anchors.fill:parent;onClicked:entry.searchKeySubmit()}
      }
     }
    }
   }

   Rectangle {objectName:"LmsArtistPage";anchors.fill:parent;visible:entry.artistOpen;z:470000;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:"艺术家";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:"LMS · ARTIST";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsArtistBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:artistBackHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
      MouseArea {id:artistBackHit;anchors.fill:parent;onClicked:entry.closeArtist()}
     }
    }
    Flickable {objectName:"LmsArtistScroll";x:24;y:100;width:432;height:parent.height-100;contentWidth:432;contentHeight:artistColumn.height+16;clip:true;boundsBehavior:Flickable.StopAtBounds
     Column {id:artistColumn;width:432;spacing:8
      Text {x:0;y:0;width:432;height:44;text:entry.artistName||"艺术家";color:"#eaeef3";font.pixelSize:30;font.bold:true;elide:Text.ElideRight}
      Text {width:432;height:22;text:"LMS · "+(entry.artistAlbums.length)+" 张专辑 · "+(entry.artistTracks.length)+" 首单曲";color:"#a3acb8";font.pixelSize:16}
      Text {width:432;height:24;visible:entry.artistAlbums.length>0;text:"专辑";color:"#83dfc6";font.pixelSize:18;font.letterSpacing:1}
      Flickable {width:432;height:164;visible:entry.artistAlbums.length>0;contentWidth:artistAlbumRow.width;contentHeight:164;clip:true;boundsBehavior:Flickable.StopAtBounds
       Row {id:artistAlbumRow;spacing:10
        Repeater {model:entry.artistAlbums
         Item {width:136;height:164
          Rectangle {x:5;y:0;width:126;height:126;radius:10;color:"#171b20"
           Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:50}
          }
          Loader {x:5;y:0;width:126;height:126;sourceComponent:lmsCover
           property string coverId:modelData.artwork_track_id||modelData.id
           onLoaded:if(item){item.artworkId=coverId}
           onCoverIdChanged:if(item)item.artworkId=coverId
          }
          Text {x:0;y:130;width:136;height:18;text:modelData.album;color:"#eaeef3";font.pixelSize:16;elide:Text.ElideRight}
          Text {x:0;y:148;width:136;height:14;text:modelData.artist;color:"#a3acb8";font.pixelSize:13;elide:Text.ElideRight}
          MouseArea {anchors.fill:parent;onClicked:entry.openAlbum(modelData.id,modelData.album,modelData.artist,modelData.artwork_track_id||modelData.id)}
         }
        }
       }
      }
      Text {width:432;height:24;text:"单曲";color:"#83dfc6";font.pixelSize:18;font.letterSpacing:1}
      Repeater {model:entry.artistTracks
       Rectangle {width:432;height:80;radius:12;color:"#171b20";border.width:1;border.color:"#28313a"
        Rectangle {x:8;y:8;width:64;height:64;radius:8;color:"#222b34"
         Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:30}
        }
        Loader {x:8;y:8;width:64;height:64;sourceComponent:lmsCover
         property string coverId:modelData.artwork_track_id||modelData.id
         onLoaded:if(item){item.artworkId=coverId}
         onCoverIdChanged:if(item)item.artworkId=coverId
        }
        Text {x:80;y:10;width:300;text:modelData.title;color:"#eaeef3";font.pixelSize:19;elide:Text.ElideRight}
        Text {x:80;y:40;width:300;text:(modelData.album||"")+(modelData.duration?" · "+entry.fmtTime(modelData.duration):"");color:"#a3acb8";font.pixelSize:14;elide:Text.ElideRight}
        MouseArea {anchors.fill:parent;onClicked:entry.playTrackId(modelData.id)}
       }
      }
      Text {width:432;height:40;visible:entry.artistLoading||entry.artistTracks.length===0;text:entry.artistLoading?"加载中…":"没有单曲";color:"#a3acb8";font.pixelSize:18;horizontalAlignment:Text.AlignHCenter}
     }
    }
   }

   Rectangle {objectName:"LmsAlbumPage";anchors.fill:parent;visible:entry.albumOpen;z:480000;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:"专辑";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:"LMS · ALBUM";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsAlbumBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:albumBackHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
      MouseArea {id:albumBackHit;anchors.fill:parent;onClicked:entry.closeAlbum()}
     }
    }
    Rectangle {x:24;y:112;width:132;height:132;radius:10;color:"#171b20"
     Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:56}
    }
    Loader {x:24;y:112;width:132;height:132;sourceComponent:lmsCover
     property string coverId:entry.albumArtwork
     onLoaded:if(item){item.artworkId=coverId}
     onCoverIdChanged:if(item)item.artworkId=coverId
    }
    Text {x:172;y:112;width:284;height:56;text:entry.albumTitle;color:"#eaeef3";font.pixelSize:24;font.bold:true;wrapMode:Text.Wrap;elide:Text.ElideRight}
    Text {x:172;y:176;width:284;height:22;text:entry.albumArtist;color:"#a3acb8";font.pixelSize:15;elide:Text.ElideRight}
    Rectangle {x:172;y:204;width:132;height:40;radius:20;color:playAllHit.pressed?"#6bc9b2":"#83dfc6"
     Text {anchors.centerIn:parent;text:"播放全部";color:"#10251d";font.pixelSize:16;font.bold:true}
     MouseArea {id:playAllHit;anchors.fill:parent;onClicked:entry.playAlbumId(entry.albumId)}
    }
    Text {x:24;y:256;text:"曲目";color:"#83dfc6";font.pixelSize:18;font.letterSpacing:1}
    ListView {objectName:"LmsAlbumTracks";x:24;y:284;width:432;height:parent.height-284;clip:true;spacing:4;model:entry.albumTracks
     delegate: Rectangle {width:432;height:80;radius:12;color:albumTrackHit.pressed?"#1e242b":"#171b20";border.width:1;border.color:"#28313a"
      Rectangle {x:8;y:8;width:64;height:64;radius:8;color:"#222b34"
       Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:30}
      }
      Loader {x:8;y:8;width:64;height:64;sourceComponent:lmsCover
       property string coverId:entry.albumArtwork||modelData.artwork_track_id||modelData.id
       onLoaded:if(item){item.artworkId=coverId}
       onCoverIdChanged:if(item)item.artworkId=coverId
      }
      Text {x:80;y:10;width:290;text:modelData.title;color:"#eaeef3";font.pixelSize:19;elide:Text.ElideRight}
      Text {x:80;y:40;width:290;text:(modelData.artist||"")+(modelData.album?" · "+modelData.album:"");color:"#a3acb8";font.pixelSize:14;elide:Text.ElideRight}
      Text {x:parent.width-60;y:28;width:48;horizontalAlignment:Text.AlignRight;text:entry.fmtTime(modelData.duration);color:"#a3acb8";font.pixelSize:13}
      MouseArea {id:albumTrackHit;anchors.fill:parent;onClicked:entry.playAlbumTrack(index)}
     }
    }
    Text {x:24;y:300;width:432;horizontalAlignment:Text.AlignHCenter;visible:entry.albumLoading;text:"加载中…";color:"#a3acb8";font.pixelSize:20}
    Text {x:24;y:300;width:432;horizontalAlignment:Text.AlignHCenter;visible:!entry.albumLoading&&entry.albumTracks.length===0;text:"没有曲目";color:"#a3acb8";font.pixelSize:20}
   }

   Rectangle {objectName:"LmsPlayerPage";anchors.fill:parent;visible:entry.playerOpen;z:600000;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:"正在播放";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:"LMS · NOW PLAYING";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsPlayerBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:playerBackHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
      MouseArea {id:playerBackHit;anchors.fill:parent;onClicked:entry.closePlayer()}
     }
    }
    Text {objectName:"LmsFormatBadge";x:24;y:10;height:18;verticalAlignment:Text.AlignVCenter;z:30;visible:entry.lmsAudioBadge!=="";text:entry.lmsAudioBadge;color:entry.lmsHiRes?"#cabd7c":"#eaeef3";font.pixelSize:13;font.bold:true}
    Rectangle {x:40;y:104;width:400;height:400;radius:18;color:"#171b20"
     Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:150}
    }
    Loader {x:40;y:104;width:400;height:400;sourceComponent:lmsCover
     property string coverId:entry.lmsArtwork
     onLoaded:if(item){item.artworkId=coverId}
     onCoverIdChanged:if(item)item.artworkId=coverId
    }
    Rectangle {objectName:"LmsCoverLyricsPanel";x:40;y:104;width:400;height:400;radius:18;color:"#b30b0f14";visible:entry.lyricsOnCover;z:10;clip:true
     ListView {id:coverLyricsList;objectName:"LmsCoverLyrics";x:24;y:16;width:352;height:368;clip:true;model:entry.lyricsLines;visible:entry.lyricsOnCover&&entry.lyricsState==="ok"&&entry.lyricsLines.length>0;currentIndex:entry.lyricsIndex>=0?entry.lyricsIndex:0;spacing:4;interactive:false;boundsBehavior:ListView.StopAtBounds
      onCurrentIndexChanged:{if(entry.lyricsSynced&&entry.lyricsIndex>=0)positionViewAtIndex(entry.lyricsIndex,ListView.Center);}
      onVisibleChanged:{if(visible&&entry.lyricsSynced&&entry.lyricsIndex>=0)positionViewAtIndex(entry.lyricsIndex,ListView.Center);}
      delegate: Text {width:coverLyricsList.width;height:38;text:modelData.text;horizontalAlignment:Text.AlignHCenter;verticalAlignment:Text.AlignVCenter;elide:Text.ElideRight;color:index===entry.lyricsIndex&&entry.lyricsSynced?"#83dfc6":"#e8edf3";font.pixelSize:index===entry.lyricsIndex&&entry.lyricsSynced?24:20}
     }
     Text {x:30;y:180;width:340;horizontalAlignment:Text.AlignHCenter;visible:entry.lyricsState!=="ok"||entry.lyricsLines.length===0;text:entry.lyricsState==="loading"?"歌词加载中…":(entry.lyricsState==="none"?"暂无歌词":"等待播放");color:"#e8edf3";font.pixelSize:22}
     MouseArea {anchors.fill:parent;z:50;onClicked:entry.toggleCoverLyrics()}
    }
    MouseArea {x:40;y:104;width:400;height:400;z:20;onClicked:entry.toggleCoverLyrics()}
    Text {x:24;y:512;width:432;horizontalAlignment:Text.AlignHCenter;text:entry.lmsTitle||"—";color:"#eaeef3";font.pixelSize:28;font.bold:true;elide:Text.ElideRight}
    Text {x:24;y:546;width:432;horizontalAlignment:Text.AlignHCenter;text:entry.lmsArtist||"未知艺术家";color:"#a3acb8";font.pixelSize:18;elide:Text.ElideRight}
    Text {x:24;y:570;width:432;horizontalAlignment:Text.AlignHCenter;text:entry.lmsAlbum||"";color:"#68737f";font.pixelSize:15;elide:Text.ElideRight}
    Rectangle {x:24;y:592;width:432;height:8;radius:4;color:"#28313a"
     Rectangle {width:parent.width*Math.max(0,Math.min(1,entry.seekDragging?entry.seekPreview:(entry.lmsDuration>0?entry.lmsTime/entry.lmsDuration:0)));height:parent.height;radius:4;color:"#83dfc6"}
    }
    MouseArea {x:24;y:578;width:432;height:28;enabled:entry.lmsDuration>0;onPressed:{entry.seekDragging=true;entry.setSeekFromX(mouse.x,parent.width);}onPositionChanged:{if(pressed)entry.setSeekFromX(mouse.x,parent.width);}onReleased:entry.commitSeek()}
    Text {x:24;y:602;text:entry.fmtTime(entry.seekDragging?entry.seekPreview*entry.lmsDuration:entry.lmsTime);color:"#a3acb8";font.pixelSize:15}
    Text {x:parent.width-100;y:602;width:76;horizontalAlignment:Text.AlignRight;text:entry.fmtTime(entry.lmsDuration);color:"#a3acb8";font.pixelSize:15}
    Rectangle {x:24;y:646;width:80;height:56;radius:28;color:"#222b34"
     Text {anchors.centerIn:parent;text:entry.modeLabel();color:"#eaeef3";font.pixelSize:17}
     MouseArea {anchors.fill:parent;onClicked:entry.cycleMode()}
    }
    Rectangle {x:109;y:634;width:74;height:74;radius:37;color:"#222b34"
     Loader {anchors.centerIn:parent;width:34;height:34;sourceComponent:lmsGlyph;property string symbol:"previous";property color ink:"#eaeef3"}
     MouseArea {anchors.fill:parent;onClicked:entry.prevTrack()}
    }
    Rectangle {x:188;y:624;width:104;height:104;radius:52;color:"#83dfc6"
     Loader {anchors.centerIn:parent;width:44;height:44;sourceComponent:lmsGlyph;property string symbol:entry.lmsMode==="play"?"pause":"play";property color ink:"#10251d"}
     MouseArea {anchors.fill:parent;onClicked:entry.togglePlay()}
    }
    Rectangle {x:297;y:634;width:74;height:74;radius:37;color:"#222b34"
     Loader {anchors.centerIn:parent;width:34;height:34;sourceComponent:lmsGlyph;property string symbol:"next";property color ink:"#eaeef3"}
     MouseArea {anchors.fill:parent;onClicked:entry.nextTrack()}
    }
    Rectangle {x:376;y:646;width:80;height:56;radius:28;color:"#222b34"
     Text {anchors.centerIn:parent;text:"播放队列";color:"#eaeef3";font.pixelSize:16}
     MouseArea {anchors.fill:parent;onClicked:{entry.queueOpen=true;entry.playerOpen=false;entry.pollUiStatus();}}
    }
    Rectangle {x:0;y:parent.height-64;width:parent.width;height:64;color:"#14191e";opacity:entry.lmsVolumeReachable?1:0.55
     Rectangle {x:0;y:0;width:parent.width;height:1;color:"#28313a"}
     Text {x:24;y:20;text:"音量";color:"#eaeef3";font.pixelSize:16}
     Rectangle {x:84;y:26;width:286;height:14;radius:7;color:"#28313a"
      Rectangle {width:parent.width*Math.max(0,Math.min(1,entry.lmsVolume/120));height:parent.height;radius:7;color:"#83dfc6"}
      MouseArea {anchors.fill:parent;enabled:entry.lmsVolumeReachable;onPressed:{entry.volumeDragging=true;entry.setVolumeFromX(mouse.x,parent.width);}onPositionChanged:{if(pressed)entry.setVolumeFromX(mouse.x,parent.width);}onReleased:entry.volumeRelease()}
     }
     Text {x:parent.width-64;y:20;width:48;horizontalAlignment:Text.AlignRight;text:entry.lmsVolumeReachable?Math.round(entry.lmsVolume):"--";color:entry.lmsVolumeReachable?"#83dfc6":"#a3acb8";font.pixelSize:16}
    }

    MouseArea {x:24;y:646;width:80;height:56;z:1000000;onClicked:entry.cycleMode()}
    MouseArea {x:109;y:634;width:74;height:74;z:1000000;onClicked:entry.prevTrack()}
    MouseArea {x:188;y:624;width:104;height:104;z:1000000;onClicked:entry.togglePlay()}
    MouseArea {x:297;y:634;width:74;height:74;z:1000000;onClicked:entry.nextTrack()}
    MouseArea {x:376;y:646;width:80;height:56;z:1000000;onClicked:{entry.queueOpen=true;entry.playerOpen=false;entry.pollUiStatus();}}
    MouseArea {x:24;y:578;width:432;height:28;z:1000000;enabled:entry.lmsDuration>0;onPressed:{entry.seekDragging=true;entry.setSeekFromX(mouse.x,parent.width);}onPositionChanged:{if(pressed)entry.setSeekFromX(mouse.x,parent.width);}onReleased:entry.commitSeek()}
    MouseArea {x:84;y:762;width:286;height:14;z:1000000;enabled:entry.lmsVolumeReachable;onPressed:{entry.volumeDragging=true;entry.setVolumeFromX(mouse.x,286);}onPositionChanged:{if(pressed)entry.setVolumeFromX(mouse.x,286);}onReleased:entry.volumeRelease()}
   }

   Rectangle {objectName:"LmsQueuePage";anchors.fill:parent;visible:entry.queueOpen;z:500000;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:"播放队列";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:"LMS · PLAY QUEUE";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsQueueBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:queueBackHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
      MouseArea {id:queueBackHit;anchors.fill:parent;onClicked:entry.closeQueue()}
     }
    }
    ListView {id:queueList;objectName:"LmsQueueList";x:24;y:116;width:432;height:parent.height-116;clip:true;spacing:6;model:entry.lmsQueue
     delegate: Rectangle {width:queueList.width;height:80;radius:12;color:parseInt(modelData["playlist index"],10)===entry.lmsCurIndex?"#1e2a2f":"#171b20";border.width:1;border.color:parseInt(modelData["playlist index"],10)===entry.lmsCurIndex?"#83dfc6":"#28313a"
      Rectangle {x:8;y:8;width:64;height:64;radius:8;color:"#222b34";Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:30}}
      Loader {x:8;y:8;width:64;height:64;sourceComponent:lmsCover
       property string coverId:modelData.artwork_track_id||modelData.id
       onLoaded:if(item){item.artworkId=coverId}
       onCoverIdChanged:if(item)item.artworkId=coverId
      }
      Text {x:80;y:10;width:300;text:modelData.title;color:"#eaeef3";font.pixelSize:19;elide:Text.ElideRight}
      Text {x:80;y:40;width:300;text:(modelData.artist||"")+" · "+(modelData.album||"");color:"#a3acb8";font.pixelSize:14;elide:Text.ElideRight}
      Text {x:parent.width-60;y:28;width:48;horizontalAlignment:Text.AlignRight;text:entry.fmtTime(modelData.duration);color:"#a3acb8";font.pixelSize:13}
      MouseArea {anchors.fill:parent;onClicked:entry.playQueueIndex(parseInt(modelData["playlist index"],10))}
     }
    }
    Text {x:24;y:200;width:432;horizontalAlignment:Text.AlignHCenter;visible:entry.lmsQueue.length===0;text:"队列为空";color:"#a3acb8";font.pixelSize:20}
   }

   Rectangle {objectName:"LmsPageJumpOverlay";anchors.fill:parent;visible:entry.pageJumpOpen;z:1000000;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:"跳转页面";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Rectangle {objectName:"LmsPageJumpCancel";x:parent.width-106;y:40;width:82;height:56;radius:28;color:pageJumpCancelHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"取消";color:"#eaeef3";font.pixelSize:21}
      MouseArea {id:pageJumpCancelHit;anchors.fill:parent;onClicked:entry.closePageJump()}
     }
    }
    Rectangle {x:24;y:124;width:432;height:80;radius:16;color:"#171b20";border.width:1;border.color:"#33414d"
     Text {x:0;anchors.verticalCenter:parent.verticalCenter;width:parent.width;horizontalAlignment:Text.AlignHCenter;text:entry.pageJumpValue.length>0?entry.pageJumpValue:"输入页码";color:entry.pageJumpValue.length>0?"#eaeef3":"#68737f";font.pixelSize:entry.pageJumpValue.length>0?40:26;font.bold:entry.pageJumpValue.length>0}
    }
    Grid {x:69;y:260;columns:3;columnSpacing:12;rowSpacing:12
     Repeater {model:entry.pageJumpKeys
      Rectangle {width:106;height:72;radius:12;color:pageJumpKeyHit.pressed?"#34424f":"#222b34"
       Text {anchors.centerIn:parent;text:modelData;color:"#eaeef3";font.pixelSize:modelData.length>1?20:30}
       MouseArea {id:pageJumpKeyHit;anchors.fill:parent;onClicked:{if(modelData==="清")entry.pageJumpClear();else if(modelData==="退")entry.pageJumpBackspace();else entry.pageJumpAppend(modelData);}}
      }
     }
    }
    Rectangle {x:24;y:604;width:432;height:64;radius:20;color:entry.pageJumpValue.length>0?"#83dfc6":"#3a4652"
     Text {anchors.centerIn:parent;text:"跳转";color:entry.pageJumpValue.length>0?"#10251d":"#7c8792";font.pixelSize:22;font.bold:true}
     MouseArea {anchors.fill:parent;enabled:entry.pageJumpValue.length>0;onClicked:entry.pageJumpConfirm()}
    }
   }

   Item {x:parent.width-94;y:10;width:70;height:18;z:990000
    Rectangle {x:0;y:3;width:26;height:13;radius:2;color:"transparent";border.width:1.5;border.color:entry.lmsBattery>=0?"#eaeef3":"#5c6670"}
    Rectangle {x:26;y:6;width:3;height:7;radius:1;color:entry.lmsBattery>=0?"#eaeef3":"#5c6670"}
    Rectangle {x:3;y:6;width:Math.max(1,Math.round(20*Math.max(0,Math.min(100,entry.lmsBattery>=0?entry.lmsBattery:0))/100));height:7;radius:1;color:"#83dfc6";visible:entry.lmsBattery>=0}
    Text {x:34;y:0;width:36;height:18;verticalAlignment:Text.AlignVCenter;text:entry.lmsBattery>=0?entry.lmsBattery+"%":"—";color:"#eaeef3";font.pixelSize:14;font.bold:true}
   }
   Rectangle {anchors.fill:parent;visible:entry.lmsHold;z:2000000;color:"#cc0b0f14"
    MouseArea {anchors.fill:parent}
    Text {anchors.centerIn:parent;text:"HOLD";color:"#83dfc6";font.pixelSize:48;font.bold:true}
    Text {anchors.horizontalCenter:parent.horizontalCenter;y:parent.height/2+58;text:"按键已锁定";color:"#a3acb8";font.pixelSize:20}
   }

   Component {id:lmsCover
    Item {id:coverRoot
     property string artworkId:""
     // Shared cover URLs for cache reuse: 132 for album cards/detail, 68 for lists/mini; 400 player art is not cached.
     readonly property int requestSize: width<=68?68:(width<=132?132:width)
     property int attempts:0
     property bool failed:false
     Image {id:coverImage;anchors.fill:parent
      source:coverRoot.artworkId.length&&coverRoot.requestSize>0?entry.coverUrl(coverRoot.artworkId,coverRoot.requestSize)+(coverRoot.attempts>0?"?retry="+coverRoot.attempts:""):""
      sourceSize.width:coverRoot.requestSize;sourceSize.height:coverRoot.requestSize
      fillMode:Image.PreserveAspectCrop;asynchronous:true;cache:coverRoot.requestSize<400
      onStatusChanged:{
       if(status===Image.Ready){coverRoot.failed=false;coverRetry.stop();}
       else if(status===Image.Error){
        if(coverRoot.attempts<3){coverRetry.interval=coverRoot.attempts===0?1000:(coverRoot.attempts===1?3000:6000);coverRetry.restart();}
        else {coverRoot.failed=true;}
       }
      }
     }
     Rectangle {anchors.fill:parent;visible:coverImage.status===Image.Loading||coverRetry.running||coverRoot.failed;color:coverRoot.failed?"#66000000":"#55000000"
      Text {anchors.centerIn:parent;text:coverRoot.failed?"↻":"···";color:coverRoot.failed?"#83dfc6":"#eaeef3";font.pixelSize:Math.max(12,Math.min(34,coverRoot.width*0.22));font.bold:true}
     }
     Timer {id:coverRetry;repeat:false;onTriggered:{coverRoot.attempts++;coverRoot.failed=false;}}
     onArtworkIdChanged:{attempts=0;failed=false;coverRetry.stop();}
    }
   }

  }
 }
}
