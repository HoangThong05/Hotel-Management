<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!doctype html>
<html>
<head>
<meta charset="UTF-8">
<title>Cai dat tai khoan - Au-Dela</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
:root{--primary:#1a6fde;--primary-dark:#155dc0;--danger:#e53935;--bg:#f0f4f9;--text:#1a1a2e;--muted:#6b7280;--border:#e5e7eb;--accent:#febb02;}
*{box-sizing:border-box;margin:0;padding:0;}
body{font-family:'Nunito',sans-serif;background:var(--bg);min-height:100vh;color:var(--text);}
.navbar-custom{background:rgba(0,30,80,0.92);backdrop-filter:blur(16px);border-bottom:1px solid rgba(255,255,255,0.1);position:fixed;top:0;width:100%;z-index:9999;padding:4px 0;}
.navbar-inner{display:flex;align-items:center;justify-content:space-between;max-width:1200px;margin:0 auto;padding:0 20px;}
.navbar-brand{padding:0;display:flex;align-items:center;overflow:visible;text-decoration:none;}
.navbar-logo{height:56px;width:auto;overflow:visible;transition:transform .35s cubic-bezier(.34,1.56,.64,1),filter .35s ease;}
.navbar-brand:hover .navbar-logo{transform:scale(1.18);filter:brightness(1.5) drop-shadow(0 0 10px rgba(142,224,255,.9)) drop-shadow(0 0 22px rgba(255,198,46,.6));}
.navbar-back{display:flex;align-items:center;gap:8px;color:rgba(255,255,255,.85);font-size:14px;font-weight:700;text-decoration:none;padding:8px 18px;border-radius:8px;border:1.5px solid rgba(255,255,255,.35);font-family:'Nunito',sans-serif;transition:all .2s;}
.navbar-back:hover{background:rgba(255,255,255,.15);border-color:white;color:white;transform:translateY(-1px);}
.page-wrapper{padding:80px 20px 40px;max-width:960px;margin:0 auto;}
.profile-hero{border-radius:20px;overflow:hidden;margin-bottom:28px;box-shadow:0 8px 32px rgba(0,0,0,.12);}
.cover-area{height:180px;background:linear-gradient(135deg,#1a6fde,#0d47a1,#003580);transition:background .5s;}
.profile-info-bar{background:white;padding:16px 24px 20px;display:flex;align-items:flex-end;gap:20px;}
.avatar-wrap{position:relative;margin-top:-54px;flex-shrink:0;}
.avatar-circle{width:90px;height:90px;border-radius:50%;background:linear-gradient(135deg,var(--accent),#ff8c00);display:flex;align-items:center;justify-content:center;font-size:36px;font-weight:900;color:#003580;border:4px solid white;box-shadow:0 4px 16px rgba(0,0,0,.15);}
.profile-name-area{flex:1;}
.profile-name{font-size:22px;font-weight:800;}
.profile-email{font-size:14px;color:var(--muted);margin-top:2px;}
.profile-badge{display:inline-flex;align-items:center;gap:5px;background:#e8f5e9;color:#2e7d32;font-size:12px;font-weight:700;padding:3px 10px;border-radius:20px;margin-top:6px;}
.rank-sm{display:inline-flex;align-items:center;gap:5px;font-size:12px;font-weight:800;padding:4px 12px;border-radius:100px;margin-left:8px;vertical-align:middle;}
.rs-bronze{background:linear-gradient(135deg,#cd7f32,#e8a96a);color:white;}
.rs-silver{background:linear-gradient(135deg,#757575,#bdbdbd);color:white;}
.rs-gold{background:linear-gradient(135deg,#f5a800,#ffc62e);color:#3d2000;box-shadow:0 2px 10px rgba(255,198,46,.4);}
.settings-tabs{display:flex;gap:4px;margin-bottom:20px;background:white;border-radius:14px;padding:6px;box-shadow:0 2px 12px rgba(0,0,0,.06);flex-wrap:wrap;}
.tab-btn{flex:1;min-width:90px;padding:10px 10px;border:none;background:transparent;border-radius:10px;font-family:'Nunito',sans-serif;font-size:13px;font-weight:700;color:var(--muted);cursor:pointer;transition:all .2s;display:flex;align-items:center;justify-content:center;gap:6px;}
.tab-btn:hover{background:var(--bg);color:var(--text);}
.tab-btn.active{background:var(--primary);color:white;box-shadow:0 4px 12px rgba(26,111,222,.3);}
.tab-panel{display:none;} .tab-panel.active{display:block;}
.settings-card{background:white;border-radius:16px;padding:28px;box-shadow:0 2px 16px rgba(0,0,0,.06);animation:fadeUp .3s ease;}
@keyframes fadeUp{from{opacity:0;transform:translateY(12px)}to{opacity:1;transform:translateY(0)}}
.card-section-title{font-size:16px;font-weight:800;color:var(--text);margin-bottom:20px;padding-bottom:12px;border-bottom:2px solid var(--bg);display:flex;align-items:center;gap:8px;}
.card-section-title i{color:var(--primary);}
.form-group{margin-bottom:20px;}
.form-label{display:block;font-size:13px;font-weight:700;color:var(--muted);margin-bottom:6px;text-transform:uppercase;letter-spacing:.5px;}
.form-control-custom{width:100%;padding:11px 14px;border:2px solid var(--border);border-radius:10px;font-family:'Nunito',sans-serif;font-size:15px;color:var(--text);background:white;transition:border-color .2s,box-shadow .2s;outline:none;}
.form-control-custom:focus{border-color:var(--primary);box-shadow:0 0 0 3px rgba(26,111,222,.12);}
.form-control-custom::placeholder{color:#bbb;}
.input-icon-wrap{position:relative;} .input-icon-wrap .form-control-custom{padding-left:42px;} .input-icon-wrap i{position:absolute;left:13px;top:50%;transform:translateY(-50%);color:#aaa;font-size:15px;}
.password-toggle{position:relative;} .password-toggle .form-control-custom{padding-right:44px;}
.toggle-eye{position:absolute;right:13px;top:50%;transform:translateY(-50%);cursor:pointer;color:#aaa;font-size:15px;}
.toggle-eye:hover{color:var(--primary);}
.form-hint{font-size:12px;color:var(--muted);margin-top:5px;}
.strength-bar{display:flex;gap:4px;margin-top:8px;} .strength-seg{height:4px;flex:1;border-radius:4px;background:#e5e7eb;transition:background .3s;} .strength-label{font-size:12px;font-weight:700;margin-top:5px;}
.btn-save{padding:11px 28px;background:var(--primary);color:white;border:none;border-radius:10px;font-family:'Nunito',sans-serif;font-size:15px;font-weight:700;cursor:pointer;transition:all .2s;display:inline-flex;align-items:center;gap:8px;}
.btn-save:hover{background:var(--primary-dark);transform:translateY(-1px);box-shadow:0 6px 20px rgba(26,111,222,.35);}
.btn-danger-outline{padding:11px 22px;background:transparent;color:var(--danger);border:2px solid #fecdd3;border-radius:10px;font-family:'Nunito',sans-serif;font-size:14px;font-weight:700;cursor:pointer;transition:all .2s;display:inline-flex;align-items:center;gap:8px;}
.btn-danger-outline:hover{background:#fff5f5;border-color:var(--danger);}
.wallpaper-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:16px;}
.wp-item-wrapper{display:flex;flex-direction:column;gap:6px;}
.wp-item{border-radius:12px;cursor:pointer;border:3px solid transparent;transition:all .2s;aspect-ratio:16/9;position:relative;width:100%;display:block;}
.wp-item:hover{transform:scale(1.04);box-shadow:0 6px 20px rgba(0,0,0,.2);}
.wp-item.selected{border-color:var(--primary);box-shadow:0 0 0 3px rgba(26,111,222,.3);}
.wp-item.selected::after{content:"\f00c";font-family:"Font Awesome 6 Free";font-weight:900;position:absolute;top:6px;right:8px;font-size:11px;background:var(--primary);color:white;width:22px;height:22px;border-radius:50%;display:flex;align-items:center;justify-content:center;line-height:22px;text-align:center;}
.wp-label{font-size:12px;color:var(--muted);text-align:center;font-weight:700;}
.toast-container{position:fixed;bottom:24px;right:24px;z-index:99999;display:flex;flex-direction:column;gap:10px;}
.toast-msg{display:flex;align-items:center;gap:10px;background:#1e2a3a;color:#fff;font-size:15px;font-weight:700;padding:14px 20px;border-radius:12px;box-shadow:0 8px 30px rgba(0,0,0,.3);min-width:260px;max-width:360px;animation:slideIn .3s ease;}
.toast-msg.success{border-left:4px solid #4ade80;} .toast-msg.error{border-left:4px solid #f87171;} .toast-msg.hiding{animation:fadeOut .4s ease;}
@keyframes slideIn{from{opacity:0;transform:translateX(50px)}to{opacity:1;transform:translateX(0)}}
@keyframes fadeOut{from{opacity:1;transform:translateX(0)}to{opacity:0;transform:translateX(30px)}}
.alert-inline{padding:10px 14px;border-radius:10px;font-size:13px;font-weight:600;display:flex;align-items:center;gap:8px;margin-bottom:16px;}
.alert-inline.success{background:#e8f5e9;color:#2e7d32;} .alert-inline.error{background:#ffebee;color:#c62828;}
/* === EXP RANK === */
@keyframes expShine{0%{background-position:-200% center}100%{background-position:200% center}}
@keyframes expPulseGold{0%,100%{box-shadow:0 0 0 0 rgba(255,198,46,0)}50%{box-shadow:0 0 0 10px rgba(255,198,46,.2)}}
@keyframes expFill{from{width:0%}to{width:var(--fp)}}
@keyframes rankPop{0%{transform:scale(.6) rotate(-10deg);opacity:0}70%{transform:scale(1.15) rotate(2deg)}100%{transform:scale(1) rotate(0);opacity:1}}
@keyframes floatY{0%,100%{transform:translateY(0)}50%{transform:translateY(-4px)}}
.exp-card{background:white;border-radius:20px;padding:30px 32px 34px;box-shadow:0 4px 28px rgba(0,30,80,.09);position:relative;overflow:hidden;animation:fadeUp .35s ease;}
.exp-card::before{content:'';position:absolute;top:0;left:0;right:0;height:5px;background:var(--exp-stripe);background-size:200% auto;animation:expShine 3s linear infinite;}
.exp-card::after{content:'';position:absolute;right:-60px;top:-60px;width:220px;height:220px;border-radius:50%;background:var(--exp-glow);pointer-events:none;}
.exp-top-row{display:flex;align-items:flex-start;justify-content:space-between;gap:16px;margin-bottom:22px;flex-wrap:wrap;}
.exp-section-lbl{font-size:12px;font-weight:800;color:#9ca3af;text-transform:uppercase;letter-spacing:1px;margin-bottom:6px;display:flex;align-items:center;gap:6px;}
.exp-section-lbl i{color:#f5a800;}
.exp-pts-row{display:flex;align-items:baseline;gap:6px;}
.exp-big-num{font-size:44px;font-weight:900;line-height:1;background:var(--exp-gradient);-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;}
.exp-pts-unit{font-size:16px;font-weight:700;color:#9ca3af;}
.rank-badge-lg{display:inline-flex;align-items:center;gap:9px;padding:10px 22px;border-radius:100px;font-size:15px;font-weight:900;position:relative;overflow:hidden;flex-shrink:0;animation:rankPop .55s .2s ease both;}
.rank-badge-lg::after{content:'';position:absolute;inset:0;background:linear-gradient(90deg,transparent 0%,rgba(255,255,255,.4) 50%,transparent 100%);background-size:200% auto;animation:expShine 2.5s linear infinite;}
.rbg-bronze{background:linear-gradient(135deg,#cd7f32,#b8651a);color:white;box-shadow:0 6px 20px rgba(205,127,50,.4);}
.rbg-silver{background:linear-gradient(135deg,#6b6b6b,#bdbdbd);color:white;box-shadow:0 6px 20px rgba(120,120,120,.35);}
.rbg-gold{background:linear-gradient(135deg,#f5a800,#ffc62e,#f5a800);color:#3d2000;box-shadow:0 6px 24px rgba(255,198,46,.55);animation:rankPop .55s .2s ease both,expPulseGold 2.5s 1s ease-in-out infinite,floatY 3s 1s ease-in-out infinite;}
.exp-bar-lbl{display:flex;justify-content:space-between;align-items:center;margin-bottom:8px;}
.exp-bar-lbl span{font-size:12px;font-weight:700;color:#9ca3af;}
.exp-bar-lbl .cur{color:#555;font-weight:800;}
.exp-track{height:16px;background:#f0f4fa;border-radius:100px;overflow:hidden;margin-bottom:6px;box-shadow:inset 0 2px 4px rgba(0,0,0,.06);}
.exp-fill{height:100%;border-radius:100px;background:var(--exp-gradient);width:var(--fp,0%);animation:expFill 1.3s .5s cubic-bezier(.34,1.56,.64,1) both;position:relative;}
.exp-fill::after{content:'';position:absolute;top:0;right:0;bottom:0;width:50%;background:linear-gradient(90deg,transparent,rgba(255,255,255,.45));border-radius:0 100px 100px 0;}
.exp-ms-row{display:flex;justify-content:space-between;margin-bottom:20px;padding:0 2px;}
.exp-ms{display:flex;flex-direction:column;align-items:center;gap:5px;font-size:11px;font-weight:800;color:#bbb;}
.exp-ms.hit{color:#555;}
.exp-ms .msd{width:10px;height:10px;border-radius:50%;background:#ddd;border:2px solid white;box-shadow:0 2px 4px rgba(0,0,0,.1);transition:background .4s,transform .3s;}
.exp-ms.hit .msd{background:var(--mc,#cd7f32);transform:scale(1.2);}
.exp-next{display:flex;align-items:center;gap:14px;background:#f8faff;border:1.5px dashed #c5d9f5;border-radius:14px;padding:14px 18px;margin-bottom:24px;}
.exp-next-ico{width:46px;height:46px;border-radius:13px;background:#eef4ff;display:flex;align-items:center;justify-content:center;font-size:22px;flex-shrink:0;}
.exp-next .lbl{font-size:12px;color:#9ca3af;font-weight:700;}
.exp-next .nm{font-size:15px;font-weight:900;color:#0a1a3e;}
.exp-next .rem{font-size:13px;font-weight:800;color:#1a6fde;margin-left:auto;white-space:nowrap;}
.exp-max{display:flex;align-items:center;gap:14px;background:linear-gradient(135deg,#fffbea,#fff3c0);border:2px solid #fde68a;border-radius:14px;padding:14px 18px;margin-bottom:24px;}
.exp-tiers{display:grid;grid-template-columns:repeat(3,1fr);gap:14px;}
.exp-tc{border-radius:16px;padding:18px 14px 16px;text-align:center;border:2px solid transparent;transition:transform .2s,box-shadow .2s;position:relative;overflow:hidden;}
.exp-tc:hover{transform:translateY(-2px);}
.tc-bronze{background:linear-gradient(150deg,#fff8f0,#ffecd0);border-color:#f5cfa0;}
.tc-silver{background:linear-gradient(150deg,#f7f7f7,#ebebeb);border-color:#d0d0d0;}
.tc-gold{background:linear-gradient(150deg,#fffbea,#fff3c0);border-color:#fde68a;}
.exp-tc.cur-tier{box-shadow:0 6px 24px rgba(0,0,0,.13);transform:translateY(-3px);}
.exp-tc.cur-tier::before{content:"Đang ở đây";position:absolute;top:8px;right:8px;font-size:9px;font-weight:900;padding:2px 8px;border-radius:100px;color:white;background:var(--tb,#cd7f32);}
.tc-bronze.cur-tier{--tb:#cd7f32;} .tc-silver.cur-tier{--tb:#757575;} .tc-gold.cur-tier{--tb:#f5a800;}
.tc-ico{font-size:36px;display:block;margin-bottom:8px;line-height:1;}
.tc-name{font-size:14px;font-weight:900;margin-bottom:3px;}
.tc-pts{font-size:12px;font-weight:700;color:#9ca3af;margin-bottom:10px;}
.tc-div{height:1px;background:rgba(0,0,0,.08);margin:8px 0;}
.tc-perk{font-size:12px;color:#555;font-weight:600;margin-bottom:4px;display:flex;align-items:center;justify-content:center;gap:5px;}
.exp-earn{display:flex;align-items:center;gap:12px;background:linear-gradient(135deg,#001e50,#003580);border-radius:14px;padding:14px 18px;margin-top:20px;color:white;}
.exp-earn i{font-size:22px;color:#ffc62e;flex-shrink:0;}
.exp-earn .et{font-size:13px;font-weight:800;margin-bottom:2px;}
.exp-earn .es{font-size:12px;color:rgba(255,255,255,.7);font-weight:600;}
</style>
</head>
<body>

<nav class="navbar-custom">
  <div class="navbar-inner">
    <a class="navbar-brand" href="MainController?action=home">
      <svg class="navbar-logo" height="56" viewBox="-14 -4 340 92" xmlns="http://www.w3.org/2000/svg">
        <defs><linearGradient id="sg" x1="0%" y1="0%" x2="100%" y2="100%"><stop offset="0%" stop-color="#64c8ff"/><stop offset="100%" stop-color="#1a5fa8"/></linearGradient><filter id="glow" x="-30%" y="-30%" width="160%" height="160%"><feGaussianBlur stdDeviation="1.5" result="blur"/><feMerge><feMergeNode in="blur"/><feMergeNode in="SourceGraphic"/></feMerge></filter></defs>
        <g filter="url(#glow)">
          <text x="0" y="62" font-family="Georgia,'Times New Roman',serif" font-size="46" font-weight="700" font-style="italic" fill="#8ee0ff" stroke="#8ee0ff" stroke-width="1.5">A</text>
          <g transform="translate(14,22)"><path d="M0,-7 L2,-2 L0,2.5 L-2,-2 Z" fill="#ffc62e"/><path d="M-7,0 L-2,-2 L2.5,0 L-2,2 Z" fill="#ffc62e"/><path d="M7,0 L2,-2 L-2.5,0 L2,2 Z" fill="#ffc62e"/><path d="M0,7 L2,2 L0,-2.5 L-2,2 Z" fill="#ffc62e"/><circle cx="0" cy="0" r="1.8" fill="white"/></g>
          <text x="36" y="62" font-family="Georgia,'Times New Roman',serif" font-size="46" font-weight="700" font-style="italic" fill="#8ee0ff" stroke="#8ee0ff" stroke-width="1.5" letter-spacing="-1">u</text>
          <text x="80" y="58" font-family="Georgia,'Times New Roman',serif" font-size="42" font-weight="400" font-style="italic" fill="#aaccee">-</text>
          <text x="102" y="62" font-family="Georgia,'Times New Roman',serif" font-size="46" font-weight="700" font-style="italic" fill="#ffc62e" letter-spacing="-1">Del&#224;</text>
        </g>
        <text x="18" y="78" font-family="Arial,sans-serif" font-size="10" font-weight="600" fill="#8ee0ff" text-anchor="middle" letter-spacing="2.5">BOOKING</text>
        <text x="200" y="78" font-family="Arial,sans-serif" font-size="10" font-weight="600" fill="#ffc62e" text-anchor="middle" letter-spacing="2">EXPERIENCE</text>
      </svg>
    </a>
    <a class="navbar-back" href="MainController?action=home"><i class="fa-solid fa-arrow-left"></i> Quay lại trang chủ</a>
  </div>
</nav>

<div class="page-wrapper">

<%
  int expPts = 0;
  if (session.getAttribute("user") != null)
      expPts = ((model.UserDTO)session.getAttribute("user")).getExpPoints();
  // ✅ Mốc rank mới: Đồng 5000, Bạc 15000, Vàng 25000
  final int T1=5000,T2=15000,T3=25000;
  String rName,rClass,rIcon,nName,nIcon,eGrad,eStripe,eGlow,rsClass;
  int cMin,cMax; double fp;
  if(expPts>=T3){rName="Vương miện Vàng";rClass="rbg-gold";rIcon="\uD83C\uDFC6";nName=null;nIcon=null;cMin=T3;cMax=T3;fp=100;eGrad="linear-gradient(135deg,#f5a800,#ffc62e)";eStripe="linear-gradient(90deg,#f5a800,#ffc62e,#f5a800)";eGlow="rgba(255,198,46,.12)";rsClass="rs-gold";}
  else if(expPts>=T2){rName="Vương miện Bạc";rClass="rbg-silver";rIcon="\uD83E\uDD48";nName="Vương miện Vàng";nIcon="\uD83C\uDFC6";cMin=T2;cMax=T3;fp=((double)(expPts-T2)/(T3-T2))*100;eGrad="linear-gradient(135deg,#757575,#bdbdbd)";eStripe="linear-gradient(90deg,#9e9e9e,#e0e0e0,#9e9e9e)";eGlow="rgba(189,189,189,.12)";rsClass="rs-silver";}
  else if(expPts>=T1){rName="Vương miện Đồng";rClass="rbg-bronze";rIcon="\uD83D\uDC51";nName="Vương miện Bạc";nIcon="\uD83E\uDD48";cMin=T1;cMax=T2;fp=((double)(expPts-T1)/(T2-T1))*100;eGrad="linear-gradient(135deg,#cd7f32,#e8a96a)";eStripe="linear-gradient(90deg,#cd7f32,#e8a96a,#cd7f32)";eGlow="rgba(205,127,50,.10)";rsClass="rs-bronze";}
  else{rName="Thành viên";rClass="rbg-bronze";rIcon="\uD83C\uDF96\uFE0F";nName="Vương miện Đồng";nIcon="\uD83D\uDC51";cMin=0;cMax=T1;fp=((double)expPts/T1)*100;eGrad="linear-gradient(135deg,#cd7f32,#e8a96a)";eStripe="linear-gradient(90deg,#cd7f32,#e8a96a,#cd7f32)";eGlow="rgba(205,127,50,.10)";rsClass="rs-bronze";}
  fp=Math.min(100,Math.max(0,fp));
  int remain=(expPts>=T3)?0:(cMax-expPts);
  java.text.NumberFormat nf=java.text.NumberFormat.getInstance(new java.util.Locale("vi","VN"));
%>

<div class="profile-hero">
  <div class="cover-area" id="coverArea"></div>
  <div class="profile-info-bar">
    <div class="avatar-wrap">
      <div class="avatar-circle">${fn:substring(sessionScope.user.name,0,1)}</div>
    </div>
    <div class="profile-name-area">
      <div style="display:flex;align-items:center;gap:8px;flex-wrap:wrap;">
        <div class="profile-name">${sessionScope.user.name}</div>
        <span class="rank-sm <%=rsClass%>"><%=rIcon%> <%=rName%></span>
      </div>
      <div class="profile-email">${sessionScope.user.email}</div>
      <span class="profile-badge"><i class="fa-solid fa-circle-check"></i> Thành viên</span>
    </div>
  </div>
</div>

<c:if test="${not empty successMsg}"><div class="alert-inline success"><i class="fa-solid fa-circle-check"></i> ${successMsg}</div></c:if>
<c:if test="${not empty errorMsg}"><div class="alert-inline error"><i class="fa-solid fa-circle-xmark"></i> ${errorMsg}</div></c:if>

<div class="settings-tabs">
  <button class="tab-btn active" onclick="switchTab('wallpaper',this)"><i class="fa-solid fa-image"></i> Hình nền</button>
  <button class="tab-btn" onclick="switchTab('rank',this)"><i class="fa-solid fa-star"></i> Hạng thành viên</button>
  <button class="tab-btn" onclick="switchTab('info',this)"><i class="fa-regular fa-id-card"></i> Thông tin</button>
  <button class="tab-btn" onclick="switchTab('password',this)"><i class="fa-solid fa-lock"></i> Mật khẩu</button>
  <button class="tab-btn" onclick="switchTab('danger',this)"><i class="fa-solid fa-shield-halved"></i> Bảo mật</button>
</div>

<div class="tab-panel active" id="tab-wallpaper">
  <div class="settings-card">
    <div class="card-section-title"><i class="fa-solid fa-palette"></i> Chọn hình nền trang cá nhân</div>
    <div class="wallpaper-grid" id="wpGrid"></div>
    <div style="margin-top:24px"><button class="btn-save" onclick="saveWallpaper()"><i class="fa-solid fa-floppy-disk"></i> Lưu hình nền</button></div>
  </div>
</div>

<div class="tab-panel" id="tab-rank">
  <div class="exp-card" style="--exp-stripe:<%=eStripe%>;--exp-glow:<%=eGlow%>;--exp-gradient:<%=eGrad%>;--fp:<%=String.format("%.1f",fp)%>%;">
    <div class="exp-top-row">
      <div>
        <div class="exp-section-lbl"><i class="fa-solid fa-bolt"></i> ĐIỂM KINH NGHIỆM</div>
        <div class="exp-pts-row">
          <div class="exp-big-num"><%=nf.format(expPts)%></div>
          <div class="exp-pts-unit">EXP</div>
        </div>
      </div>
      <div class="rank-badge-lg <%=rClass%>"><%=rIcon%> <%=rName%></div>
    </div>
    <div class="exp-bar-lbl">
      <span class="cur"><%=nf.format(cMin)%> điểm</span>
      <span><%=nf.format(cMax)%> điểm</span>
    </div>
    <div class="exp-track"><div class="exp-fill"></div></div>
    <!-- ✅ Milestone labels cập nhật theo mốc mới -->
    <div class="exp-ms-row">
      <div class="exp-ms hit" style="--mc:#cd7f32"><div class="msd"></div><span>0</span></div>
      <div class="exp-ms <%=expPts>=T1?"hit":""%>" style="--mc:#cd7f32"><div class="msd"></div><span>5.000</span></div>
      <div class="exp-ms <%=expPts>=T2?"hit":""%>" style="--mc:#9e9e9e"><div class="msd"></div><span>15.000</span></div>
      <div class="exp-ms <%=expPts>=T3?"hit":""%>" style="--mc:#f5a800"><div class="msd"></div><span>25.000</span></div>
    </div>
    <%if(nName!=null){%>
    <div class="exp-next">
      <div class="exp-next-ico"><%=nIcon%></div>
      <div><div class="lbl">Rank tiếp theo</div><div class="nm"><%=nName%></div></div>
      <div class="rem">+<%=nf.format(remain)%> EXP</div>
    </div>
    <%}else{%>
    <div class="exp-max">
      <div style="font-size:28px"><i class="fa-solid fa-crown" style="color:#f5a800"></i></div>
      <div><div style="font-size:13px;color:#92400e;font-weight:700">Chúc mừng!</div><div style="font-size:15px;font-weight:900;color:#b8860b">Bạn đã đạt rank cao nhất</div></div>
    </div>
    <%}%>
    <!-- ✅ Tier cards cập nhật mốc mới -->
    <div class="exp-tiers">
      <div class="exp-tc tc-bronze <%=(expPts>=T1&&expPts<T2)?"cur-tier":""%>">
        <span class="tc-ico"><i class="fa-solid fa-crown" style="color:#cd7f32;filter:drop-shadow(0 2px 6px rgba(205,127,50,0.5))"></i></span>
        <div class="tc-name" style="color:#b8651a">Vương miện Đồng</div>
        <div class="tc-pts">5.000 điểm</div>
        <div class="tc-div"></div>
        <div class="tc-perk"><i class="fa-solid fa-circle-check" style="color:#cd7f32"></i>Hủy hiệu đặc biệt</div>
        <div class="tc-perk"><i class="fa-solid fa-circle-check" style="color:#cd7f32"></i>Ưu tiên hỗ trợ</div>
        <div class="tc-perk"><i class="fa-solid fa-circle-check" style="color:#cd7f32"></i>Thông báo deal sớm</div>
      </div>
      <div class="exp-tc tc-silver <%=(expPts>=T2&&expPts<T3)?"cur-tier":""%>">
        <span class="tc-ico"><i class="fa-solid fa-crown" style="color:#9e9e9e;filter:drop-shadow(0 2px 6px rgba(158,158,158,0.5))"></i></span>
        <div class="tc-name" style="color:#616161">Vương miện Bạc</div>
        <div class="tc-pts">15.000 điểm</div>
        <div class="tc-div"></div>
        <div class="tc-perk"><i class="fa-solid fa-circle-check" style="color:#757575"></i>Tất cả quyền Đồng</div>
        <div class="tc-perk"><i class="fa-solid fa-circle-check" style="color:#757575"></i>Giảm 5% dịch vụ</div>
        <div class="tc-perk"><i class="fa-solid fa-circle-check" style="color:#757575"></i>Hỗ trợ ưu tiên cao</div>
      </div>
      <div class="exp-tc tc-gold <%=(expPts>=T3)?"cur-tier":""%>">
        <span class="tc-ico"><i class="fa-solid fa-crown" style="color:#f5a800;filter:drop-shadow(0 2px 8px rgba(245,168,0,0.6))"></i></span>
        <div class="tc-name" style="color:#b8860b">Vương miện Vàng</div>
        <div class="tc-pts">25.000 điểm</div>
        <div class="tc-div"></div>
        <div class="tc-perk"><i class="fa-solid fa-circle-check" style="color:#f5a800"></i>Tất cả quyền Bạc</div>
        <div class="tc-perk"><i class="fa-solid fa-circle-check" style="color:#f5a800"></i>Giảm 10% dịch vụ</div>
        <div class="tc-perk"><i class="fa-solid fa-circle-check" style="color:#f5a800"></i>VIP lounge access</div>
      </div>
    </div>
    <div class="exp-earn">
      <i class="fa-solid fa-coins"></i>
      <div>
        <div class="et">Cách kiếm điểm EXP</div>
        <div class="es">Mỗi 1.000đ chi tiêu = 1 điểm EXP &nbsp;&middot;&nbsp; Cộng sau khi đặt phòng / vé được xác nhận</div>
      </div>
    </div>
  </div>
</div>

<div class="tab-panel" id="tab-info">
  <div class="settings-card">
    <div class="card-section-title"><i class="fa-regular fa-id-card"></i> Cập nhật thông tin cá nhân</div>
    <form action="MainController" method="post" onsubmit="return validateInfo()">
      <input type="hidden" name="action" value="updateInfo">
      <div class="row">
        <div class="col-md-6"><div class="form-group"><label class="form-label">Họ và tên</label><div class="input-icon-wrap"><i class="fa-regular fa-user"></i><input type="text" name="name" class="form-control-custom" value="${sessionScope.user.name}" placeholder="Nhập họ tên" required></div></div></div>
        <div class="col-md-6"><div class="form-group"><label class="form-label">Số điện thoại</label><div class="input-icon-wrap"><i class="fa-solid fa-phone"></i><input type="tel" name="phone" id="phoneInput" class="form-control-custom" value="${sessionScope.user.phone}" placeholder="0xxx xxx xxx"></div><div class="form-hint">Dùng để nhận xác nhận đặt phòng</div></div></div>
      </div>
      <div class="row">
        <div class="col-md-6"><div class="form-group"><label class="form-label">CCCD / CMND</label><div class="input-icon-wrap"><i class="fa-solid fa-id-card"></i><input type="text" name="cccd" id="cccdInput" class="form-control-custom" value="${sessionScope.user.cccd}" placeholder="12 so CCCD"></div><div class="form-hint">Cần thiết khi nhận phòng</div></div></div>
        <div class="col-md-6"><div class="form-group"><label class="form-label">Email</label><div class="input-icon-wrap"><i class="fa-regular fa-envelope"></i><input type="email" class="form-control-custom" value="${sessionScope.user.email}" disabled style="background:#f9fafb;color:#aaa;cursor:not-allowed;"></div><div class="form-hint">Email không thể thay đổi</div></div></div>
      </div>
      <div id="infoAlert"></div>
      <button type="submit" class="btn-save"><i class="fa-solid fa-floppy-disk"></i> Lưu thông tin</button>
    </form>
  </div>
</div>

<div class="tab-panel" id="tab-password">
  <div class="settings-card">
    <div class="card-section-title"><i class="fa-solid fa-lock"></i> Đổi mật khẩu</div>
    <form action="MainController" method="post" onsubmit="return validatePassword()">
      <input type="hidden" name="action" value="changePassword">
      <div class="form-group" style="max-width:480px"><label class="form-label">Mật khẩu hien tai</label><div class="password-toggle"><input type="password" name="currentPassword" id="currentPw" class="form-control-custom" placeholder="Nhập mật khẩu hiện tại" required><i class="fa-regular fa-eye toggle-eye" onclick="togglePw('currentPw',this)"></i></div></div>
      <div class="form-group" style="max-width:480px"><label class="form-label">Mật khẩu moi</label><div class="password-toggle"><input type="password" name="newPassword" id="newPw" class="form-control-custom" placeholder="Tối thiểu 8 ký tự" required oninput="checkStrength(this.value)"><i class="fa-regular fa-eye toggle-eye" onclick="togglePw('newPw',this)"></i></div><div class="strength-bar" id="strengthBar"><div class="strength-seg" id="s1"></div><div class="strength-seg" id="s2"></div><div class="strength-seg" id="s3"></div><div class="strength-seg" id="s4"></div></div><div class="strength-label" id="strengthLabel" style="color:#bbb">Nhập mật khẩu mới</div></div>
      <div class="form-group" style="max-width:480px"><label class="form-label">Xác nhận mật khẩu mới</label><div class="password-toggle"><input type="password" name="confirmPassword" id="confirmPw" class="form-control-custom" placeholder="Nhập lại mật khẩu mới" required oninput="checkMatch()"><i class="fa-regular fa-eye toggle-eye" onclick="togglePw('confirmPw',this)"></i></div><div class="form-hint" id="matchHint"></div></div>
      <div id="pwAlert"></div>
      <button type="submit" class="btn-save"><i class="fa-solid fa-key"></i> Cập nhật mật khẩu</button>
    </form>
  </div>
</div>

<div class="tab-panel" id="tab-danger">
  <div class="settings-card">
    <div class="card-section-title"><i class="fa-solid fa-shield-halved"></i> Bảo mật & Tai khoan</div>
    <div style="background:#fafafa;border-radius:12px;padding:18px;margin-bottom:16px;border:1px solid var(--border)">
      <div style="font-weight:800;font-size:15px;margin-bottom:4px">Phiên đăng nhập</div>
      <div style="color:var(--muted);font-size:14px;margin-bottom:14px">Đăng xuất khỏi tất cả thiết bị để bảo mật tài khoản.</div>
      <a href="MainController?action=logout" class="btn-save" style="text-decoration:none;background:#003580"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
    </div>
    <div style="background:#fff5f5;border-radius:12px;padding:18px;border:1px solid #fecdd3">
      <div style="font-weight:800;font-size:15px;color:var(--danger);margin-bottom:4px">Xóa tài khoản</div>
      <div style="color:var(--muted);font-size:14px;margin-bottom:14px">Hành động này không thể hoàn tác.</div>
      <button class="btn-danger-outline" onclick="confirmDelete()"><i class="fa-solid fa-trash-can"></i> Xóa tài khoản cua toi</button>
    </div>
  </div>
</div>

</div>

<div class="toast-container" id="toastContainer"></div>
<div id="deleteModal" style="display:none;position:fixed;inset:0;background:rgba(0,0,0,.5);z-index:99998;align-items:center;justify-content:center">
  <div style="background:white;border-radius:18px;padding:32px;max-width:400px;width:90%;text-align:center;animation:fadeUp .3s ease">
    <div style="font-size:48px;margin-bottom:14px">&#9888;&#65039;</div>
    <div style="font-size:18px;font-weight:800;margin-bottom:8px">Xác nhận xóa tài khoản?</div>
    <div style="color:var(--muted);font-size:14px;margin-bottom:24px">Tất cả dữ liệu sẽ bị xóa vĩnh viễn.</div>
    <div style="display:flex;gap:10px;justify-content:center">
      <button onclick="closeModal()" style="padding:10px 24px;border-radius:10px;border:2px solid var(--border);background:white;font-family:'Nunito',sans-serif;font-weight:700;cursor:pointer;font-size:14px">Hủy</button>
      <a href="MainController?action=deleteAccount" style="padding:10px 24px;border-radius:10px;background:var(--danger);color:white;font-weight:700;font-size:14px;text-decoration:none;display:inline-flex;align-items:center;gap:6px"><i class="fa-solid fa-trash-can"></i> Xác nhận xóa</a>
    </div>
  </div>
</div>

<script>
function showToast(t,m){var tc=document.getElementById('toastContainer'),el=document.createElement('div');el.className='toast-msg '+t;el.textContent=(t==='success'?'\u2705 ':'\u274C ')+m;tc.appendChild(el);setTimeout(function(){el.classList.add('hiding');},2800);setTimeout(function(){if(el.parentNode)el.remove();},3300);}
var wps=[{id:'ocean',label:'Đại dương',bg:'linear-gradient(135deg,#1a6fde,#0d47a1,#003580)'},{id:'sunset',label:'Hoàng hôn',bg:'linear-gradient(135deg,#ff6b35,#f7931e,#ffd700)'},{id:'forest',label:'Rừng xanh',bg:'linear-gradient(135deg,#134e5e,#1a7a4a,#56ab2f)'},{id:'night',label:'Đêm tối',bg:'linear-gradient(135deg,#0f0c29,#302b63,#24243e)'},{id:'rose',label:'Hồng nhẹ',bg:'linear-gradient(135deg,#f093fb,#f5576c,#fd746c)'},{id:'aurora',label:'Cực quang',bg:'linear-gradient(135deg,#00c3ff,#00f0a0,#ff00c8)'},{id:'gold',label:'Vàng sang',bg:'linear-gradient(135deg,#b8860b,#ffd700,#ff8c00)'},{id:'slate',label:'Xám lịch',bg:'linear-gradient(135deg,#2c3e50,#4a6fa5,#6c7a89)'}];
var selWp=localStorage.getItem('mybooking_wp')||'ocean';
function buildWp(){var g=document.getElementById('wpGrid');g.innerHTML='';wps.forEach(function(w){var wr=document.createElement('div');wr.className='wp-item-wrapper';var it=document.createElement('div');it.className='wp-item'+(w.id===selWp?' selected':'');it.style.background=w.bg;it.onclick=(function(id){return function(){selWp=id;document.querySelectorAll('.wp-item').forEach(function(e,i){e.classList.toggle('selected',wps[i].id===id);});applyC();};})(w.id);var lb=document.createElement('div');lb.className='wp-label';lb.textContent=w.label;wr.appendChild(it);wr.appendChild(lb);g.appendChild(wr);});applyC();}
function applyC(){for(var i=0;i<wps.length;i++){if(wps[i].id===selWp){document.getElementById('coverArea').style.background=wps[i].bg;break;}}}
function saveWallpaper(){localStorage.setItem('mybooking_wp',selWp);showToast('success','Đã lưu hình nền thành công!');}
function switchTab(n,b){document.querySelectorAll('.tab-panel').forEach(function(p){p.classList.remove('active');});document.querySelectorAll('.tab-btn').forEach(function(x){x.classList.remove('active');});document.getElementById('tab-'+n).classList.add('active');b.classList.add('active');}
function togglePw(id,ic){var el=document.getElementById(id);if(el.type==='password'){el.type='text';ic.classList.replace('fa-eye','fa-eye-slash');}else{el.type='password';ic.classList.replace('fa-eye-slash','fa-eye');}}
function checkStrength(v){var sg=['s1','s2','s3','s4'].map(function(i){return document.getElementById(i);}),lb=document.getElementById('strengthLabel'),sc=0;if(v.length>=8)sc++;if(/[A-Z]/.test(v))sc++;if(/[0-9]/.test(v))sc++;if(/[^A-Za-z0-9]/.test(v))sc++;var c=['#ef4444','#f97316','#eab308','#22c55e'],l=['Rất yếu','Yeu','Trung bình','Mạnh'];sg.forEach(function(s,i){s.style.background=i<sc?c[sc-1]:'#e5e7eb';});if(v.length>0){lb.textContent=l[sc-1]||'Rất yếu';lb.style.color=c[sc-1]||'#ef4444';}else{lb.textContent='Nhập mật khẩu mới';lb.style.color='#bbb';}}
function checkMatch(){var np=document.getElementById('newPw').value,cp=document.getElementById('confirmPw').value,h=document.getElementById('matchHint');if(!cp){h.textContent='';return;}h.innerHTML=np===cp?'<span style="color:#22c55e;font-weight:700">\u2713 Mật khẩu khop</span>':'<span style="color:#ef4444;font-weight:700">\u2717 Chưa khớp</span>';}
function validateInfo(){var p=document.getElementById('phoneInput').value,c=document.getElementById('cccdInput').value;if(p&&!/^(0[3|5|7|8|9])+([0-9]{8})$/.test(p)){showAlt('infoAlert','error','Số điện thoại khong hop le');return false;}if(c&&!/^\d{9}$|^\d{12}$/.test(c)){showAlt('infoAlert','error','CCCD phải có 9 hoặc 12 chữ số');return false;}return true;}
function validatePassword(){var np=document.getElementById('newPw').value,cp=document.getElementById('confirmPw').value;if(np.length<8){showAlt('pwAlert','error','Mật khẩu moi phai co it nhat 8 ky tu');return false;}if(np!==cp){showAlt('pwAlert','error','Mật khẩu xac nhan khong khop');return false;}return true;}
function showAlt(cid,t,m){var e=document.getElementById(cid),ic=t==='success'?'fa-circle-check':'fa-circle-xmark';e.innerHTML='<div class="alert-inline '+t+'"><i class="fa-solid '+ic+'"></i> '+m+'</div>';setTimeout(function(){e.innerHTML='';},4000);}
function confirmDelete(){document.getElementById('deleteModal').style.display='flex';}
function closeModal(){document.getElementById('deleteModal').style.display='none';}
buildWp();var _sw=localStorage.getItem('mybooking_wp');if(_sw){selWp=_sw;applyC();}
</script>
<c:if test="${not empty successMsg}"><script>showToast('success','${successMsg}');</script></c:if>
<c:if test="${not empty errorMsg}"><script>showToast('error','${errorMsg}');</script></c:if>
<c:if test="${not empty pwSuccess}"><script>showToast('success','${pwSuccess}');</script></c:if>
<c:if test="${not empty pwError}"><script>showToast('error','${pwError}');</script></c:if>
<c:if test="${not empty activeTab}">
<script>
(function(){var t='${activeTab}',p=document.getElementById('tab-'+t),b=document.querySelector('.tab-btn[onclick*="'+t+'"]');if(p&&b){document.querySelectorAll('.tab-panel').forEach(function(x){x.classList.remove('active');});document.querySelectorAll('.tab-btn').forEach(function(x){x.classList.remove('active');});p.classList.add('active');b.classList.add('active');}})();
</script>
</c:if>
</body>
</html>
