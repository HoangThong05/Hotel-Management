<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!doctype html>
<html>
<head>
<meta charset="UTF-8">
<title>Về chúng tôi – Au-Delà</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
*, *::before, *::after { box-sizing: border-box; }
body { font-family: 'Nunito', sans-serif; margin: 0; background: #001033; min-height: 100vh; }

/* ===== NAVBAR ===== */
.navbar-custom {
  background: rgba(0,30,80,0.35); backdrop-filter: blur(16px);
  -webkit-backdrop-filter: blur(16px);
  border-bottom: 1px solid rgba(255,255,255,0.12);
  position: fixed; top: 0; width: 100%; z-index: 9999;
  transition: background 0.3s ease; padding: 4px 0; overflow: visible;
}
.navbar-custom.scrolled { background: rgba(0,30,80,0.92); }
.navbar-brand { padding: 0; line-height: 1; display: flex; align-items: center; overflow: visible; }
.navbar-logo { height: 56px; width: auto; overflow: visible; transition: transform 0.35s cubic-bezier(.34,1.56,.64,1), filter 0.35s ease; }
.navbar-brand:hover .navbar-logo { transform: scale(1.18); filter: brightness(1.5) drop-shadow(0 0 10px rgba(142,224,255,0.9)) drop-shadow(0 0 22px rgba(255,198,46,0.6)); }
.navbar-dark .navbar-nav .nav-link {
  font-family: 'Nunito', sans-serif; color: rgba(255,255,255,0.85);
  font-size: 18px; font-weight: 700; margin-right: 6px;
  padding: 8px 20px; border-radius: 8px; letter-spacing: 0.4px;
  position: relative; align-self: center;
  transition: color 0.2s, background 0.2s, transform 0.2s;
}
.navbar-dark .navbar-nav .nav-link::after {
  content: ''; position: absolute; bottom: 2px; left: 50%;
  transform: translateX(-50%) scaleX(0); width: 60%; height: 2px;
  background: #ffc107; border-radius: 2px; transition: transform 0.25s;
}
.navbar-dark .navbar-nav .nav-link:hover { color: #fff; background: rgba(255,255,255,0.12); transform: translateY(-1px); }
.navbar-dark .navbar-nav .nav-link:hover::after { transform: translateX(-50%) scaleX(1); }
.navbar-dark .navbar-nav .nav-link.active { color: #fff; background: rgba(255,255,255,0.15); }
.navbar-dark .navbar-nav .nav-link.active::after { transform: translateX(-50%) scaleX(1); }
.nav-account-wrapper { position: relative; }
.btn-account { display: flex; align-items: center; gap: 8px; font-family: 'Nunito',sans-serif; font-size: 17px; font-weight: 700; color: white; border: 1.5px solid rgba(255,255,255,0.5); border-radius: 10px; padding: 8px 18px; background: transparent; cursor: pointer; transition: background .2s, border-color .2s, transform .2s; text-decoration: none; white-space: nowrap; }
.btn-account:hover { background: rgba(255,255,255,0.15); border-color: white; color: white; transform: translateY(-1px); }
.btn-account .chevron { font-size: 11px; transition: transform .2s; margin-left: 2px; }
.btn-account.open .chevron { transform: rotate(180deg); }
.account-dropdown { position: absolute; top: calc(100% + 10px); right: 0; min-width: 220px; background: white; border-radius: 14px; box-shadow: 0 20px 50px rgba(0,0,0,0.18); border: 1px solid #eee; overflow: hidden; z-index: 10000; opacity: 0; transform: translateY(-10px) scale(0.97); transform-origin: top right; transition: opacity .22s, transform .22s; pointer-events: none; }
.account-dropdown.show { opacity: 1; transform: translateY(0) scale(1); pointer-events: auto; }
.acc-dropdown-header { padding: 16px 18px 10px; font-size: 13px; color: #888; font-weight: 600; border-bottom: 1px solid #f0f0f0; }
.acc-dropdown-header strong { display: block; font-size: 15px; color: #222; margin-bottom: 2px; }
.acc-btn-register { display: block; margin: 12px 14px 6px; background: #1a6fde; color: white; font-weight: 700; font-size: 14px; text-align: center; padding: 10px; border-radius: 9px; text-decoration: none; transition: background .2s, transform .15s; }
.acc-btn-register:hover { background: #155dc0; color: white; transform: translateY(-1px); }
.acc-btn-login { display: block; margin: 0 14px 12px; background: white; color: #1a6fde; font-weight: 700; font-size: 14px; text-align: center; padding: 9px; border-radius: 9px; text-decoration: none; border: 1.5px solid #1a6fde; transition: background .2s, transform .15s; }
.acc-btn-login:hover { background: #f0f5ff; transform: translateY(-1px); }
.btn-user { display: flex; align-items: center; gap: 9px; font-family: 'Nunito',sans-serif; font-size: 17px; font-weight: 700; color: white; border: 1.5px solid rgba(255,255,255,0.45); border-radius: 30px; padding: 7px 16px 7px 10px; background: rgba(255,255,255,0.1); cursor: pointer; transition: background .2s, border-color .2s, transform .2s; text-decoration: none; white-space: nowrap; }
.btn-user:hover { background: rgba(255,255,255,0.2); border-color: rgba(255,255,255,0.8); color: white; transform: translateY(-1px); }
.btn-user .avatar { width: 30px; height: 30px; border-radius: 50%; background: linear-gradient(135deg,#febb02,#ff8c00); display: flex; align-items: center; justify-content: center; font-size: 13px; font-weight: 800; color: #003580; flex-shrink: 0; }
.btn-user .chevron { font-size: 11px; margin-left: 2px; transition: transform .2s; }
.btn-user.open .chevron { transform: rotate(180deg); }
.user-dropdown { position: absolute; top: calc(100% + 10px); right: 0; min-width: 220px; background: white; border-radius: 14px; box-shadow: 0 20px 50px rgba(0,0,0,0.18); border: 1px solid #eee; overflow: hidden; z-index: 10000; opacity: 0; transform: translateY(-10px) scale(0.97); transform-origin: top right; transition: opacity .22s, transform .22s; pointer-events: none; }
.user-dropdown.show { opacity: 1; transform: translateY(0) scale(1); pointer-events: auto; }
.user-dropdown-header { padding: 14px 16px; display: flex; align-items: center; gap: 12px; border-bottom: 1px solid #f0f0f0; background: #fafafa; }
.user-dropdown-header .avatar-lg { width: 40px; height: 40px; border-radius: 50%; background: linear-gradient(135deg,#febb02,#ff8c00); display: flex; align-items: center; justify-content: center; font-size: 16px; font-weight: 800; color: #003580; flex-shrink: 0; }
.user-dropdown-header .user-info .name { font-size: 15px; font-weight: 800; color: #111; line-height: 1.2; }
.user-dropdown-header .user-info .email { font-size: 12px; color: #888; }
.user-dropdown-menu { padding: 6px 0; }
.user-dropdown-item { display: flex; align-items: center; gap: 12px; padding: 10px 16px; font-size: 14px; font-weight: 600; color: #333; text-decoration: none; cursor: pointer; transition: background .15s, color .15s; }
.user-dropdown-item:hover { background: #f5f8ff; color: #1a6fde; }
.user-dropdown-item i { width: 18px; text-align: center; font-size: 15px; color: #1a6fde; }
.user-dropdown-item.danger { color: #e53935; }
.user-dropdown-item.danger i { color: #e53935; }
.user-dropdown-item.danger:hover { background: #fff5f5; }
.user-dropdown-divider { height: 1px; background: #f0f0f0; margin: 4px 0; }
.dropdown-rank-badge { display: inline-flex; align-items: center; gap: 5px; font-size: 11px; font-weight: 800; padding: 3px 10px; border-radius: 100px; margin-top: 5px; }
.drb-bronze { background: linear-gradient(135deg,#cd7f32,#e8a96a); color: white; }
.drb-silver { background: linear-gradient(135deg,#757575,#bdbdbd); color: white; }
.drb-gold   { background: linear-gradient(135deg,#f5a800,#ffc62e); color: #3d2000; }

/* ===== HERO MINI ===== */
.about-hero {
  min-height: 260px; padding-top: 80px;
  background: linear-gradient(160deg,#001033 0%,#001e50 55%,#002d7a 100%);
  display: flex; align-items: center; position: relative; overflow: hidden;
}
.about-hero::before {
  content: ''; position: absolute; inset: 0;
  background: radial-gradient(ellipse 60% 80% at 80% 50%, rgba(255,198,46,0.1) 0%, transparent 70%);
}
.about-hero-inner { position: relative; z-index: 1; padding: 48px 0; }
.about-hero-badge {
  display: inline-flex; align-items: center; gap: 8px;
  background: rgba(255,198,46,0.15); border: 1px solid rgba(255,198,46,0.35);
  color: #ffc62e; font-size: 11px; font-weight: 800; padding: 5px 14px;
  border-radius: 100px; letter-spacing: 2px; text-transform: uppercase; margin-bottom: 16px;
}
.about-hero-title { font-size: 48px; font-weight: 900; color: #fff; margin: 0 0 12px; line-height: 1.1; }
.about-hero-title span { color: #ffc62e; }
.about-hero-sub { font-size: 17px; color: rgba(255,255,255,0.65); max-width: 560px; line-height: 1.7; }

/* ===== ABOUT SECTION ===== */
.au-about {
  background: linear-gradient(160deg,#001033 0%,#001e50 50%,#002d7a 100%);
  padding: 80px 0; position: relative; overflow: hidden;
}
.au-about::before {
  content: ''; position: absolute; inset: 0;
  background: radial-gradient(ellipse 70% 60% at 80% 20%, rgba(255,198,46,0.07) 0%, transparent 70%), radial-gradient(ellipse 50% 40% at 10% 80%, rgba(100,200,255,0.06) 0%, transparent 70%);
  pointer-events: none;
}
.au-dots { position: absolute; inset: 0; overflow: hidden; pointer-events: none; }
.au-dot { position: absolute; border-radius: 50%; background: rgba(255,198,46,0.12); animation: auFloatDot linear infinite; }
@keyframes auFloatDot { 0%{transform:translateY(0) scale(1);opacity:0.4} 50%{opacity:0.8} 100%{transform:translateY(-80px) scale(0.6);opacity:0} }
.au-inner { max-width: 1100px; margin: 0 auto; padding: 0 24px; position: relative; z-index: 1; }
.au-eyebrow { display: inline-flex; align-items: center; gap: 8px; background: rgba(255,198,46,0.12); border: 1px solid rgba(255,198,46,0.3); color: #ffc62e; font-size: 11px; font-weight: 800; padding: 5px 14px; border-radius: 100px; letter-spacing: 2px; text-transform: uppercase; margin-bottom: 18px; }
.au-title { font-size: 42px; font-weight: 900; color: #fff; line-height: 1.15; margin: 0 0 16px; }
.au-title span { color: #ffc62e; position: relative; }
.au-title span::after { content: ''; position: absolute; bottom: -4px; left: 0; right: 0; height: 2px; background: linear-gradient(90deg,#ffc62e,transparent); border-radius: 2px; }
.au-sub { font-size: 16px; color: rgba(255,255,255,0.65); line-height: 1.7; max-width: 480px; margin: 0 0 28px; }
.au-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 56px; align-items: center; }
.au-divider { width: 60px; height: 3px; background: linear-gradient(90deg,#ffc62e,rgba(255,198,46,0.2)); border-radius: 2px; margin-bottom: 20px; }
.au-stat-row { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; }
.au-stat { background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.1); border-radius: 16px; padding: 20px 22px; position: relative; overflow: hidden; transition: transform 0.3s, border-color 0.3s; cursor: default; }
.au-stat:hover { transform: translateY(-4px); border-color: rgba(255,198,46,0.4); }
.au-stat::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 2px; background: linear-gradient(90deg,#ffc62e,transparent); opacity: 0; transition: opacity 0.3s; }
.au-stat:hover::before { opacity: 1; }
.au-stat-num { font-size: 36px; font-weight: 900; color: #ffc62e; line-height: 1; margin-bottom: 4px; }
.au-stat-lbl { font-size: 13px; color: rgba(255,255,255,0.6); font-weight: 600; }
.au-features { display: flex; flex-direction: column; gap: 14px; }
.au-feat { display: flex; align-items: flex-start; gap: 14px; background: rgba(255,255,255,0.04); border: 1px solid rgba(255,255,255,0.08); border-radius: 14px; padding: 16px 18px; transition: all 0.3s; cursor: default; }
.au-feat:hover { background: rgba(255,255,255,0.08); border-color: rgba(255,198,46,0.25); transform: translateX(6px); }
.au-feat-ico { width: 42px; height: 42px; border-radius: 12px; flex-shrink: 0; display: flex; align-items: center; justify-content: center; font-size: 20px; }
.au-feat-ico.ico-gold  { background: rgba(255,198,46,0.15); }
.au-feat-ico.ico-blue  { background: rgba(26,111,222,0.2); }
.au-feat-ico.ico-green { background: rgba(34,197,94,0.15); }
.au-feat-title { font-size: 15px; font-weight: 800; color: #fff; margin: 0 0 3px; }
.au-feat-desc  { font-size: 13px; color: rgba(255,255,255,0.55); line-height: 1.5; margin: 0; }
.au-support-strip { background: rgba(255,255,255,0.04); border-top: 1px solid rgba(255,255,255,0.08); margin-top: 60px; padding-top: 36px; display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 16px; }
.au-support-lbl { font-size: 12px; color: rgba(255,255,255,0.5); font-weight: 700; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 6px; }
.au-support-msg { font-size: 18px; font-weight: 800; color: #fff; }
.au-support-link { display: inline-flex; align-items: center; gap: 10px; background: #ffc62e; color: #001e50; font-family: 'Nunito',sans-serif; font-size: 15px; font-weight: 800; padding: 13px 28px; border-radius: 12px; text-decoration: none; transition: all 0.2s; }
.au-support-link:hover { background: #ffb300; color: #001e50; transform: translateY(-2px); box-shadow: 0 8px 24px rgba(255,198,46,0.35); }

/* ===== TEAM / MISSION SECTION ===== */
.mission-section { background: #f0f4fa; padding: 80px 0; }
.mission-inner { max-width: 1100px; margin: 0 auto; padding: 0 24px; }
.mission-grid { display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 24px; margin-top: 48px; }
.mission-card { background: white; border-radius: 20px; padding: 32px 28px; box-shadow: 0 4px 24px rgba(0,30,80,0.07); text-align: center; transition: transform 0.3s, box-shadow 0.3s; }
.mission-card:hover { transform: translateY(-6px); box-shadow: 0 12px 36px rgba(0,30,80,0.14); }
.mission-ico { width: 64px; height: 64px; border-radius: 18px; margin: 0 auto 18px; display: flex; align-items: center; justify-content: center; font-size: 28px; }
.mission-ico.navy { background: linear-gradient(135deg,#001e50,#003580); }
.mission-ico.gold  { background: linear-gradient(135deg,#f5a800,#ffc62e); }
.mission-ico.blue  { background: linear-gradient(135deg,#1a6fde,#0055b3); }
.mission-card h3 { font-size: 18px; font-weight: 900; color: #001e50; margin: 0 0 10px; }
.mission-card p  { font-size: 14px; color: #6b7280; line-height: 1.7; margin: 0; }
.section-eyebrow { display: inline-flex; align-items: center; gap: 8px; background: rgba(26,111,222,0.08); border: 1px solid rgba(26,111,222,0.2); color: #1a6fde; font-size: 11px; font-weight: 800; padding: 5px 14px; border-radius: 100px; letter-spacing: 2px; text-transform: uppercase; margin-bottom: 16px; }
.section-title { font-size: 36px; font-weight: 900; color: #001e50; margin: 0 0 10px; }
.section-sub   { font-size: 16px; color: #6b7280; max-width: 520px; line-height: 1.7; }

/* ===== FOOTER SIMPLE ===== */
.about-footer { background: #001033; padding: 32px 0; text-align: center; border-top: 1px solid rgba(255,255,255,0.08); }
.about-footer p { color: rgba(255,255,255,0.4); font-size: 14px; margin: 0; }
.about-footer a { color: #ffc62e; text-decoration: none; font-weight: 700; }

/* scroll reveal */
.au-reveal       { opacity: 0; transform: translateY(32px);  transition: opacity 0.7s ease, transform 0.7s ease; }
.au-reveal-right { opacity: 0; transform: translateX(32px);  transition: opacity 0.7s ease, transform 0.7s ease; }
.au-reveal-left  { opacity: 0; transform: translateX(-32px); transition: opacity 0.7s ease, transform 0.7s ease; }
.au-reveal.au-visible, .au-reveal-right.au-visible, .au-reveal-left.au-visible { opacity: 1; transform: translate(0); }
.au-d1{transition-delay:0s} .au-d2{transition-delay:0.12s} .au-d3{transition-delay:0.24s} .au-d4{transition-delay:0.36s} .au-d5{transition-delay:0.48s}

@media(max-width:900px){ .au-grid,.mission-grid{grid-template-columns:1fr;gap:28px;} .au-title{font-size:30px;} .about-hero-title{font-size:32px;} }
</style>
</head>
<body>

<!-- ===== NAVBAR ===== -->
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
          <text x="102" y="62" font-family="Georgia,'Times New Roman',serif" font-size="46" font-weight="700" font-style="italic" fill="#ffc62e" letter-spacing="-1">Delà</text>
        </g>
        <text x="18" y="78" font-family="Arial,sans-serif" font-size="10" font-weight="600" fill="#8ee0ff" text-anchor="middle" letter-spacing="2.5">BOOKING</text>
        <text x="200" y="78" font-family="Arial,sans-serif" font-size="10" font-weight="600" fill="#ffc62e" text-anchor="middle" letter-spacing="2">EXPERIENCE</text>
      </svg>
    </a>
    <div class="navbar-nav ms-3 align-items-center">
      <a class="nav-link" href="MainController?action=home">Khách sạn</a>
      <a class="nav-link" href="MainController?action=entertainment">Vé vui chơi</a>
      <a class="nav-link" href="MainController?action=createSupportRequest">Hỗ trợ</a>
      <a class="nav-link active" href="about_us.jsp">Về chúng tôi</a>
    </div>
    <div class="ms-auto d-flex align-items-center gap-3">
      <c:choose>
        <c:when test="${not empty sessionScope.user}">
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
                  <%
                    int _de=0;
                    if(session.getAttribute("user")!=null) _de=((model.UserDTO)session.getAttribute("user")).getExpPoints();
                    String _dc=_de>=25000?"drb-gold":_de>=15000?"drb-silver":_de>=5000?"drb-bronze":"drb-bronze";
                    String _dl=_de>=25000?"Vương miện Vàng":_de>=15000?"Vương miện Bạc":_de>=5000?"Vương miện Đồng":"Thành viên";
                  %>
                  <div class="dropdown-rank-badge <%=_dc%>"><i class="fa-solid fa-crown" style="font-size:10px"></i> <%=_dl%></div>
                </div>
              </div>
              <div class="user-dropdown-menu">
                <a class="user-dropdown-item" href="MainController?action=myBookings"><i class="fa-regular fa-calendar-check"></i> Lịch sử đặt phòng</a>
                <a class="user-dropdown-item" href="MainController?action=myTickets"><i class="fa-solid fa-ticket"></i> Lịch sử mua vé vui chơi</a>
                <div class="user-dropdown-divider"></div>
                <a class="user-dropdown-item" href="MainController?action=settings"><i class="fa-solid fa-gear"></i> Cài đặt tài khoản</a>
                <div class="user-dropdown-divider"></div>
                <a class="user-dropdown-item danger" href="MainController?action=logout&redirect=home"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
              </div>
            </div>
          </div>
        </c:when>
        <c:otherwise>
          <div class="nav-account-wrapper" id="accountWrapper">
            <button class="btn-account" id="accountBtn" onclick="toggleAccountDropdown(event)">
              <i class="fa-regular fa-user"></i><span>Tài khoản</span>
              <i class="fa-solid fa-chevron-down chevron"></i>
            </button>
            <div class="account-dropdown" id="accountDropdown">
              <div class="acc-dropdown-header"><strong>Chào mừng bạn!</strong>Đăng nhập để trải nghiệm tốt hơn</div>
              <a class="acc-btn-register" href="signup.jsp">Đăng ký</a>
              <a class="acc-btn-login" href="login.jsp">Đăng nhập</a>
            </div>
          </div>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
</nav>

<!-- ===== HERO ===== -->
<section class="about-hero">
  <div class="container about-hero-inner">
    <div class="about-hero-badge"><i class="fa-solid fa-star"></i> AU-DELÀ BOOKING</div>
    <h1 class="about-hero-title">Về <span>Au-Delà</span></h1>
    <p class="about-hero-sub">Nền tảng đặt phòng khách sạn & vé vui chơi hàng đầu — nơi mỗi chuyến đi trở thành một trải nghiệm đáng nhớ.</p>
  </div>
</section>

<!-- ===== STATS + FEATURES ===== -->
<section class="au-about">
  <div class="au-dots" id="auDotsContainer"></div>
  <div class="au-inner">
    <div class="au-grid">
      <div>
        <div class="au-eyebrow au-reveal au-d1">✦ Về chúng tôi</div>
        <div class="au-divider au-reveal au-d2"></div>
        <h2 class="au-title au-reveal au-d2">Trải nghiệm du lịch<br><span>đẳng cấp</span> cùng Au-Delà</h2>
        <p class="au-sub au-reveal au-d3">Au-Delà được thành lập với sứ mệnh mang đến những trải nghiệm lưu trú và giải trí tốt nhất — nơi công nghệ gặp gỡ sự tinh tế để biến mỗi chuyến đi thành kỷ niệm đáng nhớ.</p>
        <div class="au-stat-row">
          <div class="au-stat au-reveal au-d3"><div class="au-stat-num" id="auCnt1">0</div><div class="au-stat-lbl">Khách sạn đối tác</div></div>
          <div class="au-stat au-reveal au-d4"><div class="au-stat-num" id="auCnt2">0</div><div class="au-stat-lbl">Điểm vui chơi</div></div>
          <div class="au-stat au-reveal au-d4"><div class="au-stat-num" id="auCnt3">0</div><div class="au-stat-lbl">Thời gian hoạt động</div></div>
          <div class="au-stat au-reveal au-d5"><div class="au-stat-num" id="auCnt4">0</div><div class="au-stat-lbl">Khách hàng hài lòng</div></div>
        </div>
      </div>
      <div class="au-features au-reveal-right au-d1">
        <div class="au-feat"><div class="au-feat-ico ico-gold">🏅</div><div><p class="au-feat-title">Giá tốt nhất được đảm bảo</p><p class="au-feat-desc">Chúng tôi so sánh hàng nghìn giá phòng để đảm bảo bạn luôn nhận được deal tốt nhất, không cần tìm kiếm thêm.</p></div></div>
        <div class="au-feat"><div class="au-feat-ico ico-blue">🔒</div><div><p class="au-feat-title">Thanh toán an toàn & minh bạch</p><p class="au-feat-desc">Tích hợp VietQR, MoMo, ZaloPay — thanh toán tức thì, xác nhận ngay, không phát sinh phí ẩn.</p></div></div>
        <div class="au-feat"><div class="au-feat-ico ico-green">⚡</div><div><p class="au-feat-title">Đặt phòng trong 60 giây</p><p class="au-feat-desc">Giao diện tối ưu cho tốc độ — từ tìm kiếm đến xác nhận đặt phòng chỉ cần vài bước đơn giản.</p></div></div>
        <div class="au-feat"><div class="au-feat-ico ico-gold">👑</div><div><p class="au-feat-title">Chương trình EXP & ưu đãi thành viên</p><p class="au-feat-desc">Mỗi lần đặt phòng tích lũy điểm EXP — lên hạng Đồng, Bạc, Vàng để nhận ưu đãi độc quyền.</p></div></div>
      </div>
    </div>
    <div class="au-support-strip au-reveal au-d1">
      <div>
        <div class="au-support-lbl">Cần hỗ trợ?</div>
        <div class="au-support-msg">Đội ngũ chúng tôi luôn sẵn sàng 8:00 – 22:00 mỗi ngày 🎯</div>
      </div>
      <a href="MainController?action=createSupportRequest" class="au-support-link">🎧 &nbsp;Liên hệ hỗ trợ</a>
    </div>
  </div>
</section>

<!-- ===== MISSION CARDS ===== -->
<section class="mission-section">
  <div class="mission-inner">
    <div class="au-reveal au-d1">
      <div class="section-eyebrow"><i class="fa-solid fa-bullseye"></i> SỨ MỆNH</div>
      <h2 class="section-title">Chúng tôi cam kết điều gì?</h2>
      <p class="section-sub">Ba giá trị cốt lõi định hình mọi quyết định và sản phẩm của Au-Delà.</p>
    </div>
    <div class="mission-grid">
      <div class="mission-card au-reveal au-d2">
        <div class="mission-ico navy">🌟</div>
        <h3>Trải nghiệm xuất sắc</h3>
        <p>Từng chi tiết nhỏ trong hành trình của bạn đều được chúng tôi chăm chút — từ giao diện tìm kiếm đến trang xác nhận đặt phòng.</p>
      </div>
      <div class="mission-card au-reveal au-d3">
        <div class="mission-ico gold">🤝</div>
        <h3>Minh bạch & tin cậy</h3>
        <p>Không phí ẩn, không điều khoản khó hiểu. Mọi giao dịch đều rõ ràng và được bảo vệ bởi hệ thống thanh toán an toàn.</p>
      </div>
      <div class="mission-card au-reveal au-d4">
        <div class="mission-ico blue">🚀</div>
        <h3>Luôn cải tiến</h3>
        <p>Au-Delà không ngừng lắng nghe phản hồi và nâng cấp nền tảng để mang lại trải nghiệm ngày càng tốt hơn cho mỗi khách hàng.</p>
      </div>
    </div>
  </div>
</section>

<!-- ===== FOOTER ===== -->
<div class="about-footer">
  <p>© 2025 Au-Delà Booking · <i class="fa-regular fa-envelope" style="color:rgba(255,255,255,0.5);margin-right:4px;"></i><span onclick="copyEmail()" style="color:rgba(255,255,255,0.6);cursor:pointer;position:relative;" title="Click để copy" id="emailSpan">audelabooking@gmail.com</span> · <a href="MainController?action=createSupportRequest">Liên hệ</a></p>

  <div class="au-authors">
    <div class="au-authors-label">✦ Được tạo ra bởi</div>
    <div class="au-authors-row">

      <a href="https://www.facebook.com/phanhoangthong.1508" target="_blank" class="au-author-card">
        <div class="au-author-avatar">T</div>
        <div class="au-author-info">
          <div class="au-author-name">Phan Hoàng Thông</div>
          <div class="au-author-role">Developer &amp; Designer</div>
        </div>
        <div class="au-author-fb">
          <svg width="16" height="16" viewBox="0 0 24 24" fill="white"><path d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.47h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.47h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z"/></svg>
        </div>
        <div class="au-author-shine"></div>
      </a>

      <div class="au-authors-divider">×</div>

      <a href="https://www.facebook.com/thanh.hoanq.2025/" target="_blank" class="au-author-card">
        <div class="au-author-avatar" style="background:linear-gradient(135deg,#1a6fde,#003580);">H</div>
        <div class="au-author-info">
          <div class="au-author-name">Huỳnh Kha Thanh Hoàng</div>
          <div class="au-author-role">Developer &amp; Designer</div>
        </div>
        <div class="au-author-fb">
          <svg width="16" height="16" viewBox="0 0 24 24" fill="white"><path d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.47h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.47h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z"/></svg>
        </div>
        <div class="au-author-shine"></div>
      </a>

    </div>
  </div>
</div>

<style>
.au-authors { margin-top: 28px; }
.au-authors-label { font-size: 11px; color: rgba(255,255,255,0.3); font-weight: 700; letter-spacing: 2px; text-transform: uppercase; margin-bottom: 16px; }
.au-authors-row { display: flex; align-items: center; justify-content: center; gap: 16px; flex-wrap: wrap; }
.au-authors-divider { color: rgba(255,255,255,0.2); font-size: 20px; font-weight: 300; }
.au-author-card {
  display: flex; align-items: center; gap: 12px;
  background: rgba(255,255,255,0.06); border: 1px solid rgba(255,255,255,0.12);
  border-radius: 16px; padding: 12px 18px 12px 14px;
  text-decoration: none; position: relative; overflow: hidden;
  transition: transform 0.3s cubic-bezier(.34,1.56,.64,1), border-color 0.3s, background 0.3s, box-shadow 0.3s;
}
.au-author-card:hover {
  transform: translateY(-5px) scale(1.03);
  border-color: rgba(255,198,46,0.5);
  background: rgba(255,255,255,0.1);
  box-shadow: 0 12px 32px rgba(0,0,0,0.3), 0 0 0 1px rgba(255,198,46,0.2);
}
.au-author-card:active { transform: translateY(-2px) scale(1.01); }
.au-author-shine {
  position: absolute; inset: 0;
  background: linear-gradient(105deg, transparent 30%, rgba(255,255,255,0.12) 50%, transparent 70%);
  transform: translateX(-100%); transition: transform 0s; pointer-events: none;
}
.au-author-card:hover .au-author-shine { transform: translateX(100%); transition: transform 0.5s ease; }
.au-author-avatar {
  width: 44px; height: 44px; border-radius: 12px;
  background: linear-gradient(135deg,#ffc62e,#ff8c00);
  display: flex; align-items: center; justify-content: center;
  font-size: 18px; font-weight: 900; color: #001e50; flex-shrink: 0; transition: transform 0.3s;
}
.au-author-card:hover .au-author-avatar { transform: rotate(-6deg) scale(1.1); }
.au-author-name { font-size: 14px; font-weight: 800; color: #fff; white-space: nowrap; transition: color 0.2s; }
.au-author-card:hover .au-author-name { color: #ffc62e; }
.au-author-role { font-size: 11px; color: rgba(255,255,255,0.45); font-weight: 600; margin-top: 2px; }
.au-author-fb {
  width: 30px; height: 30px; border-radius: 8px; background: #1877f2;
  display: flex; align-items: center; justify-content: center;
  margin-left: 6px; flex-shrink: 0; transition: transform 0.3s, box-shadow 0.3s;
}
.au-author-card:hover .au-author-fb { transform: scale(1.15); box-shadow: 0 4px 12px rgba(24,119,242,0.5); }
</style>

<script>
// Floating dots
(function(){
  var c=document.getElementById('auDotsContainer');
  for(var i=0;i<18;i++){
    var d=document.createElement('div'); d.className='au-dot';
    var s=Math.random()*20+6;
    d.style.width=s+'px'; d.style.height=s+'px';
    d.style.left=Math.random()*100+'%'; d.style.top=Math.random()*100+'%';
    d.style.animationDuration=(Math.random()*6+5)+'s';
    d.style.animationDelay=(Math.random()*4)+'s';
    c.appendChild(d);
  }
})();

// Scroll reveal
(function(){
  var els=document.querySelectorAll('.au-reveal,.au-reveal-right,.au-reveal-left');
  var obs=new IntersectionObserver(function(entries){
    entries.forEach(function(e){ if(e.isIntersecting) e.target.classList.add('au-visible'); });
  },{threshold:0.15});
  els.forEach(function(el){obs.observe(el);});
})();

// Counter animation
function auAnimCount(elId, target, suffix){
  var el=document.getElementById(elId); suffix=suffix||'';
  var start=0, dur=1800, step=16, inc=target/(dur/step);
  var t=setInterval(function(){
    start=Math.min(start+inc,target);
    var val=Math.round(start);
    el.textContent=val>=1000?Math.round(val/1000)+'k+':val+suffix;
    if(start>=target) clearInterval(t);
  },step);
}
var auCountDone=false;
var auCountObs=new IntersectionObserver(function(entries){
  entries.forEach(function(e){
    if(e.isIntersecting&&!auCountDone){
      auCountDone=true;
      auAnimCount('auCnt1',78);
      auAnimCount('auCnt2',58);
      auAnimCount('auCnt3',1,' tháng');
      auAnimCount('auCnt4',50000);
      auCountObs.disconnect();
    }
  });
},{threshold:0.3});
var auTrigger=document.getElementById('auCnt1');
if(auTrigger) auCountObs.observe(auTrigger);

// Navbar + dropdowns
window.addEventListener('scroll',function(){
  document.getElementById('mainNavbar').classList.toggle('scrolled',window.scrollY>20);
});
function toggleAccountDropdown(e){
  e.stopPropagation();
  var dd=document.getElementById('accountDropdown'),btn=document.getElementById('accountBtn');
  var open=dd.classList.toggle('show'); btn.classList.toggle('open',open);
}
function toggleUserDropdown(e){
  e.stopPropagation();
  var dd=document.getElementById('userDropdown'),btn=document.getElementById('userBtn');
  if(!dd||!btn) return;
  var open=dd.classList.toggle('show'); btn.classList.toggle('open',open);
}
window.addEventListener('click',function(e){
  if(!e.target.closest('#accountWrapper')){var dd=document.getElementById('accountDropdown'),btn=document.getElementById('accountBtn');if(dd)dd.classList.remove('show');if(btn)btn.classList.remove('open');}
  if(!e.target.closest('#userWrapper')){var dd=document.getElementById('userDropdown'),btn=document.getElementById('userBtn');if(dd)dd.classList.remove('show');if(btn)btn.classList.remove('open');}
});
</script>
</body>
</html>
