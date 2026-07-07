<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!doctype html>
<html>
<head>
<meta charset="UTF-8">
<title>Yêu cầu hỗ trợ của tôi – Au-Delà</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
:root{--navy:#001e50;--blue:#1a6fde;--gold:#ffc62e;--red:#e53935;--green:#16a34a;--radius:16px;}
*,*::before,*::after{box-sizing:border-box;}
body{font-family:"Nunito",sans-serif;margin:0;background:#f0f4fa;min-height:100vh;}
.navbar-custom{background:rgba(0,30,80,0.35);backdrop-filter:blur(16px);-webkit-backdrop-filter:blur(16px);border-bottom:1px solid rgba(255,255,255,0.12);position:fixed;top:0;width:100%;z-index:9999;transition:background .3s;padding-top:4px;padding-bottom:4px;}
.navbar-custom.scrolled{background:rgba(0,30,80,0.85);}
.navbar-brand{padding:0;line-height:1;display:flex;align-items:center;}
.navbar-logo{height:56px;width:auto;transition:transform .35s cubic-bezier(.34,1.56,.64,1),filter .35s;}
.navbar-brand:hover .navbar-logo{transform:scale(1.18);filter:brightness(1.5) drop-shadow(0 0 10px rgba(142,224,255,.9));}
.navbar-dark .navbar-nav .nav-link{font-family:"Nunito",sans-serif;color:rgba(255,255,255,.85);font-size:18px;font-weight:700;margin-right:6px;padding:8px 20px;border-radius:8px;position:relative;align-self:center;transition:color .2s,background .2s,transform .2s;}
.navbar-dark .navbar-nav .nav-link::after{content:"";position:absolute;bottom:2px;left:50%;transform:translateX(-50%) scaleX(0);width:60%;height:2px;background:#ffc107;border-radius:2px;transition:transform .25s;}
.navbar-dark .navbar-nav .nav-link:hover,.navbar-dark .navbar-nav .nav-link.active{color:#fff;background:rgba(255,255,255,.15);}
.navbar-dark .navbar-nav .nav-link:hover::after,.navbar-dark .navbar-nav .nav-link.active::after{transform:translateX(-50%) scaleX(1);}
.nav-account-wrapper{position:relative;}
.btn-user{display:flex;align-items:center;gap:9px;font-family:"Nunito",sans-serif;font-size:17px;font-weight:700;color:white;border:1.5px solid rgba(255,255,255,.45);border-radius:30px;padding:7px 16px 7px 10px;background:rgba(255,255,255,.1);cursor:pointer;transition:background .2s,border-color .2s,transform .2s;text-decoration:none;white-space:nowrap;}
.btn-user:hover{background:rgba(255,255,255,.2);border-color:rgba(255,255,255,.8);color:white;transform:translateY(-1px);}
.btn-user .avatar{width:30px;height:30px;border-radius:50%;background:linear-gradient(135deg,#febb02,#ff8c00);display:flex;align-items:center;justify-content:center;font-size:13px;font-weight:800;color:#003580;flex-shrink:0;}
.btn-user .chevron{font-size:11px;margin-left:2px;transition:transform .2s;}
.btn-user.open .chevron{transform:rotate(180deg);}
.user-dropdown{position:absolute;top:calc(100% + 10px);right:0;min-width:220px;background:white;border-radius:14px;box-shadow:0 20px 50px rgba(0,0,0,.18);border:1px solid #eee;overflow:hidden;z-index:10000;opacity:0;transform:translateY(-10px) scale(.97);transform-origin:top right;transition:opacity .22s,transform .22s;pointer-events:none;}
.user-dropdown.show{opacity:1;transform:translateY(0) scale(1);pointer-events:auto;}
.user-dropdown-header{padding:14px 16px;display:flex;align-items:center;gap:12px;border-bottom:1px solid #f0f0f0;background:#fafafa;}
.user-dropdown-header .avatar-lg{width:40px;height:40px;border-radius:50%;background:linear-gradient(135deg,#febb02,#ff8c00);display:flex;align-items:center;justify-content:center;font-size:16px;font-weight:800;color:#003580;flex-shrink:0;}
.user-dropdown-header .user-info .name{font-size:15px;font-weight:800;color:#111;line-height:1.2;}
.user-dropdown-header .user-info .email{font-size:12px;color:#888;}
.user-dropdown-menu{padding:6px 0;}
.user-dropdown-item{display:flex;align-items:center;gap:12px;padding:10px 16px;font-size:14px;font-weight:600;color:#333;text-decoration:none;cursor:pointer;transition:background .15s,color .15s;}
.user-dropdown-item:hover{background:#f5f8ff;color:#1a6fde;}
.user-dropdown-item i{width:18px;text-align:center;font-size:15px;color:#1a6fde;}
.user-dropdown-item.danger{color:#e53935;}
.user-dropdown-item.danger i{color:#e53935;}
.user-dropdown-item.danger:hover{background:#fff5f5;}
.user-dropdown-divider{height:1px;background:#f0f0f0;margin:4px 0;}
.dropdown-rank-badge{display:inline-flex;align-items:center;gap:5px;font-size:11px;font-weight:800;padding:3px 10px;border-radius:100px;margin-top:5px;}
.drb-bronze{background:linear-gradient(135deg,#cd7f32,#e8a96a);color:white;}
.drb-silver{background:linear-gradient(135deg,#757575,#bdbdbd);color:white;}
.drb-gold{background:linear-gradient(135deg,#f5a800,#ffc62e);color:#3d2000;}
.support-hero{min-height:200px;background:linear-gradient(135deg,#001e50 0%,#003580 45%,#0055b3 100%);display:flex;align-items:flex-end;padding-top:80px;position:relative;overflow:hidden;}
.support-hero::before{content:"";position:absolute;inset:0;background:radial-gradient(ellipse 60% 80% at 80% 50%,rgba(255,198,46,.12) 0%,transparent 70%);}
.hero-inner{position:relative;z-index:1;padding-bottom:36px;}
.hero-badge{display:inline-flex;align-items:center;gap:8px;background:rgba(255,198,46,.18);border:1px solid rgba(255,198,46,.4);color:#ffc62e;font-size:12px;font-weight:800;padding:5px 14px;border-radius:100px;letter-spacing:1px;text-transform:uppercase;margin-bottom:14px;}
.hero-title{font-size:34px;font-weight:900;color:white;margin:0 0 6px;}
.hero-title span{color:#ffc62e;}
.hero-sub{color:rgba(255,255,255,.7);font-size:15px;}
.page-body{padding:36px 0 80px;}
.page-header{display:flex;align-items:center;justify-content:space-between;margin-bottom:24px;flex-wrap:wrap;gap:12px;}
.page-header-title{font-size:22px;font-weight:900;color:#0a1a3e;margin:0;}
.page-header-sub{font-size:14px;color:#9ca3af;margin:3px 0 0;}
.btn-new-request{display:inline-flex;align-items:center;gap:8px;background:linear-gradient(135deg,#1a6fde,#0055b3);color:white;font-weight:800;font-size:14px;padding:10px 22px;border-radius:10px;text-decoration:none;transition:transform .2s,box-shadow .2s;box-shadow:0 4px 14px rgba(26,111,222,.3);}
.btn-new-request:hover{transform:translateY(-1px);box-shadow:0 6px 20px rgba(26,111,222,.4);color:white;}
.btn-rate-limited{display:inline-flex;align-items:center;gap:8px;background:#f3f4f6;color:#9ca3af;font-weight:800;font-size:14px;padding:10px 22px;border-radius:10px;cursor:not-allowed;border:1.5px dashed #d1d5db;position:relative;}
.rate-limit-tooltip{position:absolute;bottom:calc(100% + 8px);right:0;background:#1f2937;color:white;font-size:12px;font-weight:600;padding:8px 14px;border-radius:8px;white-space:nowrap;opacity:0;pointer-events:none;transition:opacity .2s;z-index:100;}
.rate-limit-tooltip::after{content:"";position:absolute;top:100%;right:20px;border:5px solid transparent;border-top-color:#1f2937;}
.btn-rate-limited:hover .rate-limit-tooltip{opacity:1;}
.toast-success{background:linear-gradient(135deg,#f0fdf4,#dcfce7);border:1.5px solid #86efac;border-radius:14px;padding:20px 24px;margin-bottom:28px;display:flex;align-items:flex-start;gap:16px;animation:fadeInDown .4s ease both;}
.toast-icon{width:44px;height:44px;border-radius:50%;background:linear-gradient(135deg,#16a34a,#22c55e);display:flex;align-items:center;justify-content:center;flex-shrink:0;}
.toast-icon i{color:white;font-size:20px;}
.empty-state{text-align:center;padding:60px 20px;background:white;border-radius:var(--radius);box-shadow:0 4px 24px rgba(0,30,80,.07);}
.empty-icon{width:72px;height:72px;border-radius:50%;background:#f0f4fa;display:flex;align-items:center;justify-content:center;margin:0 auto 18px;}
.empty-icon i{font-size:32px;color:#aab;}
.req-card{background:white;border-radius:var(--radius);box-shadow:0 2px 16px rgba(0,30,80,.06);border:1.5px solid #e8edf5;margin-bottom:16px;overflow:hidden;transition:box-shadow .25s;animation:fadeInUp .4s ease both;}
.req-card:hover{box-shadow:0 8px 32px rgba(0,30,80,.12);}
.req-card-header{padding:18px 24px;display:flex;align-items:center;gap:14px;cursor:pointer;user-select:none;transition:background .15s;}
.req-card-header:hover{background:#fafbff;}
.req-num{width:36px;height:36px;border-radius:50%;background:linear-gradient(135deg,#1a6fde,#0055b3);color:white;font-size:13px;font-weight:800;display:flex;align-items:center;justify-content:center;flex-shrink:0;}
.req-title{font-size:15px;font-weight:800;color:#0a1a3e;margin-bottom:3px;}
.req-meta{font-size:12px;color:#9ca3af;display:flex;align-items:center;gap:10px;flex-wrap:wrap;}
.req-badges{display:flex;align-items:center;gap:8px;flex-wrap:wrap;margin-left:auto;}
.req-toggle-icon{color:#aaa;font-size:14px;transition:transform .35s cubic-bezier(.34,1.56,.64,1);margin-left:8px;flex-shrink:0;}
.req-card.open .req-toggle-icon{transform:rotate(180deg);}
.badge-status,.badge-prio,.badge-cat{padding:4px 10px;border-radius:100px;font-size:11px;font-weight:800;}
.s-open{background:#fef3c7;color:#92400e;}.s-progress{background:#dbeafe;color:#1e40af;}.s-resolved{background:#dcfce7;color:#14532d;}.s-closed{background:#f3f4f6;color:#4b5563;}
.p-high{background:#fee2e2;color:#991b1b;}.p-medium{background:#fef3c7;color:#92400e;}.p-low{background:#f0fdf4;color:#166534;}
.badge-cat{background:#f0f4ff;color:#3730a3;}
.req-detail{max-height:0;overflow:hidden;transition:max-height .5s cubic-bezier(.4,0,.2,1),opacity .4s ease;opacity:0;}
.req-card.open .req-detail{max-height:3000px;opacity:1;border-top:1px solid #f0f0f0;}
.detail-info{padding:18px 24px;background:#fafbff;border-bottom:1px solid #f0f0f0;display:grid;grid-template-columns:repeat(auto-fit,minmax(160px,1fr));gap:14px;}
.detail-info-item label{font-size:11px;font-weight:800;color:#9ca3af;text-transform:uppercase;letter-spacing:.5px;display:block;margin-bottom:4px;}
.detail-info-item span{font-size:14px;font-weight:700;color:#111;}
.conv-section{padding:20px 24px;}
.conv-box{max-height:320px;overflow-y:auto;padding-right:4px;scroll-behavior:smooth;}
.conv-box::-webkit-scrollbar{width:4px;}
.conv-box::-webkit-scrollbar-track{background:#f0f0f0;border-radius:4px;}
.conv-box::-webkit-scrollbar-thumb{background:#c5d9f5;border-radius:4px;}
.conv-box::-webkit-scrollbar-thumb:hover{background:#1a6fde;}
.btn-reply.loading{opacity:.7;pointer-events:none;}
.sending-indicator{display:none;align-items:center;gap:8px;font-size:13px;color:#1a6fde;font-weight:700;margin-top:8px;}
.sending-indicator.show{display:flex;}
.dot-flashing{width:8px;height:8px;border-radius:50%;background:#1a6fde;animation:dotFlash .8s infinite alternate;}
@keyframes dotFlash{from{opacity:.2}to{opacity:1}}
.conv-title{font-size:14px;font-weight:800;color:#374151;margin-bottom:16px;display:flex;align-items:center;gap:8px;}
.conv-title i{color:#1a6fde;}
.msg-row{display:flex;margin-bottom:14px;gap:10px;animation:msgIn .3s ease both;}
.msg-row.customer{flex-direction:row;}
.msg-row.staff{flex-direction:row-reverse;}
@keyframes msgIn{from{opacity:0;transform:translateY(8px)}to{opacity:1;transform:translateY(0)}}
.msg-avatar{width:34px;height:34px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:13px;font-weight:800;flex-shrink:0;margin-top:2px;}
.av-customer{background:linear-gradient(135deg,#febb02,#ff8c00);color:#003580;}
.av-staff{background:linear-gradient(135deg,#1a6fde,#0055b3);color:white;}
.av-manager{background:linear-gradient(135deg,#7c3aed,#5b21b6);color:white;}
.av-admin{background:linear-gradient(135deg,#e53935,#b71c1c);color:white;}
.msg-content{max-width:65%;}
.msg-row.staff .msg-content{align-items:flex-end;display:flex;flex-direction:column;}
.msg-name-row{display:flex;align-items:center;gap:6px;margin-bottom:4px;}
.msg-row.staff .msg-name-row{flex-direction:row-reverse;}
.msg-sender{font-size:12px;font-weight:800;color:#374151;}
.msg-role-badge{font-size:10px;font-weight:800;padding:2px 7px;border-radius:100px;}
.rb-customer{background:#dbeafe;color:#1e40af;}.rb-staff{background:#dcfce7;color:#14532d;}.rb-manager{background:#ede9fe;color:#5b21b6;}.rb-admin{background:#fee2e2;color:#991b1b;}
.msg-bubble{padding:10px 14px;border-radius:14px;font-size:14px;color:#1f2937;line-height:1.6;word-break:break-word;}
.msg-row.customer .msg-bubble{background:#f0f4ff;border-radius:4px 14px 14px 14px;}
.msg-row.staff .msg-bubble{background:#f0fdf4;border-radius:14px 4px 14px 14px;}
.msg-time{font-size:11px;color:#9ca3af;margin-top:4px;}
.msg-row.staff .msg-time{text-align:right;}
.reply-form-wrap{padding:0 24px 24px;}
.reply-form-inner{background:#f8faff;border:1.5px solid #e0eaff;border-radius:12px;padding:16px;}
.reply-form-title{font-size:13px;font-weight:800;color:#374151;margin-bottom:10px;}
.reply-textarea{width:100%;border:1.5px solid #e5e7eb;border-radius:10px;padding:12px 14px;font-size:14px;font-family:"Nunito",sans-serif;font-weight:600;color:#111;background:white;outline:none;resize:vertical;min-height:80px;transition:border-color .2s,box-shadow .2s;}
.reply-textarea:focus{border-color:#1a6fde;box-shadow:0 0 0 3px rgba(26,111,222,.1);}
.btn-reply{display:inline-flex;align-items:center;gap:8px;background:linear-gradient(135deg,#1a6fde,#0055b3);color:white;font-family:"Nunito",sans-serif;font-weight:800;font-size:14px;padding:10px 22px;border-radius:10px;border:none;cursor:pointer;margin-top:10px;transition:transform .2s,box-shadow .2s;box-shadow:0 4px 14px rgba(26,111,222,.3);}
.btn-reply:hover{transform:translateY(-1px);box-shadow:0 6px 20px rgba(26,111,222,.4);}
@keyframes fadeInUp{from{opacity:0;transform:translateY(20px)}to{opacity:1;transform:translateY(0)}}
iframe.reply-frame{display:none;width:0;height:0;border:none;}
@keyframes fadeInDown{from{opacity:0;transform:translateY(-16px)}to{opacity:1;transform:translateY(0)}}
.btn-history{display:inline-flex;align-items:center;gap:8px;background:white;color:#374151;font-weight:800;font-size:14px;padding:10px 20px;border-radius:10px;text-decoration:none;border:1.5px solid #e5e7eb;transition:all .2s;cursor:pointer;}
.btn-history:hover{border-color:#1a6fde;color:#1a6fde;background:#eef4ff;}
.history-section{margin-top:28px;}
.history-toggle{display:flex;align-items:center;gap:10px;cursor:pointer;padding:14px 20px;background:white;border-radius:12px;box-shadow:0 2px 12px rgba(0,30,80,.06);border:1.5px solid #e8edf5;user-select:none;transition:background .15s;}
.history-toggle:hover{background:#fafbff;}
.history-toggle-title{font-size:15px;font-weight:800;color:#374151;flex:1;}
.history-toggle-icon{font-size:13px;color:#aaa;transition:transform .35s cubic-bezier(.34,1.56,.64,1);}
.history-section.open .history-toggle-icon{transform:rotate(180deg);}
.history-list{max-height:0;overflow:hidden;transition:max-height .5s cubic-bezier(.4,0,.2,1),opacity .4s;opacity:0;margin-top:0;}
.history-section.open .history-list{max-height:5000px;opacity:1;margin-top:12px;}
.closed-card{opacity:0.75;border-color:#d1d5db;}
.btn-user-close{display:inline-flex;align-items:center;gap:6px;background:#f3f4f6;color:#6b7280;font-weight:800;font-size:13px;padding:8px 16px;border-radius:8px;border:1.5px solid #d1d5db;cursor:pointer;transition:all .2s;font-family:"Nunito",sans-serif;}
.btn-user-close:hover{background:#fee2e2;color:#e53935;border-color:#fca5a5;}
.file-download-link{
  display:inline-flex;
  align-items:center;
  gap:6px;
  font-size:13px;
  font-weight:800;
  color:#1a6fde;
  background:#eef4ff;
  padding:6px 12px;
  border-radius:8px;
  text-decoration:none;
  transition:all .2s;
}
.file-download-link:hover{
  background:#dceaff;
  color:#0b56b3;
}
</style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark navbar-custom" id="mainNavbar">
  <div class="container">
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
    <div class="navbar-nav ms-3 align-items-center">
      <a class="nav-link" href="MainController?action=home">Khách sạn</a>
      <a class="nav-link" href="MainController?action=entertainment">Vé vui chơi</a>
      <a class="nav-link active" href="MainController?action=createSupportRequest">Hỗ trợ</a>
      <a class="nav-link" href="about_us.jsp">Về chúng tôi</a>
    </div>
    <div class="ms-auto d-flex align-items-center gap-3">
      <c:if test="${not empty sessionScope.user}">
        <div class="nav-account-wrapper" id="userWrapper">
          <button class="btn-user" id="userBtn" onclick="toggleUserDropdown(event)">
            <div class="avatar">${fn:substring(sessionScope.user.name,0,1)}</div>
            <span>${sessionScope.user.name}</span>
            <i class="fa-solid fa-chevron-down chevron"></i>
          </button>
          <div class="user-dropdown" id="userDropdown">
            <div class="user-dropdown-header">
              <div class="avatar-lg">${fn:substring(sessionScope.user.name,0,1)}</div>
              <div class="user-info">
                <div class="name">${sessionScope.user.name}</div>
                <div class="email">${sessionScope.user.email}</div>
                <% int _de=0; if(session.getAttribute("user")!=null) _de=((model.UserDTO)session.getAttribute("user")).getExpPoints(); String _dc=_de>=4000?"drb-gold":_de>=2500?"drb-silver":"drb-bronze"; String _dl=_de>=4000?"V&#432;&#417;ng mi&#7879;n V&#224;ng":_de>=2500?"V&#432;&#417;ng mi&#7879;n B&#7841;c":_de>=1000?"V&#432;&#417;ng mi&#7879;n &#272;&#7891;ng":"Th&#224;nh vi&#234;n"; %>
                <div class="dropdown-rank-badge <%=_dc%>"><i class="fa-solid fa-crown" style="font-size:10px"></i> <%=_dl%></div>
              </div>
            </div>
            <div class="user-dropdown-menu">
              <a class="user-dropdown-item" href="MainController?action=myBookings"><i class="fa-regular fa-calendar-check"></i> L&#7883;ch s&#7917; &#273;&#7863;t ph&#242;ng</a>
              <a class="user-dropdown-item" href="MainController?action=myTickets"><i class="fa-solid fa-ticket"></i> L&#7883;ch s&#7917; mua v&#233; vui ch&#417;i</a>
              <div class="user-dropdown-divider"></div>
              <a class="user-dropdown-item" href="MainController?action=settings"><i class="fa-solid fa-gear"></i> C&#224;i &#273;&#7863;t t&#224;i kho&#7843;n</a>
              <div class="user-dropdown-divider"></div>
              <a class="user-dropdown-item danger" href="MainController?action=logout&redirect=home"><i class="fa-solid fa-right-from-bracket"></i> &#272;&#259;ng xu&#7845;t</a>
            </div>
          </div>
        </div>
      </c:if>
    </div>
  </div>
</nav>
<section class="support-hero">
  <div class="container hero-inner">
    <div class="hero-badge"><i class="fa-solid fa-list-check"></i> YÊU CẦU HỖ TRỢ</div>
    <h1 class="hero-title">Y&#234;u c&#7847;u c&#7911;a <span>t&#244;i</span></h1>
    <p class="hero-sub">Theo d&#245;i v&#224; ph&#7843;n h&#7891;i tr&#7921;c ti&#7871;p t&#7841;i &#273;&#226;y</p>
  </div>
</section>
<div class="page-body">
  <div class="container">
    <c:if test="${not empty sessionScope.message}">
      <div class="toast-success">
        <div class="toast-icon"><i class="fa-solid fa-check"></i></div>
        <div><div style="font-size:16px;font-weight:800;color:#14532d;margin-bottom:4px;">Th&#224;nh c&#244;ng!</div><div style="font-size:14px;color:#166534;">${sessionScope.message}</div></div>
      </div>
      <c:remove var="message" scope="session"/>
    </c:if>
    <c:if test="${not empty sessionScope.error}">
      <div class="alert alert-danger rounded-3 mb-4">${sessionScope.error}</div>
      <c:remove var="error" scope="session"/>
    </c:if>
    <div class="page-header">
      <div>
        <h2 class="page-header-title">Danh s&#225;ch y&#234;u c&#7847;u</h2>
        <p class="page-header-sub"><c:choose><c:when test="${not empty requests}">${fn:length(requests)} y&#234;u c&#7847;u</c:when><c:otherwise>Ch&#432;a c&#243; y&#234;u c&#7847;u n&#224;o</c:otherwise></c:choose></p>
      </div>
      <c:choose>
        <c:when test="${rateLimitExceeded}">
          <div class="btn-rate-limited"><i class="fa-solid fa-clock-rotate-left"></i> G&#7917;i y&#234;u c&#7847;u m&#7899;i<div class="rate-limit-tooltip">&#9888;&#65039; Thao t&#225;c qu&#225; nhi&#7873;u, vui l&#242;ng ch&#7853;m l&#7841;i (t&#7889;i &#273;a 2 y&#234;u c&#7847;u/gi&#7901;)</div></div>
        </c:when>
        <c:otherwise>
          <a href="MainController?action=createSupportRequest" class="btn-new-request"><i class="fa-solid fa-plus"></i> G&#7917;i y&#234;u c&#7847;u m&#7899;i</a>
        </c:otherwise>
      </c:choose>
    </div>
    <c:if test="${empty requests}">
      <div class="empty-state">
        <div class="empty-icon"><i class="fa-regular fa-folder-open"></i></div>
        <h4>Ch&#432;a c&#243; y&#234;u c&#7847;u h&#7895; tr&#417; n&#224;o</h4>
        <p>Khi b&#7841;n g&#7917;i y&#234;u c&#7847;u, ch&#250;ng s&#7869; xu&#7845;t hi&#7879;n &#7903; &#273;&#226;y.</p>
        <a href="MainController?action=createSupportRequest" class="btn-new-request"><i class="fa-solid fa-paper-plane"></i> G&#7917;i y&#234;u c&#7847;u &#273;&#7847;u ti&#234;n</a>
      </div>
    </c:if>
    <%-- Active requests only --%>
    <c:forEach var="r" items="${requests}" varStatus="vs">
      <c:if test="${r.status != 'CLOSED' && r.status != 'RESOLVED'}">
      <c:set var="curReplies" value="${repliesList[vs.index]}"/>
      <div class="req-card" id="card-${r.requestID}">
        <div class="req-card-header" onclick="toggleCard(${r.requestID})">
          <div class="req-num">${vs.index + 1}</div>
          <div style="flex:1;min-width:0;">
            <div class="req-title">${r.subject}</div>
            <div class="req-meta"><span><i class="fa-regular fa-clock"></i> ${r.createdAt}</span><c:if test="${not empty r.bookingID}"><span><i class="fa-solid fa-hashtag"></i> Booking #${r.bookingID}</span></c:if></div>
          </div>
          <div class="req-badges">
            <c:choose><c:when test="${r.priority == 'HIGH'}"><span class="badge-prio p-high">&#128308; Kh&#7849;n c&#7845;p</span></c:when><c:when test="${r.priority == 'MEDIUM'}"><span class="badge-prio p-medium">&#128993; B&#236;nh th&#432;&#7901;ng</span></c:when><c:otherwise><span class="badge-prio p-low">&#128994; Th&#7845;p</span></c:otherwise></c:choose>
            <c:choose><c:when test="${r.status == 'OPEN'}"><span class="badge-status s-open">&#128235; &#272;ang m&#7903;</span></c:when><c:when test="${r.status == 'IN_PROGRESS'}"><span class="badge-status s-progress">&#9881;&#65039; &#272;ang x&#7917; l&#253;</span></c:when><c:when test="${r.status == 'RESOLVED'}"><span class="badge-status s-resolved">&#9989; &#272;&#227; gi&#7843;i quy&#7871;t</span></c:when><c:otherwise><span class="badge-status s-closed">&#128274; &#272;&#227; &#273;&#243;ng</span></c:otherwise></c:choose>
            <span class="badge-cat">${r.category}</span>
          </div>
          <i class="fa-solid fa-chevron-down req-toggle-icon"></i>
        </div>
        <div class="req-detail">
          <div class="detail-info">
    <div class="detail-info-item"><label>Lo&#7841;i v&#7845;n &#273;&#7873;</label><span>${r.category}</span></div>

    <div class="detail-info-item"><label>Tr&#7841;ng th&#225;i</label><span><c:choose><c:when test="${r.status == 'OPEN'}">&#128235; &#272;ang m&#7903;</c:when><c:when test="${r.status == 'IN_PROGRESS'}">&#9881;&#65039; &#272;ang x&#7917; l&#253;</c:when><c:when test="${r.status == 'RESOLVED'}">&#9989; &#272;&#227; gi&#7843;i quy&#7871;t</c:when><c:otherwise>&#128274; &#272;&#227; &#273;&#243;ng</c:otherwise></c:choose></span></div>

    <div class="detail-info-item"><label>Ng&#224;y g&#7917;i</label><span>${r.createdAt}</span></div>

    <div class="detail-info-item">
        <label>File &#273;&#237;nh k&#232;m</label>
        <span>
            <c:choose>
                <c:when test="${not empty r.fileName}">
                    <a class="file-download-link"
                       href="MainController?action=downloadSupportFile&fileName=${r.fileName}">
                        <i class="fa-solid fa-download"></i> ${r.fileName}
                    </a>
                </c:when>
                <c:otherwise>
                    —
                </c:otherwise>
            </c:choose>
        </span>
    </div>
</div>
          <div class="conv-section">
            <div class="conv-title"><i class="fa-solid fa-comments"></i> Cu&#7897;c tr&#242; chuy&#7879;n</div>
            <div class="conv-box" id="convBox-${r.requestID}">
            <div class="msg-row customer">
              <div class="msg-avatar av-customer">${fn:substring(sessionScope.user.name,0,1)}</div>
              <div class="msg-content">
                <div class="msg-name-row"><span class="msg-sender">${sessionScope.user.name}</span><span class="msg-role-badge rb-customer">CUSTOMER</span></div>
                <div class="msg-bubble">${r.message}</div>
                <div class="msg-time">${r.createdAt}</div>
              </div>
            </div>
            <c:forEach var="rp" items="${curReplies}">
              <c:choose>
                <c:when test="${rp.senderRole == 'CUSTOMER'}">
                  <div class="msg-row customer">
                    <div class="msg-avatar av-customer">${fn:substring(rp.senderName,0,1)}</div>
                    <div class="msg-content">
                      <div class="msg-name-row"><span class="msg-sender">${rp.senderName}</span><span class="msg-role-badge rb-customer">CUSTOMER</span></div>
                      <div class="msg-bubble">${rp.replyMessage}</div>
                      <div class="msg-time">${rp.createdAt}</div>
                    </div>
                  </div>
                </c:when>
                <c:otherwise>
                  <div class="msg-row staff">
                    <div class="msg-avatar av-${fn:toLowerCase(rp.senderRole)}">${fn:substring(rp.senderName,0,1)}</div>
                    <div class="msg-content">
                      <div class="msg-name-row"><span class="msg-sender">${rp.senderName}</span><span class="msg-role-badge rb-${fn:toLowerCase(rp.senderRole)}">${rp.senderRole}</span></div>
                      <div class="msg-bubble">${rp.replyMessage}</div>
                      <div class="msg-time">${rp.createdAt}</div>
                    </div>
                  </div>
                </c:otherwise>
              </c:choose>
            </c:forEach>
          </div>
            </div><!-- end conv-box -->
          </div><!-- end conv-section -->
          <div class="reply-form-wrap">
            <c:choose>
              <c:when test="${r.status == 'CLOSED' || r.status == 'RESOLVED'}">
                <div style="background:#f3f4f6;border-radius:10px;padding:16px 20px;text-align:center;font-size:14px;color:#6b7280;font-weight:700;">
                  🔒 Yêu cầu này đã được <c:choose><c:when test="${r.status == 'CLOSED'}">đóng</c:when><c:otherwise>giải quyết</c:otherwise></c:choose>. Bạn không thể gửi thêm phản hồi.
                </div>
              </c:when>
              <c:otherwise>
                <div class="reply-form-inner">
                  <div class="reply-form-title"><i class="fa-solid fa-reply" style="color:#1a6fde;margin-right:6px"></i>G&#7917;i ph&#7843;n h&#7891;i</div>
                  <form action="MainController" method="post" target="replyFrame-${r.requestID}" id="replyForm-${r.requestID}" onsubmit="onReplySubmit(this, '${r.requestID}')">
                    <input type="hidden" name="action" value="customerReplySupport">
                    <input type="hidden" name="requestID" value="${r.requestID}">
                    <input type="hidden" name="senderName" value="${sessionScope.user.name}">
                    <textarea class="reply-textarea" name="replyMessage" required placeholder="Nh&#7853;p ph&#7843;n h&#7891;i c&#7911;a b&#7841;n..."></textarea>
                    <button type="submit" class="btn-reply" id="btnReply-${r.requestID}"><i class="fa-solid fa-paper-plane"></i> G&#7917;i ph&#7843;n h&#7891;i</button>
                    <div class="sending-indicator" id="sending-${r.requestID}"><div class="dot-flashing"></div> &#272;ang g&#7917;i...</div>
                  </form>
                  <iframe name="replyFrame-${r.requestID}" class="reply-frame" id="iframe-${r.requestID}"></iframe>
                </div>
              </c:otherwise>
            </c:choose>
          </div>
        </div>
      </div>
      </c:if>
    </c:forEach>

    <%-- ===== HISTORY SECTION ===== --%>
    <c:set var="histCount" value="0"/>
    <c:forEach var="r" items="${requests}">
      <c:if test="${r.status == 'CLOSED' || r.status == 'RESOLVED'}">
        <c:set var="histCount" value="${histCount + 1}"/>
      </c:if>
    </c:forEach>
    <c:if test="${histCount > 0}">
      <div class="history-section" id="historySection">
        <div class="history-toggle" onclick="toggleHistory()">
          <div class="history-toggle-title">
            <i class="fa-solid fa-clock-rotate-left" style="color:#6b7280;margin-right:8px"></i>
            L&#7883;ch s&#7917; y&#234;u c&#7847;u
            <span style="background:#f3f4f6;color:#4b5563;font-size:12px;padding:2px 10px;border-radius:100px;margin-left:8px;">${histCount}</span>
          </div>
          <i class="fa-solid fa-chevron-down history-toggle-icon"></i>
        </div>
        <div class="history-list">
          <c:forEach var="r" items="${requests}" varStatus="vs">
            <c:if test="${r.status == 'CLOSED' || r.status == 'RESOLVED'}">
              <c:set var="curReplies" value="${repliesList[vs.index]}"/>
              <div class="req-card closed-card" id="card-hist-${r.requestID}">
                <div class="req-card-header" onclick="toggleCard('hist-${r.requestID}')">
                  <div class="req-num">${vs.index + 1}</div>
                  <div style="flex:1;min-width:0;">
                    <div class="req-title">${r.subject}</div>
                    <div class="req-meta"><span><i class="fa-regular fa-clock"></i> ${r.createdAt}</span></div>
                  </div>
                  <div class="req-badges">
                    <c:choose>
                      <c:when test="${r.status == 'RESOLVED'}"><span class="badge-status s-resolved">&#9989; &#272;&#227; gi&#7843;i quy&#7871;t</span></c:when>
                      <c:otherwise><span class="badge-status s-closed">&#128274; &#272;&#227; &#273;&#243;ng</span></c:otherwise>
                    </c:choose>
                    <span class="badge-cat">${r.category}</span>
                  </div>
                  <i class="fa-solid fa-chevron-down req-toggle-icon"></i>
                </div>
                <div class="req-detail">
                 <div class="detail-info">
    <div class="detail-info-item"><label>Lo&#7841;i v&#7845;n &#273;&#7873;</label><span>${r.category}</span></div>

    <div class="detail-info-item"><label>Tr&#7841;ng th&#225;i</label><span><c:choose><c:when test="${r.status == 'RESOLVED'}">&#9989; &#272;&#227; gi&#7843;i quy&#7871;t</c:when><c:otherwise>&#128274; &#272;&#227; &#273;&#243;ng</c:otherwise></c:choose></span></div>

    <div class="detail-info-item"><label>Ng&#224;y g&#7917;i</label><span>${r.createdAt}</span></div>

    <div class="detail-info-item">
        <label>File &#273;&#237;nh k&#232;m</label>
        <span>
            <c:choose>
                <c:when test="${not empty r.fileName}">
                    <a class="file-download-link"
                       href="MainController?action=downloadSupportFile&fileName=${r.fileName}">
                        <i class="fa-solid fa-download"></i> ${r.fileName}
                    </a>
                </c:when>
                <c:otherwise>
                    —
                </c:otherwise>
            </c:choose>
        </span>
    </div>
</div>
                  <div class="conv-section">
                    <div class="conv-title"><i class="fa-solid fa-comments"></i> Cu&#7897;c tr&#242; chuy&#7879;n</div>
                    <div class="conv-box" id="convBox-hist-${r.requestID}">
                      <div class="msg-row customer">
                        <div class="msg-avatar av-customer">${fn:substring(sessionScope.user.name,0,1)}</div>
                        <div class="msg-content">
                          <div class="msg-name-row"><span class="msg-sender">${sessionScope.user.name}</span><span class="msg-role-badge rb-customer">CUSTOMER</span></div>
                          <div class="msg-bubble">${r.message}</div>
                          <div class="msg-time">${r.createdAt}</div>
                        </div>
                      </div>
                      <c:forEach var="rp" items="${curReplies}">
                        <c:choose>
                          <c:when test="${rp.senderRole == 'CUSTOMER'}">
                            <div class="msg-row customer">
                              <div class="msg-avatar av-customer">${fn:substring(rp.senderName,0,1)}</div>
                              <div class="msg-content">
                                <div class="msg-name-row"><span class="msg-sender">${rp.senderName}</span><span class="msg-role-badge rb-customer">CUSTOMER</span></div>
                                <div class="msg-bubble">${rp.replyMessage}</div>
                                <div class="msg-time">${rp.createdAt}</div>
                              </div>
                            </div>
                          </c:when>
                          <c:otherwise>
                            <div class="msg-row staff">
                              <div class="msg-avatar av-${fn:toLowerCase(rp.senderRole)}">${fn:substring(rp.senderName,0,1)}</div>
                              <div class="msg-content">
                                <div class="msg-name-row"><span class="msg-sender">${rp.senderName}</span><span class="msg-role-badge rb-${fn:toLowerCase(rp.senderRole)}">${rp.senderRole}</span></div>
                                <div class="msg-bubble">${rp.replyMessage}</div>
                                <div class="msg-time">${rp.createdAt}</div>
                              </div>
                            </div>
                          </c:otherwise>
                        </c:choose>
                      </c:forEach>
                    </div>
                    <div style="text-align:center;padding:10px 16px;background:#f3f4f6;border-radius:8px;font-size:13px;color:#6b7280;font-weight:600;margin-top:8px;">
                      &#128274; Y&#234;u c&#7847;u n&#224;y &#273;&#227; &#273;&#432;&#7907;c &#273;&#243;ng.
                    </div>
                  </div>
                </div>
              </div>
            </c:if>
          </c:forEach>
        </div>
      </div>
    </c:if>

  </div>
</div>
<script>
window.addEventListener("scroll",function(){
  document.getElementById("mainNavbar").classList.toggle("scrolled",window.scrollY>20);
});

function toggleUserDropdown(e){
  e.stopPropagation();
  var dd=document.getElementById("userDropdown"),btn=document.getElementById("userBtn");
  if(!dd||!btn) return;
  var open=dd.classList.toggle("show");
  btn.classList.toggle("open",open);
}
window.addEventListener("click",function(e){
  if(!e.target.closest("#userWrapper")){
    var dd=document.getElementById("userDropdown"),btn=document.getElementById("userBtn");
    if(dd) dd.classList.remove("show");
    if(btn) btn.classList.remove("open");
  }
});

function toggleHistory(){
  var sec=document.getElementById("historySection");
  if(sec) sec.classList.toggle("open");
}
function toggleCard(id){
  var card=document.getElementById("card-"+id);
  card.classList.toggle("open");
  if(card.classList.contains("open")){
    setTimeout(function(){ scrollConvToBottom(id); }, 500);
  }
}

function scrollConvToBottom(id){
  var box=document.getElementById("convBox-"+id);
  if(box) box.scrollTop=box.scrollHeight;
}

// Khi form submit vào iframe
function onReplySubmit(form, requestID){
  var textarea=form.querySelector("textarea[name=replyMessage]");
  var msg=textarea.value.trim();
  if(!msg) return false;

  var senderName=form.querySelector("input[name=senderName]").value;
  var btn=document.getElementById("btnReply-"+requestID);
  var sending=document.getElementById("sending-"+requestID);

  // Disable button, show loading
  btn.classList.add("loading");
  sending.classList.add("show");

  // Lưu nội dung tin nhắn để append sau khi iframe load xong
  var pendingMsg={msg:msg, sender:senderName};

  // Khi iframe load xong (sau khi server xử lý xong redirect)
  var iframe=document.getElementById("iframe-"+requestID);
  iframe.onload=function(){
    btn.classList.remove("loading");
    sending.classList.remove("show");

    // Append tin nhắn mới vào conversation
    appendMessage(requestID, pendingMsg.sender, pendingMsg.msg);
    textarea.value="";
    scrollConvToBottom(requestID);

    // Reset iframe onload để không trigger lần sau
    iframe.onload=null;
  };

  return true; // cho phép form submit
}

function appendMessage(requestID, senderName, msg){
  var box=document.getElementById("convBox-"+requestID);
  if(!box) return;
  var now=new Date().toLocaleString("vi-VN");
  var bubble=document.createElement("div");
  bubble.className="msg-row customer";
  bubble.innerHTML=
    "<div class=\"msg-avatar av-customer\">"+esc(senderName.charAt(0))+"</div>"+
    "<div class=\"msg-content\">"+
      "<div class=\"msg-name-row\">"+
        "<span class=\"msg-sender\">"+esc(senderName)+"</span>"+
        "<span class=\"msg-role-badge rb-customer\">CUSTOMER</span>"+
      "</div>"+
      "<div class=\"msg-bubble\">"+esc(msg).replace(/\n/g,"<br>")+"</div>"+
      "<div class=\"msg-time\">"+now+"</div>"+
    "</div>";
  box.appendChild(bubble);
}

function esc(t){
  return String(t).replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;").replace(/"/g,"&quot;");
}

// Auto-open card từ URL param
var urlParams=new URLSearchParams(window.location.search);
var openCard=urlParams.get("openCard");
if(openCard){
  var card=document.getElementById("card-"+openCard);
  if(card){
    card.classList.add("open");
    setTimeout(function(){
      card.scrollIntoView({behavior:"smooth",block:"center"});
      scrollConvToBottom(openCard);
    },300);
  }
}
</script>
</body>
</html>