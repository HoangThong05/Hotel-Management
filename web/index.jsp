<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!doctype html>
<html>
<head>
<meta charset="UTF-8">
<title>Au-Delà Booking</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
<script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>
<script src="https://cdn.jsdelivr.net/npm/flatpickr/dist/l10n/vn.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
body { font-family: 'Nunito', sans-serif; }

/* ===== PAGE LOAD ANIMATIONS ===== */
@keyframes fadeInUp {
  from { opacity: 0; transform: translateY(24px); }
  to   { opacity: 1; transform: translateY(0); }
}
@keyframes fadeInDown {
  from { opacity: 0; transform: translateY(-16px); }
  to   { opacity: 1; transform: translateY(0); }
}
.anim-hero-title  { animation: fadeInDown 0.5s 0.05s ease both; }
.anim-hero-sub    { animation: fadeInUp  0.5s 0.15s ease both; }
.anim-search-box  { animation: fadeInUp  0.5s 0.28s ease both; }
.anim-section-hd  { animation: fadeInUp  0.55s 0.05s ease both; }
.anim-dest-block  { animation: fadeInUp  0.55s 0.12s ease both; }

/* ===== NAVBAR ===== */
.navbar-custom {
    background: rgba(0, 30, 80, 0.35);
    backdrop-filter: blur(16px);
    -webkit-backdrop-filter: blur(16px);
    border-bottom: 1px solid rgba(255,255,255,0.12);
    position: fixed; top: 0; width: 100%; z-index: 9999;
    transition: background 0.3s ease;
    padding-top: 4px; padding-bottom: 4px;
    overflow: visible;
}
.navbar-custom.scrolled { background: rgba(0, 30, 80, 0.85); }
.navbar-brand { padding: 0; line-height: 1; display: flex; align-items: center; overflow: visible; }
.navbar-logo { height: 56px; width: auto; overflow: visible; transition: transform 0.35s cubic-bezier(.34,1.56,.64,1), filter 0.35s ease; }
.navbar-brand:hover .navbar-logo {
    transform: scale(1.18);
    filter: brightness(1.5) drop-shadow(0 0 10px rgba(142,224,255,0.9)) drop-shadow(0 0 22px rgba(255,198,46,0.6));
}
.navbar-dark .navbar-nav .nav-link {
    font-family: 'Nunito', sans-serif; color: rgba(255,255,255,0.85);
    font-size: 18px; font-weight: 700; margin-right: 6px;
    padding: 8px 20px; border-radius: 8px; letter-spacing: 0.4px;
    position: relative; align-self: center;
    transition: color 0.2s ease, background 0.2s ease, transform 0.2s ease;
}
.navbar-dark .navbar-nav .nav-link::after {
    content: ''; position: absolute; bottom: 2px; left: 50%;
    transform: translateX(-50%) scaleX(0); width: 60%; height: 2px;
    background: #ffc107; border-radius: 2px; transition: transform 0.25s ease;
}
.navbar-dark .navbar-nav .nav-link:hover { color: #ffffff; background: rgba(255,255,255,0.12); transform: translateY(-1px); }
.navbar-dark .navbar-nav .nav-link:hover::after { transform: translateX(-50%) scaleX(1); }
.navbar-dark .navbar-nav .nav-link.active { color: #ffffff; background: rgba(255,255,255,0.15); font-weight: 700; }
.navbar-dark .navbar-nav .nav-link.active::after { transform: translateX(-50%) scaleX(1); }

/* ===== ACCOUNT DROPDOWN ===== */
.nav-account-wrapper { position: relative; }
.btn-account { display: flex; align-items: center; gap: 8px; font-family: 'Nunito', sans-serif; font-size: 17px; font-weight: 700; color: white; border: 1.5px solid rgba(255,255,255,0.5); border-radius: 10px; padding: 8px 18px; background: transparent; cursor: pointer; transition: background 0.2s ease, border-color 0.2s ease, transform 0.2s ease, box-shadow 0.2s ease; text-decoration: none; white-space: nowrap; }
.btn-account:hover { background: rgba(255,255,255,0.15); border-color: white; color: white; transform: translateY(-1px); box-shadow: 0 4px 15px rgba(255,255,255,0.15); }
.btn-account i { font-size: 19px; }
.btn-account .chevron { font-size: 11px; transition: transform 0.2s ease; margin-left: 2px; }
.btn-account.open .chevron { transform: rotate(180deg); }
.account-dropdown { position: absolute; top: calc(100% + 10px); right: 0; min-width: 220px; background: white; border-radius: 14px; box-shadow: 0 20px 50px rgba(0,0,0,0.18); border: 1px solid #eee; overflow: hidden; z-index: 10000; opacity: 0; transform: translateY(-10px) scale(0.97); transform-origin: top right; transition: opacity 0.22s ease, transform 0.22s ease; pointer-events: none; }
.account-dropdown.show { opacity: 1; transform: translateY(0) scale(1); pointer-events: auto; }
.acc-dropdown-header { padding: 16px 18px 10px; font-size: 13px; color: #888; font-weight: 600; border-bottom: 1px solid #f0f0f0; }
.acc-dropdown-header strong { display: block; font-size: 15px; color: #222; margin-bottom: 2px; }
.acc-btn-register { display: block; margin: 12px 14px 6px; background: #1a6fde; color: white; font-weight: 700; font-size: 14px; text-align: center; padding: 10px; border-radius: 9px; text-decoration: none; transition: background 0.2s ease, transform 0.15s ease; }
.acc-btn-register:hover { background: #155dc0; color: white; transform: translateY(-1px); }
.acc-btn-login { display: block; margin: 0 14px 12px; background: white; color: #1a6fde; font-weight: 700; font-size: 14px; text-align: center; padding: 9px; border-radius: 9px; text-decoration: none; border: 1.5px solid #1a6fde; transition: background 0.2s ease, color 0.2s ease, transform 0.15s ease; }
.acc-btn-login:hover { background: #f0f5ff; transform: translateY(-1px); }

/* ===== USER DROPDOWN ===== */
.btn-user { display: flex; align-items: center; gap: 9px; font-family: 'Nunito', sans-serif; font-size: 17px; font-weight: 700; color: white; border: 1.5px solid rgba(255,255,255,0.45); border-radius: 30px; padding: 7px 16px 7px 10px; background: rgba(255,255,255,0.1); cursor: pointer; transition: background 0.2s ease, border-color 0.2s ease, transform 0.2s ease; text-decoration: none; white-space: nowrap; }
.btn-user:hover { background: rgba(255,255,255,0.2); border-color: rgba(255,255,255,0.8); color: white; transform: translateY(-1px); }
.btn-user .avatar { width: 30px; height: 30px; border-radius: 50%; background: linear-gradient(135deg, #febb02, #ff8c00); display: flex; align-items: center; justify-content: center; font-size: 13px; font-weight: 800; color: #003580; flex-shrink: 0; }
.btn-user .chevron { font-size: 11px; margin-left: 2px; transition: transform 0.2s ease; }
.btn-user.open .chevron { transform: rotate(180deg); }
.user-dropdown { position: absolute; top: calc(100% + 10px); right: 0; min-width: 220px; background: white; border-radius: 14px; box-shadow: 0 20px 50px rgba(0,0,0,0.18); border: 1px solid #eee; overflow: hidden; z-index: 10000; opacity: 0; transform: translateY(-10px) scale(0.97); transform-origin: top right; transition: opacity 0.22s ease, transform 0.22s ease; pointer-events: none; }
.user-dropdown.show { opacity: 1; transform: translateY(0) scale(1); pointer-events: auto; }
.user-dropdown-header { padding: 14px 16px; display: flex; align-items: center; gap: 12px; border-bottom: 1px solid #f0f0f0; background: #fafafa; }
.user-dropdown-header .avatar-lg { width: 40px; height: 40px; border-radius: 50%; background: linear-gradient(135deg, #febb02, #ff8c00); display: flex; align-items: center; justify-content: center; font-size: 16px; font-weight: 800; color: #003580; flex-shrink: 0; }
.user-dropdown-header .user-info .name { font-size: 15px; font-weight: 800; color: #111; line-height: 1.2; }
.user-dropdown-header .user-info .email { font-size: 12px; color: #888; }
.user-dropdown-menu { padding: 6px 0; }
.user-dropdown-item { display: flex; align-items: center; gap: 12px; padding: 10px 16px; font-size: 14px; font-weight: 600; color: #333; text-decoration: none; cursor: pointer; transition: background 0.15s ease, color 0.15s ease; }
.user-dropdown-item:hover { background: #f5f8ff; color: #1a6fde; }
.user-dropdown-item i { width: 18px; text-align: center; font-size: 15px; color: #1a6fde; }
.user-dropdown-item.danger { color: #e53935; }
.user-dropdown-item.danger i { color: #e53935; }
.user-dropdown-item.danger:hover { background: #fff5f5; }
.user-dropdown-divider { height: 1px; background: #f0f0f0; margin: 4px 0; }

/* ===== HERO ===== */
.hero { min-height: 450px; padding-top: 70px; background: linear-gradient(rgba(0,0,0,.35), rgba(0,0,0,.35)), url("https://ik.imagekit.io/tvlk/blog/2025/02/YxzFGZxQ-kinh-nghiem-du-lich-phu-quoc-6.jpg") center/cover no-repeat; display: flex; align-items: center; }
.search-box { background: rgba(255,255,255,0.25); backdrop-filter: blur(10px); border-radius: 15px; padding: 20px; max-width: 900px; }

/* Destination */
.destination-wrapper { position: relative; margin-bottom: 10px; }
.destination-row { display: flex; background: white; border-radius: 10px; align-items: center; padding: 0 15px; gap: 10px; height: 50px; }
.destination-row i { color: #aaa; font-size: 15px; }
.destination-row input { width: 100%; height: 50px; border: none; outline: none; font-size: 15px; background: transparent; }
.destination-dropdown { position: absolute; top: 55px; left: 0; right: 0; background: white; border-radius: 14px; box-shadow: 0 20px 40px rgba(0,0,0,0.18); border: 1px solid #eee; z-index: 2000; overflow: hidden; opacity: 0; transform: translateY(-12px) scaleY(0.95); transform-origin: top center; pointer-events: none; transition: opacity 0.22s ease, transform 0.22s ease; }
.destination-dropdown.show { opacity: 1; transform: translateY(0) scaleY(1); pointer-events: auto; }
.dest-section-title { font-size: 13px; font-weight: 700; color: #555; padding: 12px 16px 6px; text-transform: uppercase; letter-spacing: 0.5px; }
.dest-item { display: flex; align-items: center; gap: 12px; padding: 10px 16px; cursor: pointer; transition: background 0.15s; }
.dest-item:hover { background: #f5f5f5; }
.dest-item img { width: 48px; height: 48px; border-radius: 10px; object-fit: cover; }
.dest-item-name { font-weight: 700; font-size: 16px; color: #222; }
.dest-item-sub { font-size: 15px; color: #888; margin-top: 2px; }
.dest-grid { display: grid; grid-template-columns: 1fr 1fr 1fr; padding: 0 8px 12px; }
.second-row { display: grid; grid-template-columns: 2fr 1fr 120px; gap: 10px; align-items: center; }

/* Date Range */
.date-range { display: flex; background: white; border-radius: 10px; height: 60px; cursor: pointer; align-items: stretch; overflow: hidden; transition: box-shadow 0.2s ease; }
.date-range:hover { box-shadow: 0 0 0 2px #1a6fde44; }
.date-box { display: flex; align-items: center; gap: 10px; padding: 0 16px; flex: 1; min-width: 0; }
.date-label { font-size: 11px; color: #777; white-space: nowrap; }
.date-value { font-size: 15px; font-weight: 700; color: #111; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.calendar-icon { font-size: 18px; color: #1a6fde; flex-shrink: 0; }
.night-badge { display: flex; flex-direction: column; align-items: center; justify-content: center; flex-shrink: 0; padding: 0 10px; min-width: 52px; gap: 2px; background: #EBF3FF; border-left: 1px solid #c5d9f5; border-right: 1px solid #c5d9f5; height: 100%; }
.night-badge i { font-size: 13px; color: #1a73e8; }
.night-badge span { font-size: 11px; font-weight: 800; color: #003580; line-height: 1; }

/* Guest */
.guest-wrapper { position: relative; }
.guest-box { display: flex; background: white; border-radius: 10px; cursor: pointer; border: 1px solid #ddd; height: 60px; color: black; align-items: stretch; transition: box-shadow 0.2s ease; }
.guest-box:hover { box-shadow: 0 0 0 2px #1a6fde44; }
.guest-box .date-box { flex: 1; }
.guest-box .date-box:first-child { border-right: 1px solid #ddd; }
.guest-dropdown { position: absolute; top: 68px; left: 0; width: 260px; background: white; border-radius: 14px; padding: 18px; box-shadow: 0 20px 40px rgba(0,0,0,0.18); border: 1px solid #eee; opacity: 0; transform: translateY(-8px) scale(0.97); transform-origin: top left; transition: opacity 0.22s ease, transform 0.22s ease; pointer-events: none; z-index: 1000; color: black; }
.guest-dropdown.show { opacity: 1; transform: translateY(0) scale(1); pointer-events: auto; }
.guest-row { display: flex; justify-content: space-between; margin: 16px 0; font-size: 16px; color: #333; }
.guest-control { display: flex; gap: 10px; align-items: center; }
.guest-control button { width: 34px; height: 34px; border-radius: 50%; border: 1px solid #ddd; background: white; font-size: 18px; transition: .2s; }
.guest-control button:hover { background: #febb02; border-color: #febb02; color: white; }
.count { width: 25px; text-align: center; font-weight: 600; font-size: 17px; }
.search-btn { height: 60px; border: none; border-radius: 10px; background: #febb02; font-weight: bold; font-size: 16px; position: relative; overflow: hidden; transition: background 0.3s ease, transform 0.2s ease, box-shadow 0.3s ease; cursor: pointer; }
.search-btn::before { content: ''; position: absolute; top: 50%; left: 50%; width: 0; height: 0; background: rgba(255,255,255,0.3); border-radius: 50%; transform: translate(-50%, -50%); transition: width 0.5s ease, height 0.5s ease, opacity 0.5s ease; opacity: 0; }
.search-btn:hover { background: #f5a800; transform: translateY(-2px); box-shadow: 0 8px 24px rgba(254,187,2,0.5); }
.search-btn:hover::before { width: 300px; height: 300px; opacity: 1; }
.search-btn:active { transform: translateY(0px) scale(0.97); box-shadow: 0 2px 8px rgba(254,187,2,0.3); }

/* ===== DESTINATION SECTION ===== */
.dest-section { background: #fff; padding: 48px 0 56px; }
.dest-section-heading { font-size: 28px; font-weight: 900; color: #111; margin-bottom: 4px; }
.dest-section-sub { font-size: 15px; color: #888; margin-bottom: 28px; }
.dest-card { position: relative; border-radius: 16px; overflow: hidden; cursor: pointer; display: block; text-decoration: none; }
.dest-card img { width: 100%; height: 100%; object-fit: cover; display: block; transition: transform 0.4s ease; }
.dest-card:hover img { transform: scale(1.06); }
.dest-overlay { position: absolute; inset: 0; background: linear-gradient(to top, rgba(0,0,0,0.65) 0%, rgba(0,0,0,0.08) 55%, transparent 100%); transition: background 0.3s; }
.dest-card:hover .dest-overlay { background: linear-gradient(to top, rgba(0,0,0,0.78) 0%, rgba(0,0,0,0.2) 60%, transparent 100%); }
.dest-info { position: absolute; bottom: 16px; left: 18px; }
.dest-info-name { color: white; font-weight: 900; text-shadow: 0 2px 8px rgba(0,0,0,0.4); line-height: 1.2; margin-bottom: 3px; }
.dest-info-count { color: rgba(255,255,255,0.88); font-size: 13px; font-weight: 600; text-shadow: 0 1px 4px rgba(0,0,0,0.4); }

/* Rank badge in user dropdown */
.dropdown-rank-badge {
    display: inline-flex; align-items: center; gap: 5px;
    font-size: 11px; font-weight: 800; padding: 3px 10px;
    border-radius: 100px; margin-top: 5px;
}
.drb-bronze { background: linear-gradient(135deg,#cd7f32,#e8a96a); color: white; }
.drb-silver { background: linear-gradient(135deg,#757575,#bdbdbd); color: white; }
.drb-gold   { background: linear-gradient(135deg,#f5a800,#ffc62e); color: #3d2000; box-shadow: 0 2px 8px rgba(255,198,46,0.4); }

</style>
</head>
<body>

<!-- ===== NAVBAR ===== -->
<nav class="navbar navbar-expand-lg navbar-dark navbar-custom" id="mainNavbar">
    <div class="container">
        <a class="navbar-brand" href="MainController?action=home">
            <svg class="navbar-logo" height="56" viewBox="-14 -4 340 92" xmlns="http://www.w3.org/2000/svg">
                <defs>
                    <linearGradient id="sg" x1="0%" y1="0%" x2="100%" y2="100%">
                        <stop offset="0%" stop-color="#64c8ff"/>
                        <stop offset="100%" stop-color="#1a5fa8"/>
                    </linearGradient>
                    <filter id="glow" x="-30%" y="-30%" width="160%" height="160%">
                        <feGaussianBlur stdDeviation="1.5" result="blur"/>
                        <feMerge><feMergeNode in="blur"/><feMergeNode in="SourceGraphic"/></feMerge>
                    </filter>
                </defs>
                <g filter="url(#glow)">
                  <text x="0" y="62" font-family="Georgia,'Times New Roman',serif" font-size="46" font-weight="700" font-style="italic" fill="#8ee0ff" stroke="#8ee0ff" stroke-width="1.5">A</text>
                  <g transform="translate(14,22)">
                    <path d="M0,-7 L2,-2 L0,2.5 L-2,-2 Z" fill="#ffc62e"/>
                    <path d="M-7,0 L-2,-2 L2.5,0 L-2,2 Z" fill="#ffc62e"/>
                    <path d="M7,0 L2,-2 L-2.5,0 L2,2 Z" fill="#ffc62e"/>
                    <path d="M0,7 L2,2 L0,-2.5 L-2,2 Z" fill="#ffc62e"/>
                    <circle cx="0" cy="0" r="1.8" fill="white"/>
                  </g>
                  <text x="36" y="62" font-family="Georgia,'Times New Roman',serif" font-size="46" font-weight="700" font-style="italic" fill="#8ee0ff" stroke="#8ee0ff" stroke-width="1.5" letter-spacing="-1">u</text>
                  <text x="80" y="58" font-family="Georgia,'Times New Roman',serif" font-size="42" font-weight="400" font-style="italic" fill="#aaccee">-</text>
                  <text x="102" y="62" font-family="Georgia,'Times New Roman',serif" font-size="46" font-weight="700" font-style="italic" fill="#ffc62e" letter-spacing="-1">Del&#224;</text>
                </g>
                <text x="18" y="78" font-family="Arial,sans-serif" font-size="10" font-weight="600" fill="#8ee0ff" text-anchor="middle" letter-spacing="2.5">BOOKING</text>
                <text x="200" y="78" font-family="Arial,sans-serif" font-size="10" font-weight="600" fill="#ffc62e" text-anchor="middle" letter-spacing="2">EXPERIENCE</text>
            </svg>
        </a>
        <div class="navbar-nav ms-3 align-items-center">
            <a class="nav-link active" href="MainController?action=home">Khách sạn</a>
            <a class="nav-link" href="MainController?action=entertainment">Vé vui chơi</a>
            <a class="nav-link" href="customer_support.jsp">Hỗ trợ </a>
            <a class="nav-link" href="about_us.jsp">Về chúng tôi</a>
        </div>
        <div class="ms-auto d-flex align-items-center gap-3">
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <div class="nav-account-wrapper" id="userWrapper">
                        <button class="btn-user" id="userBtn" onclick="toggleUserDropdown(event)">
                            <div class="avatar">${fn:substring(sessionScope.user.name, 0, 1)}</div>
                            <span>${sessionScope.user.name}</span>
                            <i class="fa-solid fa-chevron-down chevron"></i>
                        </button>
                        <div class="user-dropdown" id="userDropdown">
                            <div class="user-dropdown-header">
                                <div class="avatar-lg">${fn:substring(sessionScope.user.name, 0, 1)}</div>
                                <div class="user-info">
                                    <div class="name">${sessionScope.user.name}</div>
                                    <div class="email">${sessionScope.user.email}</div>
                                    <%-- Rank badge --%>
                                    <%
                                        int _dropExp = 0;
                                        if (session.getAttribute("user") != null)
                                            _dropExp = ((model.UserDTO)session.getAttribute("user")).getExpPoints();
                                        String _drc = _dropExp >= 25000 ? "drb-gold" : _dropExp >= 15000 ? "drb-silver" : _dropExp >= 5000 ? "drb-bronze" : "drb-bronze";
                                        String _dri = _dropExp >= 25000 ? "Vương miện Vàng" : _dropExp >= 15000 ? "Vương miện Bạc" : _dropExp >= 5000 ? "Vương miện Đồng" : "Thành viên";
                                    %>
                                    <div class="dropdown-rank-badge <%=_drc%>">
                                        <i class="fa-solid fa-crown" style="font-size:10px;"></i> <%=_dri%>
                                    </div>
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
                            <i class="fa-regular fa-user"></i>
                            <span>Tài khoản</span>
                            <i class="fa-solid fa-chevron-down chevron"></i>
                        </button>
                        <div class="account-dropdown" id="accountDropdown">
                            <div class="acc-dropdown-header">
                                <strong>Chào mừng bạn!</strong>
                                Đăng nhập để trải nghiệm tốt hơn
                            </div>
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
<section class="hero">
    <div class="container text-white">
        <%-- ✅ Animation classes --%>
        <h1 class="fw-bold anim-hero-title">Đặt phòng khách sạn nhanh - giá tốt</h1>
        <p class="mb-4 anim-hero-sub">Trải nghiệm những dịch vụ tốt nhất cùng <b>Au-Delà</b></p>
        <div class="search-box anim-search-box">
            <form action="MainController" method="post">
                <input type="hidden" name="action" value="searchHotel">
                <div class="destination-wrapper">
                    <div class="destination-row">
                        <i class="fa-solid fa-location-dot" style="color:#1a6fde"></i>
                        <input type="text" id="destinationInput" name="destination"
                               placeholder="Bạn muốn đi đâu?" required autocomplete="off"
                               onfocus="showDestDropdown()" oninput="filterDest(this.value)">
                    </div>
                    <div class="destination-dropdown" id="destDropdown">
                        <div class="dest-section-title">Địa điểm hot nhất</div>
                        <div class="dest-grid" id="destGrid">
                            <c:forEach var="d" items="${DESTINATION_LIST}" begin="0" end="5">
                                <div class="dest-item" onclick="selectDest('${d.name}')">
                                    <img src="images/destinationimages/${d.imageUrl}" onerror="this.src='https://via.placeholder.com/48'">
                                    <div>
                                        <div class="dest-item-name">${d.name}</div>
                                        <div class="dest-item-sub">${d.hotelCount} khách sạn</div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>
                <div class="second-row">
                    <div class="date-range" id="dateRangeBox">
                        <div class="date-box">
                            <i class="fa-regular fa-calendar calendar-icon"></i>
                            <div>
                                <div class="date-label" id="checkinLabel">Nhận phòng</div>
                                <div class="date-value" id="checkinValue">Chọn ngày</div>
                            </div>
                        </div>
                        <div class="night-badge">
                            <i class="fa-regular fa-moon"></i>
                            <span id="nightCount"></span>
                        </div>
                        <div class="date-box">
                            <i class="fa-regular fa-calendar calendar-icon"></i>
                            <div>
                                <div class="date-label" id="checkoutLabel">Trả phòng</div>
                                <div class="date-value" id="checkoutValue">Chọn ngày</div>
                            </div>
                        </div>
                    </div>
                    <div class="guest-wrapper">
                        <div class="guest-box" onclick="toggleGuest()">
                            <div class="date-box">
                                <i class="fa-solid fa-bed calendar-icon"></i>
                                <div>
                                    <div class="date-label">Phòng</div>
                                    <div class="date-value" id="roomText">1 phòng</div>
                                </div>
                            </div>
                            <div class="date-box">
                                <i class="fa-regular fa-user calendar-icon"></i>
                                <div>
                                    <div class="date-label">Người</div>
                                    <div class="date-value" id="guestText">1 người</div>
                                </div>
                            </div>
                        </div>
                        <div class="guest-dropdown" id="guestDropdown">
                            <div class="guest-row">
                                <span>Phòng</span>
                                <div class="guest-control">
                                    <button type="button" onclick="changeRoom(-1)">−</button>
                                    <span id="roomCount" class="count">1</span>
                                    <button type="button" onclick="changeRoom(1)">+</button>
                                </div>
                            </div>
                            <div class="guest-row">
                                <span>Người</span>
                                <div class="guest-control">
                                    <button type="button" onclick="changeGuest(-1)">−</button>
                                    <span id="guestCount" class="count">1</span>
                                    <button type="button" onclick="changeGuest(1)">+</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    <button class="search-btn">Tìm</button>
                </div>
                <input type="hidden" id="checkIn" name="checkIn">
                <input type="hidden" id="checkOut" name="checkOut">
                <input type="hidden" id="roomsInput" name="rooms" value="1">
                <input type="hidden" id="guestInput" name="capacity" value="1">
            </form>
        </div>
    </div>
</section>

<!-- ===== ĐỊA ĐIỂM HOT NHẤT ===== -->
<div class="dest-section">
    <div class="container">
        <%-- ✅ animation section heading --%>
        <div class="anim-section-hd">
            <div class="dest-section-heading">Điểm đến yêu thích</div>
            <div class="dest-section-sub">Khám phá Việt Nam từ Bắc vào Nam</div>
        </div>

        <c:set var="dList" value="${DESTINATION_LIST}"/>

        <%-- ✅ Wrap cả 2 khối grid vào anim-dest-block --%>
        <div class="anim-dest-block">

        <div style="display:grid; grid-template-columns:1fr 1fr; gap:12px; margin-bottom:12px; align-items:stretch;">
            <div style="display:flex; flex-direction:column; gap:12px;">
                <c:forEach var="d" items="${dList}" begin="1" end="1">
                    <a href="MainController?action=searchHotel&destinationId=${d.destinationID}" class="dest-card" style="flex:1;">
                        <img src="images/destinationimages/${d.imageUrl}" onerror="this.src='https://via.placeholder.com/600x200'">
                        <div class="dest-overlay"></div>
                        <div class="dest-info">
                            <div class="dest-info-name" style="font-size:20px;">${d.name}</div>
                            <div class="dest-info-count">${d.hotelCount} khách sạn</div>
                        </div>
                    </a>
                </c:forEach>
                <div style="display:grid; grid-template-columns:1fr 1fr; gap:12px; flex-shrink:0;">
                    <c:forEach var="d" items="${dList}" begin="2" end="3">
                        <a href="MainController?action=searchHotel&destinationId=${d.destinationID}" class="dest-card" style="height:160px;">
                            <img src="images/destinationimages/${d.imageUrl}" onerror="this.src='https://via.placeholder.com/300x160'">
                            <div class="dest-overlay"></div>
                            <div class="dest-info">
                                <div class="dest-info-name" style="font-size:16px;">${d.name}</div>
                                <div class="dest-info-count">${d.hotelCount} khách sạn</div>
                            </div>
                        </a>
                    </c:forEach>
                </div>
            </div>
            <c:forEach var="d" items="${dList}" begin="0" end="0">
                <a href="MainController?action=searchHotel&destinationId=${d.destinationID}" class="dest-card" style="min-height:400px;">
                    <img src="images/destinationimages/${d.imageUrl}" onerror="this.src='https://via.placeholder.com/600x400'">
                    <div class="dest-overlay"></div>
                    <div class="dest-info">
                        <div class="dest-info-name" style="font-size:24px;">${d.name}</div>
                        <div class="dest-info-count">${d.hotelCount} khách sạn</div>
                    </div>
                </a>
            </c:forEach>
        </div>

        <div style="display:grid; grid-template-columns:1fr 1fr; gap:12px;">
            <c:forEach var="d" items="${dList}" begin="4" end="4">
                <a href="MainController?action=searchHotel&destinationId=${d.destinationID}" class="dest-card" style="min-height:372px;">
                    <img src="images/destinationimages/${d.imageUrl}" onerror="this.src='https://via.placeholder.com/600x372'">
                    <div class="dest-overlay"></div>
                    <div class="dest-info">
                        <div class="dest-info-name" style="font-size:22px;">${d.name}</div>
                        <div class="dest-info-count">${d.hotelCount} khách sạn</div>
                    </div>
                </a>
            </c:forEach>
            <div style="display:flex; flex-direction:column; gap:12px;">
                <c:forEach var="d" items="${dList}" begin="5" end="5">
                    <a href="MainController?action=searchHotel&destinationId=${d.destinationID}" class="dest-card" style="height:200px;">
                        <img src="images/destinationimages/${d.imageUrl}" onerror="this.src='https://via.placeholder.com/600x200'">
                        <div class="dest-overlay"></div>
                        <div class="dest-info">
                            <div class="dest-info-name" style="font-size:20px;">${d.name}</div>
                            <div class="dest-info-count">${d.hotelCount} khách sạn</div>
                        </div>
                    </a>
                </c:forEach>
                <div style="display:grid; grid-template-columns:1fr 1fr; gap:12px;">
                    <c:forEach var="d" items="${dList}" begin="6" end="7">
                        <a href="MainController?action=searchHotel&destinationId=${d.destinationID}" class="dest-card" style="height:160px;">
                            <img src="images/destinationimages/${d.imageUrl}" onerror="this.src='https://via.placeholder.com/300x160'">
                            <div class="dest-overlay"></div>
                            <div class="dest-info">
                                <div class="dest-info-name" style="font-size:16px;">${d.name}</div>
                                <div class="dest-info-count">${d.hotelCount} khách sạn</div>
                            </div>
                        </a>
                    </c:forEach>
                </div>
            </div>
        </div>

        </div><%-- end anim-dest-block --%>
    </div>
</div>

<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<script>
function getDayName(date) {
    let days = ["Chủ nhật","Thứ 2","Thứ 3","Thứ 4","Thứ 5","Thứ 6","Thứ 7"];
    return days[date.getDay()];
}
const datePicker = flatpickr("#dateRangeBox", {
    mode: "range", locale: "vn", dateFormat: "d-m-Y", minDate: "today", showMonths: 2,
    onChange: function(selectedDates) {
        if (selectedDates.length >= 1) {
            let d = selectedDates[0];
            document.getElementById("checkinLabel").innerText = getDayName(d);
            document.getElementById("checkinValue").innerText = flatpickr.formatDate(d, "d-m-Y");
            document.getElementById("checkIn").value = flatpickr.formatDate(d, "Y-m-d");
        }
        if (selectedDates.length === 2) {
            let d2 = selectedDates[1];
            document.getElementById("checkoutLabel").innerText = getDayName(d2);
            document.getElementById("checkoutValue").innerText = flatpickr.formatDate(d2, "d-m-Y");
            document.getElementById("checkOut").value = flatpickr.formatDate(d2, "Y-m-d");
            const nights = Math.round((selectedDates[1] - selectedDates[0]) / (1000*60*60*24));
            document.getElementById("nightCount").innerText = nights + " đêm";
        } else {
            document.getElementById("nightCount").innerText = "";
        }
    }
});

let room = 1, guest = 1;
function toggleGuest() { document.getElementById("guestDropdown").classList.toggle("show"); }
function update() {
    document.getElementById("roomText").innerText = room + " phòng";
    document.getElementById("guestText").innerText = guest + " người";
    document.getElementById("roomsInput").value = room;
    document.getElementById("guestInput").value = guest;
}
function changeRoom(n) { room = Math.max(1, room + n); document.getElementById("roomCount").innerText = room; update(); }
function changeGuest(n) { guest = Math.max(1, guest + n); document.getElementById("guestCount").innerText = guest; update(); }

function toggleAccountDropdown(e) {
    e.stopPropagation();
    const dd = document.getElementById("accountDropdown");
    const btn = document.getElementById("accountBtn");
    const isOpen = dd.classList.toggle("show");
    btn.classList.toggle("open", isOpen);
}
function toggleUserDropdown(e) {
    e.stopPropagation();
    const dd = document.getElementById("userDropdown");
    const btn = document.getElementById("userBtn");
    if (!dd || !btn) return;
    const isOpen = dd.classList.toggle("show");
    btn.classList.toggle("open", isOpen);
}
window.addEventListener("scroll", function() {
    document.getElementById("mainNavbar").classList.toggle("scrolled", window.scrollY > 20);
});
window.addEventListener("click", function(e) {
    if (!e.target.closest('.guest-wrapper')) document.getElementById("guestDropdown").classList.remove("show");
    if (!e.target.closest('.destination-wrapper')) document.getElementById("destDropdown").classList.remove("show");
    if (!e.target.closest('#accountWrapper')) {
        const dd = document.getElementById("accountDropdown");
        const btn = document.getElementById("accountBtn");
        if (dd) dd.classList.remove("show");
        if (btn) btn.classList.remove("open");
    }
    if (!e.target.closest('#userWrapper')) {
        const dd = document.getElementById("userDropdown");
        const btn = document.getElementById("userBtn");
        if (dd) dd.classList.remove("show");
        if (btn) btn.classList.remove("open");
    }
});
function showDestDropdown() { document.getElementById("destDropdown").classList.add("show"); }
function selectDest(name) { document.getElementById("destinationInput").value = name; document.getElementById("destDropdown").classList.remove("show"); }
function filterDest(val) {
    const q = val.toLowerCase();
    document.querySelectorAll(".dest-item").forEach(item => {
        const name = item.querySelector(".dest-item-name").innerText.toLowerCase();
        const city = item.querySelector(".dest-item-sub").innerText.toLowerCase();
        item.style.display = (name.includes(q) || city.includes(q)) ? "flex" : "none";
    });
    document.getElementById("destDropdown").classList.add("show");
}
</script>
</body>
</html>
