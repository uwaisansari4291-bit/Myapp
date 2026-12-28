<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
  <meta name="theme-color" content="#080706"><meta name="description" content="LAFZ — Alfaaz jo dil ko chhoo jaayein">
  <title>LAFZ — Royal Shayari</title>
  <style>
@import url('https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;500;600;700&family=Noto+Nastaliq+Urdu&display=swap');
:root{--bg:#080706;--panel:#100d09;--gold:#e8b94e;--gold2:#ffd979;--muted:#b9a16b;--line:#8c6424;--text:#fff4d8}
*{box-sizing:border-box}body{margin:0;background:radial-gradient(ellipse at top,#21170a 0,#080706 48%);color:var(--text);font-family:'Cormorant Garamond',Georgia,serif;padding-bottom:90px}button,input,textarea,select{font:inherit}button{cursor:pointer;color:inherit}.hidden{display:none!important}
.splash{position:fixed;inset:0;z-index:20;background:radial-gradient(circle at 50% 35%,#39240c,#050403 65%);display:flex;align-items:center;justify-content:center;flex-direction:column;transition:opacity .7s}.splash.done{opacity:0;pointer-events:none}.moon{font-size:85px;color:#f7c65c;text-shadow:0 0 25px #c98720}.crown{font-size:42px;color:var(--gold)}.brand-urdu{font-size:60px;color:var(--gold2);font-family:serif;text-shadow:0 0 15px #c88b24}.brand{font-size:48px;letter-spacing:9px;color:var(--gold2)}.splash p{font-size:23px;font-style:italic;color:#f5d68e}.loader{width:170px;border:1px solid var(--gold);height:8px;border-radius:20px;margin-top:35px}.loader i{display:block;width:65%;height:100%;background:var(--gold);border-radius:20px;animation:load 1.2s infinite alternate}@keyframes load{to{width:100%}}
.topbar{height:70px;display:flex;align-items:center;justify-content:space-between;padding:0 20px;border-bottom:1px solid #503916;position:sticky;top:0;background:#090705ed;z-index:5}.icon-btn{background:none;border:0;color:var(--gold);font-size:30px}.brand-small{text-align:center;color:var(--gold2);display:flex;flex-direction:column;line-height:1}.brand-small span{font-size:27px}.brand-small b{letter-spacing:4px;font-size:18px}.hero{padding:12px 16px}.tagline{text-align:center;color:var(--gold2);font-size:20px;font-weight:600;margin:3px 0 15px}.tagline span{color:#f44}.language-row{display:flex;gap:7px;justify-content:center;flex-wrap:wrap}.lang,.outline-btn{background:#0a0806;border:1px solid var(--line);border-radius:30px;padding:9px 14px;color:#f4d68e}.lang.active,.gold-btn{background:linear-gradient(120deg,#b77b19,#ffe18a,#bd831f);color:#1b1002;border:1px solid #ffe39a;font-weight:bold;box-shadow:0 0 13px #bd831f55}.featured{margin:20px auto 8px;max-width:650px;min-height:170px;border:1px solid var(--gold);border-radius:17px;padding:15px;display:grid;grid-template-columns:105px 1fr;gap:14px;background:linear-gradient(110deg,#1c1309,#080706);box-shadow:inset 0 0 20px #8c642422}.featured-art{border-radius:12px;background:linear-gradient(145deg,#5d3115,#120c08);display:grid;place-items:center;font-size:54px;color:#ffd46e}.featured-art span{font-size:25px;color:#f44}.featured small{color:var(--gold);letter-spacing:2px}.featured p{font-size:20px;white-space:pre-line;margin:8px 0 12px}.section-head{text-align:center;color:var(--gold2);font-size:27px;font-weight:700;margin:22px 0 12px}.section-head span{color:var(--gold);padding:0 12px}.categories{display:flex;gap:9px;overflow-x:auto;padding:0 15px 12px;scrollbar-width:none}.category{min-width:90px;flex:1;max-width:125px;background:linear-gradient(145deg,#211609,#090706);border:1px solid var(--gold);border-radius:15px;padding:12px 6px;display:flex;flex-direction:column;align-items:center;gap:7px;box-shadow:inset 0 0 12px #d59a2630}.category b{font-size:30px;color:var(--gold)}.category span{text-align:center;font-size:17px;font-style:italic}.category.active{background:linear-gradient(145deg,#68440f,#171006);box-shadow:0 0 15px #d99c3544}.toolbar{display:flex;align-items:center;justify-content:space-between;padding:10px 16px}.toolbar h2{font-size:23px;color:var(--gold2);margin:0}.toolbar small{font-size:14px;color:#b89a5b}.shayari-list{padding:0 14px;display:grid;gap:12px}.shayari-card{border:1px solid var(--line);border-radius:14px;background:linear-gradient(110deg,#171008,#080706);padding:16px;box-shadow:0 5px 16px #0008}.shayari-card p{font-size:21px;line-height:1.45;white-space:pre-line;text-align:center;margin:4px 0 15px}.card-actions{display:flex;justify-content:center;gap:8px;flex-wrap:wrap}.card-actions button,.action-row button{background:#080706;border:1px solid #8e6728;border-radius:25px;padding:7px 13px;color:#f6d68e}.card-actions .liked{color:#ff5268}.photo-maker{margin:28px 14px;padding:18px;border:1px solid var(--gold);border-radius:17px;text-align:center;background:#100c07}.photo-maker h2{color:var(--gold2);margin:0}.photo-maker p{color:#c7ae78}.upload-btn{display:inline-block;padding:10px 18px;border:1px solid var(--gold);border-radius:30px;color:var(--gold2);margin:8px}.upload-btn input{display:none}canvas{width:100%;max-width:360px;display:block;margin:12px auto;border:1px solid var(--line);border-radius:10px;background:#080706}.photo-maker textarea{width:100%;min-height:75px;background:#080706;color:var(--text);border:1px solid var(--line);border-radius:10px;padding:12px}.maker-actions{display:flex;gap:9px;justify-content:center;margin-top:10px}.gold-btn{border-radius:25px;padding:10px 18px}.bottom-nav{position:fixed;bottom:0;left:0;right:0;height:76px;background:#090705f5;border-top:1px solid var(--line);display:flex;justify-content:space-around;align-items:center;z-index:6}.nav-item,.nav-center{border:0;background:none;color:var(--gold);font-size:25px;display:flex;flex-direction:column;align-items:center}.nav-item small{font-size:13px;color:#e8d3a3}.nav-item.active small{color:#ffdc7b}.nav-center{width:55px;height:55px;border:2px solid var(--gold);border-radius:50%;font-size:29px;background:radial-gradient(#53350c,#0a0806);box-shadow:0 0 12px #dba43e55}.drawer-backdrop{display:none;position:fixed;inset:0;background:#000a;z-index:8}.drawer{position:fixed;top:0;bottom:0;left:-290px;width:270px;background:#100c07;border-right:1px solid var(--gold);z-index:9;padding:35px 20px;transition:left .25s}.drawer.open{left:0}.drawer-backdrop.show{display:block}.drawer button:not(.close){display:block;width:100%;text-align:left;padding:13px;background:none;border:0;border-bottom:1px solid #493519;color:var(--gold2);font-size:18px}.drawer .brand-urdu{text-align:center}.drawer h2{text-align:center;color:var(--gold);letter-spacing:5px}.drawer p{text-align:center;color:#cbb17b}.close{border:0;background:none;color:var(--gold);font-size:27px;float:right}dialog{background:#100c07;color:var(--text);border:1px solid var(--gold);border-radius:16px;width:min(92%,520px);max-height:85vh;overflow:auto}dialog::backdrop{background:#000b}.dialog-head{display:flex;justify-content:space-between;align-items:center;border-bottom:1px solid #65491e}.dialog-head h2{color:var(--gold2)}.setting{display:flex;justify-content:space-between;gap:15px;padding:15px 4px;border-bottom:1px solid #493519;color:#f3d99d}.setting select{background:#080706;color:var(--gold2);border:1px solid var(--line);border-radius:7px;padding:6px}.about{text-align:center;color:#bca16d;line-height:1.7}.detail-text{font-size:24px;line-height:1.5;text-align:center;white-space:pre-line;padding:24px 5px}.action-row{display:flex;justify-content:center;gap:8px;flex-wrap:wrap;margin:10px 0}.search-input{width:100%;padding:12px;background:#080706;color:white;border:1px solid var(--line);border-radius:10px;margin:15px 0}.search-result{padding:12px;border-bottom:1px solid #493519;white-space:pre-line;cursor:pointer}.empty{text-align:center;color:#c8ad74;padding:30px}.midnight{--bg:#050914;--panel:#091326;--gold:#80bfff;--gold2:#c3e2ff;--line:#345c86;--text:#eaf5ff}body.midnight{background:radial-gradient(ellipse at top,#10213c,#050914 55%)}@media(min-width:700px){main{max-width:760px;margin:auto}.shayari-list{grid-template-columns:1fr 1fr}.topbar{justify-content:space-around}.photo-maker{max-width:700px;margin:30px auto}}

</style>
</head>
<body>
  <div id="splash" class="splash"><div class="moon">☾</div><div class="crown">♛</div><div class="brand-urdu">لفظ</div><div class="brand">LAFZ</div><p>Har Lafz mein ek Ehsaas...</p><div class="loader"><i></i></div></div>
  <header class="topbar"><button class="icon-btn" id="menuBtn" aria-label="Menu">☰</button><div class="brand-small"><span>لفظ</span><b>LAFZ</b></div><button class="icon-btn" id="searchBtn" aria-label="Search">⌕</button></header>
  <main id="app" class="hidden">
    <section class="hero">
      <p class="tagline">Alfaaz jo dil ko chhoo jaayein... <span>♥</span></p>
      <div class="language-row" id="languageRow"><button class="lang active" data-lang="Roman Urdu">Roman Urdu</button><button class="lang" data-lang="हिंदी">हिंदी</button><button class="lang" data-lang="اردو">اردو</button><button class="lang" data-lang="English">English</button></div>
      <article class="featured"><div class="featured-art">🌙 <span>♥</span></div><div><small>AAJ KI SHAYARI</small><p id="featuredText"></p><button class="outline-btn" id="featuredRead">Read More →</button></div></article>
    </section>
    <section class="section-head"><span>✧</span> Categories <span>✧</span></section>
    <section class="categories">
      <button class="category active" data-category="love"><b>❤️</b><span>Love<br>Shayari</span></button>
      <button class="category" data-category="sad"><b>🥀</b><span>Sad<br>Shayari</span></button>
      <button class="category" data-category="attitude"><b>♛</b><span>Attitude<br>Shayari</span></button>
      <button class="category" data-category="dosti"><b>🤝</b><span>Dosti<br>Shayari</span></button>
      <button class="category" data-category="life"><b>✨</b><span>Life<br>Shayari</span></button>
    </section>
    <section class="toolbar"><h2 id="listTitle">Love Shayari <small id="count"></small></h2><button class="outline-btn" id="allBtn">All Shayari</button></section>
    <section id="shayariList" class="shayari-list"></section>
    <section class="photo-maker">
      <h2>✦ Photo Status Maker ✦</h2><p>Apni photo par pasand ki shayari likho</p>
      <label class="upload-btn">＋ Select Photo<input id="photoInput" type="file" accept="image/*"></label>
      <canvas id="statusCanvas" width="900" height="1100"></canvas>
      <textarea id="statusText" placeholder="Yahan apni shayari likhein..."></textarea>
      <div class="maker-actions"><button class="gold-btn" id="makeStatus">Create Status</button><button class="outline-btn" id="downloadStatus">Download HD</button></div>
    </section>
  </main>
  <nav class="bottom-nav"><button class="nav-item active" data-tab="home">⌂<small>Home</small></button><button class="nav-item" data-tab="favourite">♡<small>Favourite</small></button><button class="nav-center" id="makerNav">✒</button><button class="nav-item" data-tab="daily">☼<small>Daily</small></button><button class="nav-item" data-tab="settings">⚙<small>Settings</small></button></nav>
  <div class="drawer-backdrop" id="drawerBackdrop"></div><aside class="drawer" id="drawer"><button class="close" id="closeDrawer">×</button><div class="brand-urdu">لفظ</div><h2>LAFZ</h2><p>Alfaaz jo dil ko chhoo jaayein...</p><button data-tab="home">⌂ Home</button><button data-tab="favourite">♡ My Favourite</button><button data-tab="settings">⚙ Settings</button><button id="shareApp">↗ Share App</button></aside>
  <dialog id="settingsDialog"><div class="dialog-head"><h2>⚙ Settings</h2><button class="close" id="closeSettings">×</button></div><label class="setting">Daily Shayari Notification <input type="checkbox" id="notifications"></label><label class="setting">Font Style <select id="fontStyle"><option value="serif">Royal Serif</option><option value="sans-serif">Modern</option><option value="cursive">Elegant</option></select></label><label class="setting">Background Theme <select id="theme"><option value="dark">Black & Gold</option><option value="midnight">Midnight Blue</option></select></label><button class="setting" id="shareSetting">Share App ↗</button><p class="about">LAFZ PRO · Version 1.0<br>Made with ♥ for Shayari lovers</p></dialog>
  <dialog id="detailDialog"><div class="dialog-head"><h2>Shayari ❤️</h2><button class="close" id="closeDetail">×</button></div><div id="detailText" class="detail-text"></div><div class="action-row"><button id="copyDetail">▣ Copy</button><button id="shareDetail">↗ Share</button><button id="favDetail">♡ Favourite</button></div></dialog>
  <dialog id="searchDialog"><div class="dialog-head"><h2>Search Shayari</h2><button class="close" id="closeSearch">×</button></div><input id="searchInput" class="search-input" placeholder="Search in 125+ shayari..."><div id="searchResults"></div></dialog>
  <script>
const all=[{"id":"love-01","category":"love","text":"Teri muskurahat se roshan meri shaam hoti hai
Tera zikr aaye to har dhadkan khaas hoti hai"},{"id":"love-02","category":"love","text":"Mohabbat lafzon ki mohtaaj nahi hoti
Khamoshi mein bhi dil ki awaaz hoti hai"},{"id":"love-03","category":"love","text":"Tere saath guzra har lamha yaad rehta hai
Dil ko tera hi khayal din raat rehta hai"},{"id":"love-04","category":"love","text":"Chaand bhi फीका लगे jab tera noor yaad aaye
Raat bhi mehki lage jab tera paighaam aaye"},{"id":"love-05","category":"love","text":"Teri aankhon mein ek sukoon sa milta hai
Jaise thake hue dil ko ghar milta hai"},{"id":"love-06","category":"love","text":"Faasle hon phir bhi rishta kam nahi hota
Sachcha pyaar kabhi mausam ka mohtaaj nahi hota"},{"id":"love-07","category":"love","text":"Tera naam likha hai dil ki kitaab mein
Har dua mein tu hai mere khwaab mein"},{"id":"love-08","category":"love","text":"Har mulaqat ek nayi kahani ban jaati hai
Teri saadgi dil ki nishani ban jaati hai"},{"id":"love-09","category":"love","text":"Tere bina bhi tera ehsaas rehta hai
Dil ke paas tera hi paas rehta hai"},{"id":"love-10","category":"love","text":"Pyaar woh nahi jo har pal jataya jaaye
Pyaar woh hai jo har haal nibhaya jaaye"},{"id":"love-11","category":"love","text":"Teri baaton mein subah ka ujala hai
Tera saath mere liye sabse nirala hai"},{"id":"love-12","category":"love","text":"Dil ne chuna hai tujhe be-sabab nahi
Tu meri dua hai koi khwaab nahi"},{"id":"love-13","category":"love","text":"Tere khayalon se mehfil saja lete hain
Tanhai mein bhi hum muskura lete hain"},{"id":"love-14","category":"love","text":"Ek tera saath mil jaaye safar mein
Phir kya rakha hai duniya ke shehar mein"},{"id":"love-15","category":"love","text":"Teri yaad ka mausam dil mein rehta hai
Har pal tera ehsaas saath rehta hai"},{"id":"love-16","category":"love","text":"Na chaand chahiye na sitaron ki bahaar
Bas tera saath ho aur rahe pyaar"},{"id":"love-17","category":"love","text":"Teri hansi se din mera ban jaata hai
Tera gham bhi apna sa lag jaata hai"},{"id":"love-18","category":"love","text":"Dil ki har dhun tera naam gaati hai
Meri har raah teri ore jaati hai"},{"id":"love-19","category":"love","text":"Ishq mein shor nahi, ehsaas hota hai
Jo dil se ho wahi khaas hota hai"},{"id":"love-20","category":"love","text":"Tere saath khamoshi bhi geet lagti hai
Teri maujoodgi har jeet lagti hai"},{"id":"love-21","category":"love","text":"Har dua mein tera sukoon maanga hai
Maine rab se tera junoon maanga hai"},{"id":"love-22","category":"love","text":"Tere qareeb waqt tham sa jaata hai
Dil ka har kona muskuraata hai"},{"id":"love-23","category":"love","text":"Tu mile ya na mile, dua rahegi
Teri khushi meri sada rahegi"},{"id":"love-24","category":"love","text":"Tere naam se dil ko qarar aata hai
Jaise baarish se gul khil jaata hai"},{"id":"love-25","category":"love","text":"Mohabbat ka matlab tujhse jaana hai
Dil ne tujhe hi apna maana hai"},{"id":"sad-01","category":"sad","text":"Kuch dard alfaaz mein dhal nahi paate
Kuch log dil se kabhi nikal nahi paate"},{"id":"sad-02","category":"sad","text":"Muskurana aadat bana li humne
Gham ko khamoshi mein chhupa li humne"},{"id":"sad-03","category":"sad","text":"Waqt badla to chehre bhi badal gaye
Jinhe apna kaha woh raaste badal gaye"},{"id":"sad-04","category":"sad","text":"Tanhai se ab dosti si ho gayi
Yaadon ki baarish roz ki ho gayi"},{"id":"sad-05","category":"sad","text":"Jo baat dil mein thi keh na sake
Jo apne the unhe rok na sake"},{"id":"sad-06","category":"sad","text":"Har khushi ke peeche ek kahani hai
Har khamoshi mein chhupi pareshani hai"},{"id":"sad-07","category":"sad","text":"Kuch vaade hawa ke saath ud gaye
Kuch apne waqt ke saath mud gaye"},{"id":"sad-08","category":"sad","text":"Dil ko samjhaya bahut magar
Yaad teri aati rahi har pehar"},{"id":"sad-09","category":"sad","text":"Aankhon ne jo dekha woh keh na paayi
Khamoshi ne har baat samjhaayi"},{"id":"sad-10","category":"sad","text":"Rishton ki kitaab mein panne kam pad gaye
Hum sach likhte rahe, woh humse judaa ho gaye"},{"id":"sad-11","category":"sad","text":"Ab shikayat bhi kis se karein
Jab apne hi samajhne se rahe"},{"id":"sad-12","category":"sad","text":"Kuch khwaab adhure reh jaate hain
Kuch log yaadon mein bas jaate hain"},{"id":"sad-13","category":"sad","text":"Dil toot kar bhi awaaz nahi karta
Har dard har kisi ko raaz nahi karta"},{"id":"sad-14","category":"sad","text":"Woh pal bhi kya pal the jo guzar gaye
Hum wahin rahe, log kidhar gaye"},{"id":"sad-15","category":"sad","text":"Aaj phir yaadon ka diya jalaya hai
Dil ne chupke se tera naam dohraya hai"},{"id":"sad-16","category":"sad","text":"Har kisi ko apna samajhna bhool thi
Dil ki saadgi hi meri bhool thi"},{"id":"sad-17","category":"sad","text":"Khaali kamre bhi sawaal karte hain
Tere jaane ke baad khayal karte hain"},{"id":"sad-18","category":"sad","text":"Jo keh na sake woh aankhon mein raha
Ek adhoora sa qissa saanson mein raha"},{"id":"sad-19","category":"sad","text":"Raat bhar chaand se baatein hoti rahi
Dil mein purani mulaqatein hoti rahi"},{"id":"sad-20","category":"sad","text":"Kuch log kahani bankar reh jaate hain
Dil ke kisi kone mein bas jaate hain"},{"id":"sad-21","category":"sad","text":"Humne waqt ko sab kuch samjha tha
Waqt ne hi sab kuch samjha diya"},{"id":"sad-22","category":"sad","text":"Ab yaadon ko mehmaan bana rakha hai
Dil mein ek puraana jahaan basa rakha hai"},{"id":"sad-23","category":"sad","text":"Khushi ke lamhe bhi rukte nahi
Aur gham ke saaye bhi chhupte nahi"},{"id":"sad-24","category":"sad","text":"Bheed mein rehkar bhi tanha rahe
Apni hi baaton se anjaane rahe"},{"id":"sad-25","category":"sad","text":"Jo chala gaya use awaaz kya dena
Toote hue khwaab ko andaaz kya dena"},{"id":"attitude-01","category":"attitude","text":"Apni pehchaan khud banate hain
Hum waqt ke saath nahi, waqt ko badalte hain"},{"id":"attitude-02","category":"attitude","text":"Khamoshi ko kamzori mat samajhna
Hum jawab waqt aane par dete hain"},{"id":"attitude-03","category":"attitude","text":"Rutba mehnat se banaya hai humne
Kisi ki naqal se nahi, apne dum se"},{"id":"attitude-04","category":"attitude","text":"Andaz apna sada alag rakha hai
Bheed mein bhi khud ko alag rakha hai"},{"id":"attitude-05","category":"attitude","text":"Jo samjhe wahi apna hai
Baaki duniya ka sapna hai"},{"id":"attitude-06","category":"attitude","text":"Humse muqabla soch samajh kar karna
Hum haar kar bhi seekhna jaante hain"},{"id":"attitude-07","category":"attitude","text":"Izzat do to izzat milegi
Warna doori hi behtar lagegi"},{"id":"attitude-08","category":"attitude","text":"Apne usoolon par jeena pasand hai
Har kisi ko khush karna pasand nahi"},{"id":"attitude-09","category":"attitude","text":"Naam chhota sahi, pehchaan gehri hai
Mehnat ki roshni sabse sunahri hai"},{"id":"attitude-10","category":"attitude","text":"Na dikhawa, na jhooti shaan
Apni mehnat hi apni pehchaan"},{"id":"attitude-11","category":"attitude","text":"Waqt sabka aata hai janaab
Bas hausla rakhna lajawab"},{"id":"attitude-12","category":"attitude","text":"Hum apni raah khud chunte hain
