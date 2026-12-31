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

 property bool pendingPlayer:false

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
 property var libraryAlbums:[]
 property var allAlbums:[]
 property var allPlaylists:[]
 property int allAlbumTotal:0
 property bool allLoading:false
 property bool uiStatusBusy:false
 property int lmsReqId:1
 property bool lmsConnected:false
 property var lmsQueue:[]
 property int lmsCurIndex:-1
 property string lmsMode:"stop"
 property int lmsShuffle:0
 property int lmsRepeat:0
 property real lmsTime:0
 property real lmsDuration:0
 property string lmsTitle:""
 property string lmsArtist:""
 property string lmsAlbum:""
 property string lmsArtwork:""
 property int lmsTrackId:-1
 property var lyricsLines:[]
 property bool lyricsSynced:false
 property int lyricsIndex:-1
 property string lyricsState:"idle"
 property string lyricsMessage:""
 property string lyricsTrackId:""
 property int lmsVolume:50
 property bool lmsVolumeReachable:false
 property bool volumeDragging:false
 property int volumePending:-1
 property bool seekDragging:false
 property real seekPreview:0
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
  if(typeof d.volume==="number"){entry.lmsVolumeReachable=true;if(!entry.volumeDragging)entry.lmsVolume=d.volume;}else entry.lmsVolumeReachable=false;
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
 function uiOpen(){return entry.libraryOpen||entry.allOpen||entry.playerOpen||entry.queueOpen;}
 function refreshPaint(){
  try{entry.update();}catch(e){}
  try{if(entry.rootItem)entry.rootItem.update();}catch(e){}
 }
 function coverUrl(id){return id?("http://192.168.1.186:9000/music/"+id+"/cover.jpg"):"";}
 function fmtTime(sec){sec=Math.max(0,Math.floor(sec||0));var m=Math.floor(sec/60),s=sec%60;return m+":"+(s<10?"0":"")+s;}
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
  entry.lmsRpc("-",["playlists",0,8,"tags:u"],function(ok,r){if(ok&&r.playlists_loop)entry.libraryPlaylists=r.playlists_loop;finish();});
  entry.lmsRpc("-",["albums",0,8,"sort:album","tags:alyj"],function(ok,r){if(ok&&r.albums_loop)entry.libraryAlbums=r.albums_loop;finish();});
 }
 function fetchRandom(){
  entry.lmsRpc("-",["albums",0,20,"sort:random","tags:alyj"],function(ok,r){if(ok&&r.albums_loop)entry.randomAlbums=r.albums_loop;});
 }
 function openLibrary(){
  if(!entry.pageOpen)return;
  entry.allOpen=false;entry.playerOpen=false;entry.queueOpen=false;entry.libraryOpen=true;
  entry.fetchLibrary();entry.pollUiStatus();
 }
 function closeLibrary(){entry.playerOpen=false;entry.queueOpen=false;entry.allOpen=false;entry.libraryOpen=false;}
 function openAll(kind){
  if(!entry.pageOpen)return;
  entry.allOpen=true;entry.libraryOpen=false;entry.playerOpen=false;entry.queueOpen=false;entry.allMode=kind;entry.allAlbums=[];entry.allPlaylists=[];entry.allAlbumTotal=0;entry.allLoading=true;
  if(kind==="albums")entry.fetchAllAlbums(0);
  else entry.lmsRpc("-",["playlists",0,500,"tags:u"],function(ok,r){entry.allLoading=false;if(ok&&r.playlists_loop)entry.allPlaylists=r.playlists_loop;});
 }
 function fetchAllAlbums(start){
  entry.allLoading=true;
  entry.lmsRpc("-",["albums",start,200,"sort:album","tags:alyj"],function(ok,r){
   entry.allLoading=false;
   if(!ok||!r.albums_loop)return;
   if(start===0)entry.allAlbums=r.albums_loop;else entry.allAlbums=entry.allAlbums.concat(r.albums_loop);
   if(typeof r.count==="number")entry.allAlbumTotal=r.count;
  });
 }
 function loadMoreAlbums(){if(entry.allMode==="albums"&&!entry.allLoading&&entry.allAlbums.length<entry.allAlbumTotal)entry.fetchAllAlbums(entry.allAlbums.length);}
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
  if(entry.lmsMode==="play")entry.lmsRpc(entry.lmsMac,["pause","1"],function(){});
  else if(entry.lmsMode==="pause")entry.lmsRpc(entry.lmsMac,["pause","0"],function(){});
  else entry.lmsRpc(entry.lmsMac,["play"],function(){});
 }
 function nextTrack(){entry.lmsRpc(entry.lmsMac,["playlist","index","+1"],function(){});}
 function prevTrack(){entry.lmsRpc(entry.lmsMac,["playlist","index","-1"],function(){});}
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
 function closePlayer(){entry.queueOpen=false;entry.playerOpen=false;entry.libraryOpen=true;}
 function closeQueue(){entry.queueOpen=false;entry.playerOpen=true;}
 function closeAll(){entry.allOpen=false;entry.libraryOpen=true;entry.pollUiStatus();}
 function closePlayerOrQueue(){if(entry.queueOpen)entry.closeQueue();else entry.closePlayer();}
 function pollUiStatus(){
  if(!entry.pageOpen||!entry.uiOpen()||entry.uiStatusBusy)return;
  entry.uiStatusBusy=true;
  var useQueue=entry.queueOpen;
  var cmd=useQueue?["status",0,100,"tags:galdJ"]:["status","-",1,"tags:galdJ"];
  entry.lmsRpc(entry.lmsMac,cmd,function(ok,r){
   entry.uiStatusBusy=false;
   if(!ok||!r)return;
   entry.lmsConnected=(r.player_connected===1||r.player_connected==="1");
   entry.lmsMode=r.mode||"stop";
   entry.lmsShuffle=parseInt(r["playlist shuffle"]||0,10)||0;
   entry.lmsRepeat=parseInt(r["playlist repeat"]||0,10)||0;
   entry.lmsTime=parseFloat(r.time||0);entry.lmsDuration=parseFloat(r.duration||0);
   var cur=parseInt(r.playlist_cur_index,10);if(isNaN(cur))cur=-1;entry.lmsCurIndex=cur;
   var q=r.playlist_loop||[],item=null,i;
   if(useQueue){entry.lmsQueue=q;for(i=0;i<q.length;i++){if(parseInt(q[i]["playlist index"],10)===cur){item=q[i];break;}}}
   else if(q.length)item=q[0];
   if(item){
    entry.lmsTitle=item.title||"";entry.lmsArtist=item.artist||"";entry.lmsAlbum=item.album||"";entry.lmsArtwork=item.artwork_track_id||"";entry.lmsTrackId=item.id||-1;
   }
   if(entry.playerOpen&&entry.lmsTrackId>0&&String(entry.lmsTrackId)!==String(entry.lyricsTrackId))entry.fetchLyrics(entry.lmsTrackId);
   if(entry.lyricsSynced)entry.updateLyricsIndex();
  });
 }
 function fetchLyrics(id){
  if(!id||String(id)===String(entry.lyricsTrackId))return;
  entry.lyricsTrackId=String(id);entry.lyricsState="loading";entry.lyricsMessage="歌词加载中…";entry.lyricsLines=[];entry.lyricsSynced=false;entry.lyricsIndex=-1;
  entry.lmsRpc(entry.lmsMac,["musicartistinfo","lyrics","track_id:"+id],function(ok,r){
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
 function volumeFromX(x,w){if(w>0)entry.setVolumeValue(x/w*120);}
 function volumeRelease(){entry.volumeDragging=false;if(entry.volumePending>=0){volumeSendTimer.stop();entry.sendVolume();}}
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
  entry.libraryOpen=false;entry.allOpen=false;entry.playerOpen=false;entry.queueOpen=false;entry.allMode="albums";
  entry.lmsQueue=[];entry.lmsTitle="";entry.lmsArtist="";entry.lmsAlbum="";entry.lmsArtwork="";entry.lmsTrackId=-1;
  entry.lyricsLines=[];entry.lyricsSynced=false;entry.lyricsIndex=-1;entry.lyricsState="idle";entry.lyricsMessage="";entry.lyricsTrackId="";
  entry.lmsVolumeReachable=false;entry.volumeDragging=false;entry.volumePending=-1;entry.seekDragging=false;entry.seekPreview=0;
  entry.page=pageComponent.createObject(entry.rootItem,{});
  if(!entry.page){entry.pageOpen=false;return;}
  entry.readKey();entry.readFx();
 }
 function closePage(){
  if(!entry.pageOpen)return;
  entry.wifiOff();
  entry.closeWifiPage();entry.fxPageOpen=false;entry.libraryOpen=false;entry.allOpen=false;entry.playerOpen=false;entry.queueOpen=false;entry.volumeDragging=false;entry.volumePending=-1;entry.seekDragging=false;
  entry.pageOpen=false;entry.requestEpoch++;entry.wifiPending=false;
  if(entry.page){entry.page.destroy();entry.page=null;}
 }
 function uninstall(){entry.closePage();}
 Component.onDestruction:uninstall()
 Timer {interval:1500;repeat:true;running:!entry.homeItem||(entry.homeItem.visible&&entry.nativeApp&&!entry.nativeApp.visible);onTriggered:entry.refresh()}
 Timer {interval:1000;repeat:true;running:entry.pageOpen;onTriggered:{entry.readStatus();entry.readFx();if(entry.uiOpen())entry.pollUiStatus();entry.refreshPaint();}}
 Timer {interval:2000;repeat:true;running:entry.pageOpen&&entry.key!=="";onTriggered:entry.refreshWifi()}
 Timer {interval:700;repeat:true;running:entry.wifiPageOpen&&entry.wifiScanning;onTriggered:entry.pollWifiScan()}
 Timer {interval:700;repeat:true;running:entry.wifiPageOpen&&entry.wifiConnectBusy&&entry.wifiConnectWaiting;onTriggered:entry.pollWifiConnect()}
 Timer {id:volumeSendTimer;interval:120;repeat:false;onTriggered:entry.sendVolume()}
 Timer {id:playerOpenTimer;interval:300;repeat:false;onTriggered:{if(entry.pendingPlayer){entry.pendingPlayer=false;entry.libraryOpen=false;entry.playerOpen=true;entry.queueOpen=false;entry.allOpen=false;entry.pollUiStatus();}}}
 Timer {interval:2500;repeat:true;running:entry.pageOpen&&entry.libraryOpen&&entry.randomAlbums.length===0;onTriggered:{if(entry.wifiUp&&!entry.libraryLoading)entry.fetchLibrary();}}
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
   Text {x:24;y:606;width:parent.width-48;color:"#a3acb8";font.pixelSize:15;lineHeight:1.35;wrapMode:Text.Wrap
    text:"无头模式仍可用手机 xTune / LMS Web 控播；点上方“音乐”进入本机曲库。\n进入本页会按需连接已保存 WiFi；离开时断开。\n开机不会自动连接 WiFi。"
   }
   Text {x:24;y:678;width:parent.width-48;color:"#83dfc6";font.pixelSize:15;lineHeight:1.35;wrapMode:Text.Wrap
    text:"音效与主系统、网易云分别保存；WiFi 由本页独立选择。"
   }
   Text {x:24;y:parent.height-54;width:parent.width-48;text:"LMS · SLIMPROTO";color:"#83dfc6";font.pixelSize:15;font.letterSpacing:2;horizontalAlignment:Text.AlignRight}

   // ---- Sony native effects page (single scroll, LMS-only profile) ----
   Rectangle {id:fxPage;objectName:"LmsEffectsPage";anchors.fill:parent;visible:entry.fxPageOpen;z:20;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:"音效";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:"LMS · SONY NATIVE FX";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsFxBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:fxBackHit.pressed?"#34424f":"#222b34"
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
   // ---- LMS music library / player UI ----
   Rectangle {id:libraryPage;objectName:"LmsLibraryPage";anchors.fill:parent;visible:entry.libraryOpen;z:400000;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:"音乐";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:"LMS · 随机 / 最近 / 播放列表 / 专辑";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsLibraryBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:libBackHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
      MouseArea {id:libBackHit;anchors.fill:parent;onClicked:entry.closeLibrary()}
     }
    }
    Flickable {id:libScroll;objectName:"LmsLibraryScroll";x:24;y:100;width:432;height:parent.height-176;contentWidth:432;contentHeight:libColumn.height+16;clip:true;boundsBehavior:Flickable.StopAtBounds;flickDeceleration:2000
     Column {id:libColumn;width:432;spacing:10
      Text {width:432;height:20;font.pixelSize:17;font.bold:true;color:"#eaeef3";text:"随机专辑"}
      Flickable {id:randomRowFlick;width:432;height:164;contentWidth:randomRow.width;contentHeight:164;clip:true;boundsBehavior:Flickable.StopAtBounds
       Row {id:randomRow;spacing:10
        Repeater {model:entry.randomAlbums
         Item {width:112;height:160
          Rectangle {x:0;y:0;width:112;height:112;radius:10;color:"#171b20"
           Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:44}
          }
          Image {x:0;y:0;width:112;height:112;source:"";fillMode:Image.PreserveAspectCrop;asynchronous:true;cache:true}
          Text {x:0;y:116;width:112;height:20;text:modelData.album;color:"#eaeef3";font.pixelSize:14;elide:Text.ElideRight}
          Text {x:0;y:138;width:112;height:16;text:modelData.artist;color:"#a3acb8";font.pixelSize:12;elide:Text.ElideRight}
          MouseArea {anchors.fill:parent;onClicked:entry.playAlbumId(modelData.id)}
         }
        }
       }
      }
      Rectangle {x:0;y:0;width:432;height:30;radius:15;color:"#1e242b"
       Text {x:14;anchors.verticalCenter:parent.verticalCenter;text:"换一批随机专辑";color:"#a3acb8";font.pixelSize:13}
       MouseArea {anchors.fill:parent;onClicked:entry.fetchRandom()}
      }
      Text {width:432;height:20;font.pixelSize:17;font.bold:true;color:"#eaeef3";text:"最近更新"}
      Flickable {id:recentRowFlick;width:432;height:164;contentWidth:recentRow.width;contentHeight:164;clip:true;boundsBehavior:Flickable.StopAtBounds
       Row {id:recentRow;spacing:10
        Repeater {model:entry.recentAlbums
         Item {width:112;height:160
          Rectangle {x:0;y:0;width:112;height:112;radius:10;color:"#171b20"
           Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:44}
          }
          Image {x:0;y:0;width:112;height:112;source:"";fillMode:Image.PreserveAspectCrop;asynchronous:true;cache:true}
          Text {x:0;y:116;width:112;height:20;text:modelData.album;color:"#eaeef3";font.pixelSize:14;elide:Text.ElideRight}
          Text {x:0;y:138;width:112;height:16;text:modelData.artist;color:"#a3acb8";font.pixelSize:12;elide:Text.ElideRight}
          MouseArea {anchors.fill:parent;onClicked:entry.playAlbumId(modelData.id)}
         }
        }
       }
      }
      Row {width:432;height:32
       Text {width:330;height:32;verticalAlignment:Text.AlignVCenter;font.pixelSize:17;font.bold:true;color:"#eaeef3";text:"播放列表"}
       Rectangle {width:82;height:28;radius:14;color:"#1e242b"
        Text {anchors.centerIn:parent;text:"全部";color:"#83dfc6";font.pixelSize:13}
        MouseArea {anchors.fill:parent;onClicked:entry.openAll("playlists")}
       }
      }
      Column {width:432;spacing:6
       Repeater {model:entry.libraryPlaylists
        Rectangle {width:432;height:58;radius:12;color:libPlayHit.pressed?"#1e242b":"#171b20";border.width:1;border.color:"#28313a"
         Text {x:14;y:8;width:360;text:modelData.playlist;color:"#eaeef3";font.pixelSize:18;elide:Text.ElideRight}
         Text {x:14;y:34;width:360;text:"播放列表";color:"#a3acb8";font.pixelSize:12}
         Text {x:parent.width-42;y:19;text:"▶";color:"#83dfc6";font.pixelSize:18}
         MouseArea {id:libPlayHit;anchors.fill:parent;onClicked:entry.playPlaylistId(modelData.id)}
        }
       }
      }
      Row {width:432;height:32
       Text {width:330;height:32;verticalAlignment:Text.AlignVCenter;font.pixelSize:17;font.bold:true;color:"#eaeef3";text:"专辑"}
       Rectangle {width:82;height:28;radius:14;color:"#1e242b"
        Text {anchors.centerIn:parent;text:"全部";color:"#83dfc6";font.pixelSize:13}
        MouseArea {anchors.fill:parent;onClicked:entry.openAll("albums")}
       }
      }
      Column {width:432;spacing:6
       Repeater {model:entry.libraryAlbums
        Rectangle {width:432;height:64;radius:12;color:libAlbumHit.pressed?"#1e242b":"#171b20";border.width:1;border.color:"#28313a"
         Rectangle {x:8;y:8;width:48;height:48;radius:8;color:"#222b34"
          Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:24}
         }
         Image {x:8;y:8;width:48;height:48;source:"";fillMode:Image.PreserveAspectCrop;asynchronous:true;cache:true}
         Text {x:68;y:8;width:320;text:modelData.album;color:"#eaeef3";font.pixelSize:17;elide:Text.ElideRight}
         Text {x:68;y:34;width:320;text:modelData.artist;color:"#a3acb8";font.pixelSize:13;elide:Text.ElideRight}
         MouseArea {id:libAlbumHit;anchors.fill:parent;onClicked:entry.playAlbumId(modelData.id)}
        }
       }
      }
      Item {width:432;height:8}
     }
    }
    Rectangle {x:0;y:parent.height-76;width:parent.width;height:76;color:"#14191e"
     Rectangle {x:0;y:0;width:parent.width;height:1;color:"#28313a"}
     MouseArea {width:parent.width-160;height:parent.height;onClicked:{entry.pendingPlayer=true;playerOpenTimer.restart();}}
     Rectangle {x:16;y:14;width:48;height:48;radius:8;color:"#171b20"
      Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:24}
     }
     Image {x:16;y:14;width:48;height:48;source:"";fillMode:Image.PreserveAspectCrop;asynchronous:true;cache:true}
     Text {x:76;y:10;width:parent.width-220;text:entry.lmsTitle||"还没有播放";color:"#eaeef3";font.pixelSize:17;elide:Text.ElideRight}
     Text {x:76;y:38;width:parent.width-220;text:entry.lmsArtist||"从曲库选择一张专辑";color:"#a3acb8";font.pixelSize:14;elide:Text.ElideRight}
     Rectangle {x:parent.width-132;y:16;width:56;height:44;radius:12;color:"#222b34"
      Text {anchors.centerIn:parent;text:entry.lmsMode==="play"?"暂停":"播放";color:"#eaeef3";font.pixelSize:15}
      MouseArea {anchors.fill:parent;onClicked:entry.togglePlay()}
     }
     Rectangle {x:parent.width-66;y:16;width:56;height:44;radius:12;color:"#222b34"
      Text {anchors.centerIn:parent;text:"下一首";color:"#eaeef3";font.pixelSize:13}
      MouseArea {anchors.fill:parent;onClicked:entry.nextTrack()}
     }
    }
   }

  Rectangle {id:allPage;objectName:"LmsAllListPage";anchors.fill:parent;visible:entry.allOpen;z:450000;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:entry.allMode==="albums"?"全部专辑":"全部播放列表";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:entry.allMode==="albums"?("LMS · 共 "+(entry.allAlbumTotal||entry.allAlbums.length)+" 张"):("LMS · 共 "+entry.allPlaylists.length+" 个");color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsAllBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:allBackHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
      MouseArea {id:allBackHit;anchors.fill:parent;onClicked:entry.closeAll()}
     }
    }
    ListView {id:allList;objectName:"LmsAllList";x:24;y:116;width:432;height:parent.height-116;clip:true;spacing:8;model:entry.allMode==="albums"?entry.allAlbums:entry.allPlaylists
     delegate: Rectangle {width:allList.width;height:entry.allMode==="albums"?72:58;radius:12;color:allHit.pressed?"#1e242b":"#171b20";border.width:1;border.color:"#28313a"
      Rectangle {visible:entry.allMode==="albums";x:8;y:8;width:56;height:56;radius:8;color:"#222b34";Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:26}}
      Image {visible:entry.allMode==="albums";x:8;y:8;width:56;height:56;source:"";fillMode:Image.PreserveAspectCrop;asynchronous:true;cache:true}
      Text {x:entry.allMode==="albums"?76:14;y:entry.allMode==="albums"?10:8;width:entry.allMode==="albums"?330:380;text:entry.allMode==="albums"?modelData.album:modelData.playlist;color:"#eaeef3";font.pixelSize:entry.allMode==="albums"?17:19;elide:Text.ElideRight}
      Text {x:entry.allMode==="albums"?76:14;y:entry.allMode==="albums"?38:34;width:entry.allMode==="albums"?330:380;text:entry.allMode==="albums"?modelData.artist:"播放列表";color:"#a3acb8";font.pixelSize:13;elide:Text.ElideRight}
      MouseArea {id:allHit;anchors.fill:parent;onClicked:entry.allMode==="albums"?entry.playAlbumId(modelData.id):entry.playPlaylistId(modelData.id)}
     }
     footer: Item {width:allList.width;height:(entry.allMode==="albums"&&entry.allAlbums.length<entry.allAlbumTotal)?70:0
      Rectangle {x:0;y:10;width:parent.width;height:48;radius:14;color:"#1e242b";visible:parent.height>0
       Text {anchors.centerIn:parent;text:entry.allLoading?"加载中…":"加载更多专辑";color:"#83dfc6";font.pixelSize:17}
       MouseArea {anchors.fill:parent;enabled:!entry.allLoading;onClicked:entry.loadMoreAlbums()}
      }
     }
    }
   }

   Rectangle {id:playerPage;objectName:"LmsPlayerPage";anchors.fill:parent;visible:entry.playerOpen;z:600000;color:"#101418"
    MouseArea {anchors.fill:parent}
    Rectangle {x:0;y:0;width:parent.width;height:100;color:"#14191e"
     Text {x:24;y:27;text:"正在播放";color:"#83dfc6";font.pixelSize:30;font.bold:true}
     Text {x:24;y:66;text:"LMS · NOW PLAYING";color:"#a3acb8";font.pixelSize:15;font.letterSpacing:1}
     Rectangle {objectName:"LmsPlayerBack";x:parent.width-106;y:40;width:82;height:56;radius:28;color:playerBackHit.pressed?"#34424f":"#222b34"
      Text {anchors.centerIn:parent;text:"返回";color:"#eaeef3";font.pixelSize:21}
      MouseArea {id:playerBackHit;anchors.fill:parent;onClicked:entry.closePlayer()}
     }
    }
    Rectangle {x:140;y:108;width:200;height:200;radius:14;color:"#171b20"
     Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:80}
    }
    Image {x:140;y:108;width:200;height:200;source:"";fillMode:Image.PreserveAspectCrop;asynchronous:true;cache:true}
    Text {x:24;y:316;width:432;horizontalAlignment:Text.AlignHCenter;text:entry.lmsTitle||"—";color:"#eaeef3";font.pixelSize:24;font.bold:true;elide:Text.ElideRight}
    Text {x:24;y:348;width:432;horizontalAlignment:Text.AlignHCenter;text:entry.lmsArtist||"未知艺术家";color:"#a3acb8";font.pixelSize:16;elide:Text.ElideRight}
    Text {x:24;y:372;width:432;horizontalAlignment:Text.AlignHCenter;text:entry.lmsAlbum||"";color:"#68737f";font.pixelSize:13;elide:Text.ElideRight}
    Rectangle {x:24;y:398;width:432;height:6;radius:3;color:"#28313a"
     Rectangle {width:parent.width*Math.max(0,Math.min(1,entry.seekDragging?entry.seekPreview:(entry.lmsDuration>0?entry.lmsTime/entry.lmsDuration:0)));height:parent.height;radius:3;color:"#83dfc6"}
    }
    MouseArea {x:24;y:386;width:432;height:28;enabled:entry.lmsDuration>0;onPressed:{entry.seekDragging=true;entry.setSeekFromX(mouse.x,parent.width);}onPositionChanged:{if(pressed)entry.setSeekFromX(mouse.x,parent.width);}onReleased:entry.commitSeek()}
    Text {x:24;y:408;text:entry.fmtTime(entry.seekDragging?entry.seekPreview*entry.lmsDuration:entry.lmsTime);color:"#a3acb8";font.pixelSize:13}
    Text {x:parent.width-100;y:408;width:76;horizontalAlignment:Text.AlignRight;text:entry.fmtTime(entry.lmsDuration);color:"#a3acb8";font.pixelSize:13}
    Rectangle {x:24;y:462;width:92;height:42;radius:21;color:"#222b34"
     Text {anchors.centerIn:parent;text:entry.modeLabel();color:"#eaeef3";font.pixelSize:16}
     MouseArea {anchors.fill:parent;onClicked:entry.cycleMode()}
    }
    Rectangle {x:144;y:454;width:56;height:56;radius:28;color:"#222b34"
     Text {anchors.centerIn:parent;text:"上一首";color:"#eaeef3";font.pixelSize:12}
     MouseArea {anchors.fill:parent;onClicked:entry.prevTrack()}
    }
    Rectangle {x:204;y:446;width:72;height:72;radius:36;color:"#83dfc6"
     Text {anchors.centerIn:parent;text:entry.lmsMode==="play"?"暂停":"播放";color:"#10251d";font.pixelSize:18;font.bold:true}
     MouseArea {anchors.fill:parent;onClicked:entry.togglePlay()}
    }
    Rectangle {x:284;y:454;width:56;height:56;radius:28;color:"#222b34"
     Text {anchors.centerIn:parent;text:"下一首";color:"#eaeef3";font.pixelSize:12}
     MouseArea {anchors.fill:parent;onClicked:entry.nextTrack()}
    }
    Rectangle {x:364;y:462;width:92;height:42;radius:21;color:"#222b34"
     Text {anchors.centerIn:parent;text:"播放队列";color:"#eaeef3";font.pixelSize:16}
     MouseArea {anchors.fill:parent;onClicked:{entry.queueOpen=true;entry.playerOpen=false;entry.pollUiStatus();}}
    }
    Rectangle {x:24;y:530;width:432;height:44;radius:14;color:"#171b20";opacity:entry.lmsVolumeReachable?1:0.55
     Text {x:14;y:14;text:"音量";color:"#eaeef3";font.pixelSize:15}
     Rectangle {x:68;y:16;width:286;height:12;radius:6;color:"#28313a"
      Rectangle {width:parent.width*Math.max(0,Math.min(1,entry.lmsVolume/120));height:parent.height;radius:6;color:"#83dfc6"}
      MouseArea {anchors.fill:parent;enabled:entry.lmsVolumeReachable;onPressed:{entry.volumeDragging=true;entry.setVolumeFromX(mouse.x,parent.width);}onPositionChanged:{if(pressed)entry.setVolumeFromX(mouse.x,parent.width);}onReleased:entry.volumeRelease()}
     }
     Text {x:parent.width-62;y:12;width:50;horizontalAlignment:Text.AlignRight;text:entry.lmsVolumeReachable?Math.round(entry.lmsVolume):"--";color:entry.lmsVolumeReachable?"#83dfc6":"#a3acb8";font.pixelSize:15}
    }
    Text {x:24;y:586;text:"歌词";color:"#83dfc6";font.pixelSize:16;font.letterSpacing:1}
    ListView {id:lyricsList;objectName:"LmsLyricsList";x:24;y:608;width:432;height:184;clip:true;model:entry.lyricsLines;visible:entry.lyricsState==="ok"&&entry.lyricsLines.length>0;currentIndex:entry.lyricsIndex>=0?entry.lyricsIndex:0;spacing:2
     onCurrentIndexChanged:{if(entry.lyricsSynced&&entry.lyricsIndex>=0)positionViewAtIndex(entry.lyricsIndex,ListView.Center);}
     delegate: Text {width:lyricsList.width;height:34;text:modelData.text;horizontalAlignment:Text.AlignHCenter;verticalAlignment:Text.AlignVCenter;elide:Text.ElideRight;color:index===entry.lyricsIndex&&entry.lyricsSynced?"#83dfc6":"#a3acb8";font.pixelSize:index===entry.lyricsIndex&&entry.lyricsSynced?19:16}
    }
    Text {x:24;y:640;width:432;horizontalAlignment:Text.AlignHCenter;visible:entry.lyricsState!=="ok"||entry.lyricsLines.length===0;text:entry.lyricsState==="loading"?"歌词加载中…":(entry.lyricsState==="none"?"暂无歌词":"等待播放");color:"#a3acb8";font.pixelSize:18}

    MouseArea {x:24;y:462;width:92;height:42;z:1000000;onClicked:entry.cycleMode()}
    MouseArea {x:144;y:454;width:56;height:56;z:1000000;onClicked:entry.prevTrack()}
    MouseArea {x:204;y:446;width:72;height:72;z:1000000;onClicked:entry.togglePlay()}
    MouseArea {x:284;y:454;width:56;height:56;z:1000000;onClicked:entry.nextTrack()}
    MouseArea {x:364;y:462;width:92;height:42;z:1000000;onClicked:{entry.queueOpen=true;entry.playerOpen=false;entry.pollUiStatus();}}
    MouseArea {x:24;y:386;width:432;height:28;z:1000000;enabled:entry.lmsDuration>0;onPressed:{entry.seekDragging=true;entry.setSeekFromX(mouse.x,parent.width);}onPositionChanged:{if(pressed)entry.setSeekFromX(mouse.x,parent.width);}onReleased:entry.commitSeek()}
    MouseArea {x:92;y:546;width:286;height:12;z:1000000;enabled:entry.lmsVolumeReachable;onPressed:{entry.volumeDragging=true;entry.setVolumeFromX(mouse.x,286);}onPositionChanged:{if(pressed)entry.setVolumeFromX(mouse.x,286);}onReleased:entry.volumeRelease()}   }

   Rectangle {id:queuePage;objectName:"LmsQueuePage";anchors.fill:parent;visible:entry.queueOpen;z:500000;color:"#101418"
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
     delegate: Rectangle {width:queueList.width;height:64;radius:12;color:parseInt(modelData["playlist index"],10)===entry.lmsCurIndex?"#1e2a2f":"#171b20";border.width:1;border.color:parseInt(modelData["playlist index"],10)===entry.lmsCurIndex?"#83dfc6":"#28313a"
      Rectangle {x:8;y:8;width:46;height:48;radius:8;color:"#222b34";Text {anchors.centerIn:parent;text:"♪";color:"#3a4652";font.pixelSize:22}}
      Image {x:8;y:8;width:46;height:48;source:"";fillMode:Image.PreserveAspectCrop;asynchronous:true;cache:true}
      Text {x:64;y:8;width:300;text:modelData.title;color:"#eaeef3";font.pixelSize:17;elide:Text.ElideRight}
      Text {x:64;y:32;width:300;text:(modelData.artist||"")+" · "+(modelData.album||"");color:"#a3acb8";font.pixelSize:13;elide:Text.ElideRight}
      Text {x:parent.width-60;y:20;width:48;horizontalAlignment:Text.AlignRight;text:entry.fmtTime(modelData.duration);color:"#a3acb8";font.pixelSize:12}
      MouseArea {anchors.fill:parent;onClicked:entry.playQueueIndex(parseInt(modelData["playlist index"],10))}
     }
    }
    Text {x:24;y:200;width:432;horizontalAlignment:Text.AlignHCenter;visible:entry.lmsQueue.length===0;text:"队列为空";color:"#a3acb8";font.pixelSize:20}
   }

  }
 }
}
