
onload = init
function init() {
	ticker.activate()
}


if(document.layers) 
  ticker = new NewsTicker(coord_ns[0],coord_ns[1],coord_ns[2],coord_ns[3]);
if(document.all || document.getElementById) 
  ticker = new NewsTicker(coord_ie[0],coord_ie[1],coord_ie[2],coord_ie[3]);

for (var i = 0; i < msgList.length; i++)
{
	ticker.addItem(msgList[i]);
}

ticker.build()

writeCSS(
ticker.css
)

function MM_reloadPage(init) {  //reloads the window if Nav4 resized
  if (init==true) with (navigator) {if ((appName=="Netscape")&&(parseInt(appVersion)==4)) {
    document.MM_pgW=innerWidth; document.MM_pgH=innerHeight; onresize=MM_reloadPage; }}
  else if (innerWidth!=document.MM_pgW || innerHeight!=document.MM_pgH) location.reload();
}
MM_reloadPage(true);

if(document.layers) document.write('<LINK REL="STYLESHEET" TYPE="TEXT/CSS" HREF="' + styleSheet_ns + '">');
if(document.all || document.getElementById) document.write('<LINK REL="STYLESHEET" TYPE="TEXT/CSS" HREF="' + styleSheet_ie + '">');
