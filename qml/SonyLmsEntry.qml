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
 // The LMS entry owns its own WiFi panel, mirroring the File Sharing page's
 // zxdav WiFi selector. It does not depend on the File Sharing UI being open.
 property bool wifiPending:false
 property bool wifiUp:false
 property bool wifiWanted:false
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
 x:libraryPager&&librarySlot>=0?Math.floor(librarySlot/libraryPager.iconCountPerPage)*libraryPager.width+librarySlot%libraryPager.columnCount*width:0
 y:libraryPager&&librarySlot>=0?Math.floor((librarySlot%libraryPager.iconCountPerPage)/libraryPager.columnCount)*height:0
 width:libraryPager?libraryPager.cellWidth:240;height:libraryPager?libraryPager.cellHeight:100;z:91
 color:hit.pressed?"#202020":"transparent"
 visible:!pageOpen&&homeItem!==null&&librarySlot>=0&&homeItem.visible&&libraryPager&&!libraryPager.iconAnimation&&nativeApp&&!nativeApp.visible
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
 function statusText(){
  if(entry.statusState==="playing")return "正在播放";
  if(entry.statusState==="paused")return "已暂停";
  if(entry.statusState==="connected")return "LMS 已连接";
  if(entry.statusState==="stopped")return "已停止";
  return "等待 LMS 连接";
 }
 function readStatus(){
  if(!entry.pageOpen)return;
  var xhr=new XMLHttpRequest(),epoch=requestEpoch;
  xhr.onreadystatechange=function(){
   if(xhr.readyState!==4||epoch!==requestEpoch||!entry.pageOpen)return;
   if(xhr.status!==200&&xhr.status!==0)return;
   var lines=String(xhr.responseText||"").split(/\r?\n/),values={};
   for(var i=0;i<lines.length;i++){var p=lines[i].indexOf("=");if(p>0)values[lines[i].substring(0,p)]=lines[i].substring(p+1);}
   if(values.state){entry.statusState=values.state;entry.statusDetail=values.detail||"";entry.statusServer=values.server||"";}
  };
  xhr.open("GET","file:///tmp/lms-player.status");xhr.send();
 }
 function openPage(){
  if(entry.pageOpen||!entry.rootItem)return;
  entry.resetWifiPanel();entry.fxPageOpen=false;
  entry.pageOpen=true;entry.requestEpoch++;entry.key="";entry.wifiText="正在连接 WiFi…";
  entry.wifiUp=false;entry.wifiWanted=false;entry.wifiPending=false;
  entry.statusState="waiting";entry.statusDetail="";entry.statusServer="";
  entry.fxReachable=false;entry.fxProbed=false;entry.fxEnabled=false;entry.fxDirect=false;entry.fxDn=false;entry.fxEq=false;entry.fxDc=false;entry.fxVinyl=false;
  entry.fxEqBands=[0,0,0,0,0,0,0,0,0,0];
  entry.page=pageComponent.createObject(entry.rootItem,{});
  if(!entry.page){entry.pageOpen=false;return;}
  entry.readKey();entry.readFx();
 }
 function closePage(){
  if(!entry.pageOpen)return;
  entry.wifiOff();
  entry.closeWifiPage();entry.fxPageOpen=false;
  entry.pageOpen=false;entry.requestEpoch++;entry.wifiPending=false;
  if(entry.page){entry.page.destroy();entry.page=null;}
 }
 function uninstall(){entry.closePage();}
 Component.onDestruction:uninstall()
 Timer {interval:1500;repeat:true;running:!entry.homeItem||(entry.homeItem.visible&&entry.nativeApp&&!entry.nativeApp.visible);onTriggered:entry.refresh()}
 Timer {interval:1000;repeat:true;running:entry.pageOpen;onTriggered:{entry.readStatus();entry.readFx();}}
 Timer {interval:2000;repeat:true;running:entry.pageOpen&&entry.key!=="";onTriggered:entry.refreshWifi()}
 Timer {interval:700;repeat:true;running:entry.wifiPageOpen&&entry.wifiScanning;onTriggered:entry.pollWifiScan()}
 Timer {interval:700;repeat:true;running:entry.wifiPageOpen&&entry.wifiConnectBusy&&entry.wifiConnectWaiting;onTriggered:entry.pollWifiConnect()}
 Item {x:12;y:(entry.height-height)/2;width:64;height:64;scale:Math.min(1,Math.max(0,(entry.height-4)/64))
  Rectangle {anchors.fill:parent;radius:32;color:"#000000";border.color:"#83dfc6";border.width:2;antialiasing:true}
  Text {anchors.centerIn:parent;text:"LMS";color:"#83dfc6";font.pixelSize:20;font.bold:true;font.letterSpacing:1}
 }
 Text {x:84;width:Math.max(0,entry.width-96);anchors.verticalCenter:parent.verticalCenter;text:"LMS";color:"#eeeeee";font.pixelSize:24;elide:Text.ElideRight}
 MouseArea {id:hit;objectName:"SonyLmsHit";anchors.fill:parent;enabled:!entry.pageOpen;onClicked:entry.openPage()}
 Component {id:pageComponent
  Rectangle {
   id:lmsPage;objectName:"SonyLmsPage";anchors.fill:parent;z:100000;color:"#101418"
   MouseArea {anchors.fill:parent}
   Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
    Text {x:24;y:27;text:"LMS";color:"#83dfc6";font.pixelSize:30;font.bold:true}
    Text {x:24;y:66;text:"WALKMAN · ZX300 · SlimProto";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
    Rectangle {objectName:"LmsClose";x:parent.width-106;y:22;width:82;height:56;radius:28;color:closeHit.pressed?"#34424f":"#222b34"
     Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
     MouseArea {id:closeHit;anchors.fill:parent;onClicked:entry.closePage()}
    }
   }
   Text {objectName:"LmsState";x:24;y:128;width:parent.width-48;text:entry.statusLabel;color:"#eaeef3";font.pixelSize:26;font.bold:true;elide:Text.ElideRight}
   Text {objectName:"LmsDetail";x:24;y:168;width:parent.width-48;text:entry.statusDetail||"等待 ZX300A-LMS 注册";color:"#a3acb8";font.pixelSize:17;wrapMode:Text.Wrap}
   Rectangle {x:24;y:218;width:parent.width-48;height:112;radius:16;color:"#171b20";border.width:1;border.color:"#28313a"
    Text {x:18;y:14;width:parent.width-36;text:"播放器";color:"#83dfc6";font.pixelSize:16;font.letterSpacing:1}
    Text {x:18;y:40;width:parent.width-36;text:"ZX300A-LMS";color:"#eaeef3";font.pixelSize:25;font.bold:true}
    Text {x:18;y:78;width:parent.width-36;text:"服务器  "+(entry.statusServer||"192.168.1.186:3483");color:"#a3acb8";font.pixelSize:17;elide:Text.ElideRight}
   }
   Text {x:24;y:344;width:parent.width-48;color:"#a3acb8";font.pixelSize:17;wrapMode:Text.Wrap
    text:"在手机 xTune 或 LMS Web 里选择 ZX300A-LMS 播放。"
   }
   Text {x:24;y:386;text:"设置";color:"#83dfc6";font.pixelSize:16;font.letterSpacing:1}
   Rectangle {objectName:"LmsFxRow";x:24;y:412;width:parent.width-48;height:86;radius:16;color:fxRowHit.pressed?"#1e242b":"#171b20";border.width:1;border.color:"#28313a"
    Text {x:18;y:10;text:"音效";color:"#eaeef3";font.pixelSize:24;font.bold:true}
    Text {x:18;y:42;width:parent.width-130;text:entry.fxSummary();color:entry.fxReachable?"#83dfc6":"#a3acb8";font.pixelSize:15;elide:Text.ElideRight}
    Text {x:18;y:63;width:parent.width-130;text:"Sony 原生音效 · 与主系统、网易云分开保存";color:"#a3acb8";font.pixelSize:12;elide:Text.ElideRight}
    Rectangle {x:parent.width-104;y:24;width:86;height:38;radius:19;color:"#222b34"
     Text {anchors.centerIn:parent;text:"打开";color:"#eaeef3";font.pixelSize:17}
    }
    MouseArea {id:fxRowHit;anchors.fill:parent;onClicked:{entry.fxPageOpen=true;entry.readFx();}}
   }
   Rectangle {objectName:"LmsWifiBar";x:24;y:512;width:parent.width-48;height:58;radius:16;color:"#171b20"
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
   Text {x:24;y:590;width:parent.width-48;color:"#a3acb8";font.pixelSize:16;lineHeight:1.35;wrapMode:Text.Wrap
    text:"进入本页会按需连接已保存 WiFi；离开时断开。\n开机不会自动连接 WiFi。"
   }
   Text {x:24;y:652;width:parent.width-48;color:"#83dfc6";font.pixelSize:15;lineHeight:1.35;wrapMode:Text.Wrap
    text:"音效与主系统、网易云分别保存；WiFi 由本页独立选择。"
   }
   Text {x:24;y:parent.height-54;width:parent.width-48;text:"LMS · SLIMPROTO";color:"#83dfc6";font.pixelSize:15;font.letterSpacing:2;horizontalAlignment:Text.AlignRight}

   // ---- Sony native effects page (single scroll, LMS-only profile) ----
   Rectangle {id:fxPage;objectName:"LmsEffectsPage";anchors.fill:parent;visible:entry.fxPageOpen;z:20;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:"音效";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:"LMS · SONY NATIVE FX";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsFxBack";x:parent.width-106;y:22;width:82;height:56;radius:28;color:fxBackHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
      MouseArea {id:fxBackHit;anchors.fill:parent;onClicked:entry.fxPageOpen=false}
     }
    }
    Flickable {id:fxScroll;objectName:"LmsEffectsScroll";x:24;y:116;width:432;height:parent.height-116;contentWidth:432;contentHeight:fxColumn.height+20;clip:true;boundsBehavior:Flickable.StopAtBounds;flickDeceleration:2000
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
   Rectangle {id:wifiPage;objectName:"LmsWifiPage";anchors.fill:parent;z:30;visible:entry.wifiPageOpen;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:"选择 WiFi";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:"LMS · WIFI";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsWifiBack";x:parent.width-106;y:22;width:82;height:56;radius:28;color:wifiBackHit.pressed?"#34424f":"#222b34"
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
    Rectangle {id:wifiPasswordPage;objectName:"LmsWifiPwPage";anchors.fill:parent;visible:entry.wifiPasswordMode;color:"#101418";z:5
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
  }
 }
}
