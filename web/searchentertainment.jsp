<%@page contentType="text/html" pageEncoding="UTF-8"%> 
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<fmt:setLocale value="vi_VN"/>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<script src="theme.js"></script>
<title>Vé vui chơi – Au-Delà</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>
body { font-family: 'Nunito', sans-serif; }

@keyframes fadeInUp { from { opacity: 0; transform: translateY(24px); } to { opacity: 1; transform: translateY(0); } }
@keyframes fadeInDown { from { opacity: 0; transform: translateY(-16px); } to { opacity: 1; transform: translateY(0); } }
.anim-hero-title { animation: fadeInDown 0.5s 0.05s ease both; }
.anim-hero-sub   { animation: fadeInUp  0.5s 0.15s ease both; }
.anim-search-box { animation: fadeInUp  0.5s 0.28s ease both; }
.anim-section    { animation: fadeInUp  0.55s ease both; }
.anim-card-1     { animation: fadeInUp  0.45s 0.05s ease both; }
.anim-card-2     { animation: fadeInUp  0.45s 0.13s ease both; }
.anim-card-3     { animation: fadeInUp  0.45s 0.21s ease both; }

/* ===== NAVBAR ===== */
.navbar-custom {
    background: rgba(0, 30, 80, 0.35);
    backdrop-filter: blur(16px); -webkit-backdrop-filter: blur(16px);
    border-bottom: 1px solid rgba(255,255,255,0.12);
    position: fixed; top: 0; width: 100%; z-index: 9999;
    transition: background 0.3s ease;
    padding-top: 4px; padding-bottom: 4px; overflow: visible;
}
.navbar-custom.scrolled { background: rgba(0, 30, 80, 0.85); }
.navbar-brand { padding: 0; line-height: 1; display: flex; align-items: center; overflow: visible; }
.navbar-logo { height: 56px; width: auto; overflow: visible; transition: transform 0.35s cubic-bezier(.34,1.56,.64,1), filter 0.35s ease; }
.navbar-brand:hover .navbar-logo { transform: scale(1.18); filter: brightness(1.5) drop-shadow(0 0 10px rgba(142,224,255,0.9)) drop-shadow(0 0 22px rgba(255,198,46,0.6)); }
.navbar-dark .navbar-nav .nav-link { font-family: 'Nunito', sans-serif; color: rgba(255,255,255,0.85); font-size: 18px; font-weight: 700; margin-right: 6px; padding: 8px 20px; border-radius: 8px; letter-spacing: 0.4px; position: relative; align-self: center; transition: color 0.2s ease, background 0.2s ease, transform 0.2s ease; }
.navbar-dark .navbar-nav .nav-link::after { content: ''; position: absolute; bottom: 2px; left: 50%; transform: translateX(-50%) scaleX(0); width: 60%; height: 2px; background: #ffc107; border-radius: 2px; transition: transform 0.25s ease; }
.navbar-dark .navbar-nav .nav-link:hover { color: #ffffff; background: rgba(255,255,255,0.12); transform: translateY(-1px); }
.navbar-dark .navbar-nav .nav-link:hover::after { transform: translateX(-50%) scaleX(1); }
.navbar-dark .navbar-nav .nav-link.active { color: #ffffff; background: rgba(255,255,255,0.15); font-weight: 700; }
.navbar-dark .navbar-nav .nav-link.active::after { transform: translateX(-50%) scaleX(1); }

/* ===== DROPDOWNS ===== */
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
.hero { min-height: 450px; padding-top: 70px; background: linear-gradient(rgba(0,0,0,.35), rgba(0,0,0,.35)), url('images/backgrounde.jpg') center/cover no-repeat; display: flex; align-items: center; overflow: visible; }
.search-box { background: rgba(255,255,255,0.25); backdrop-filter: blur(10px); border-radius: 15px; padding: 20px; max-width: 900px; overflow: visible; }
.search-row { display: grid; grid-template-columns: 1fr 130px; gap: 10px; align-items: center; overflow: visible; }
.search-input-box { display: flex; background: white; border-radius: 10px; align-items: center; height: 60px; padding: 0 15px; gap: 10px; }
.search-input-box i { color: #666; font-size: 16px; }
.search-input-box input { border: none; outline: none; width: 100%; font-size: 15px; font-weight: 500; background: transparent; }
.search-input-box input::placeholder { color: #aaa; font-weight: 400; }
.search-btn { height: 60px; width: 100%; border: none; border-radius: 10px; background: #febb02; font-weight: bold; font-size: 16px; position: relative; overflow: hidden; transition: background 0.3s ease, transform 0.2s ease, box-shadow 0.3s ease; cursor: pointer; }
.search-btn:hover { background: #f5a800; transform: translateY(-2px); box-shadow: 0 8px 24px rgba(254,187,2,0.5); }
.search-btn:active { transform: translateY(0px) scale(0.97); }

/* ===== ENTERTAINMENT DROPDOWN — position:fixed để đè lên content ===== */
.ent-search-wrapper { position: relative; overflow: visible; z-index: 99999; }
.ent-dropdown {
    position: fixed; background: white; border-radius: 16px;
    box-shadow: 0 24px 48px rgba(0,0,0,0.22); border: 1px solid #eee;
    z-index: 99999; padding: 18px; max-height: 420px;
    overflow-y: auto; overflow-x: hidden;
    scrollbar-width: thin; scrollbar-color: #ddd transparent;
    opacity: 0; transform: translateY(-12px) scaleY(0.95);
    transform-origin: top center; pointer-events: none;
    transition: opacity 0.22s ease, transform 0.22s ease;
}
.ent-dropdown.show { opacity: 1; transform: translateY(0) scaleY(1); pointer-events: auto; }
.ent-section-title { font-size: 12px; font-weight: 700; color: #999; text-transform: uppercase; letter-spacing: 0.6px; margin-bottom: 10px; }
.ent-pills { display: flex; flex-wrap: wrap; gap: 8px; margin-bottom: 16px; }
.ent-pill { display: inline-flex; align-items: center; gap: 6px; border: 1px solid #ddd; border-radius: 20px; padding: 5px 14px; font-size: 14px; font-weight: 600; color: #333; cursor: pointer; background: white; transition: background 0.15s, border-color 0.15s, color 0.15s; }
.ent-pill:hover { background: #fff3cd; border-color: #febb02; color: #333; }
.ent-pill i { font-size: 12px; color: #aaa; }
.ent-hot-grid { display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 8px; }
.ent-hot-item { display: flex; align-items: center; gap: 10px; padding: 8px; border-radius: 10px; cursor: pointer; transition: background 0.15s; }
.ent-hot-item:hover { background: #f7f7f7; }
.ent-hot-item img { width: 52px; height: 52px; border-radius: 8px; object-fit: cover; flex-shrink: 0; }
.ent-hot-name { font-size: 13px; font-weight: 600; color: #222; line-height: 1.3; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
.ent-divider { border: none; border-top: 1px solid #f0f0f0; margin: 12px 0; }
.ent-no-result { padding: 10px 0 4px; font-size: 13px; color: #aaa; font-weight: 600; display: none; }

/* ===== CARDS ===== */
.ent-card { background: white; border-radius: 16px; overflow: hidden; cursor: pointer; box-shadow: 0 2px 12px rgba(0,0,0,0.07); transition: transform 0.28s cubic-bezier(.34,1.56,.64,1), box-shadow 0.28s ease; will-change: transform; }
.ent-card:hover { transform: translateY(-6px); box-shadow: 0 14px 32px rgba(0,0,0,0.14); }
.ent-card img { width: 100%; height: 200px; object-fit: cover; display: block; transition: transform 0.35s ease; }
.ent-card:hover img { transform: scale(1.04); }
.ent-card .img-wrap { overflow: hidden; position: relative; }

.dropdown-rank-badge { display: inline-flex; align-items: center; gap: 5px; font-size: 11px; font-weight: 800; padding: 3px 10px; border-radius: 100px; margin-top: 5px; }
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
                    <linearGradient id="sg" x1="0%" y1="0%" x2="100%" y2="100%"><stop offset="0%" stop-color="#64c8ff"/><stop offset="100%" stop-color="#1a5fa8"/></linearGradient>
                    <filter id="glow" x="-30%" y="-30%" width="160%" height="160%"><feGaussianBlur stdDeviation="1.5" result="blur"/><feMerge><feMergeNode in="blur"/><feMergeNode in="SourceGraphic"/></feMerge></filter>
                </defs>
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
            <a class="nav-link active" href="MainController?action=entertainment">Vé vui chơi</a>
            <a class="nav-link" href="customer_support.jsp">Hỗ trợ</a>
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
        <h1 class="fw-bold anim-hero-title">Nhiều vé vui chơi hấp dẫn</h1>
        <p class="mb-4 anim-hero-sub">Giá tốt - Hỗ trợ nhanh chóng - Uy tín</p>
        <div class="search-box anim-search-box">
            <form action="MainController" method="get" id="entSearchForm">
                <input type="hidden" name="action" value="entertainment">
                <input type="hidden" name="submitted" value="1">
                <div class="search-row">
                    <div class="ent-search-wrapper">
                        <div class="search-input-box">
                            <i class="fa-solid fa-location-dot" style="color:#1a6fde"></i>
                            <input type="text" id="entInput" name="destination"
                                   placeholder="Bạn muốn đi đâu?" value="${destination}"
                                   autocomplete="off" onfocus="showEntDropdown()" oninput="filterEnt(this.value)">
                        </div>
                    </div>
                    <button class="search-btn" type="submit">Tìm</button>
                </div>
            </form>
        </div>
    </div>
</section>

<!-- ===== CONTENT ===== -->
<div style="background:#f7f2eb; padding-bottom: 40px; min-height: 500px;">

<!-- SECTION 1: TRẢI NGHIỆM HOT NHẤT -->
<div class="container anim-section" style="padding-top:48px;">
    <h2 style="font-size:26px;font-weight:800;color:#222;margin-bottom:4px;">Trải nghiệm hot nhất</h2>
    <p style="color:#888;font-size:14px;margin-bottom:24px;">Được đặt nhiều nhất trong tuần</p>
    <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:20px;">
        <c:forEach var="e" items="${hotList}" varStatus="st">
            <c:set var="animIdx" value="${(st.index % 3) + 1}"/>
            <div class="anim-card-${animIdx} ent-card"
                 onclick="window.location.href='MainController?action=entertainmentDetail&id=${e.entertainmentID}'">
                <div class="img-wrap">
                    <img src="${pageContext.request.contextPath}/images/EntertainmentImages/${e.imageUrl}"
                         onerror="this.src='https://via.placeholder.com/400x200?text=No+Image'">
                    <c:if test="${not empty e.discountType}">
                        <span style="position:absolute;top:10px;left:10px;background:#e53935;color:white;font-size:11px;font-weight:700;padding:3px 10px;border-radius:4px;z-index:1;">${e.discountType}</span>
                    </c:if>
                </div>
                <div style="padding:14px 16px 16px;">
                    <h6 style="font-size:15px;font-weight:800;color:#111;margin-bottom:8px;line-height:1.35;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;">${e.name}</h6>
                    <div style="display:flex;align-items:center;gap:6px;margin-bottom:8px;flex-wrap:wrap;">
                        <span style="background:#1a6fde;color:white;font-size:12px;font-weight:800;padding:2px 8px;border-radius:5px;">${e.rating}</span>
                        <span style="font-size:12px;color:#444;font-weight:600;">Xuất sắc</span>
                        <span style="font-size:12px;color:#999;">|
                            <c:choose><c:when test="${e.reviewCount >= 1000}"><fmt:formatNumber value="${e.reviewCount/1000}" maxFractionDigits="1"/>k+</c:when><c:otherwise>${e.reviewCount}</c:otherwise></c:choose>
                            đánh giá |
                            <span style="color:#1a6fde;font-weight:700;">
                                <c:choose><c:when test="${e.bookedCount >= 1000}"><fmt:formatNumber value="${e.bookedCount/1000}" maxFractionDigits="1"/>k+</c:when><c:otherwise>${e.bookedCount}</c:otherwise></c:choose>
                                đã đặt
                            </span>
                        </span>
                    </div>
                    <div style="font-size:12px;color:#33CCCC;margin-bottom:10px;line-height:1.6;">
                        <c:if test="${not empty e.description}"><div>• ${e.description}</div></c:if>
                        <c:if test="${not empty e.feature1}"><div>• ${e.feature1}</div></c:if>
                        <c:if test="${not empty e.feature2}"><div>• ${e.feature2}</div></c:if>
                    </div>
                    <div style="font-size:13px;color:#666;">Giá từ
                        <span style="font-size:16px;font-weight:800;color:#ff6b00;"><fmt:formatNumber value="${e.price}" type="number" groupingUsed="true"/> đ</span>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
    <div style="text-align:center;margin-top:28px;">
        <a href="MainController?action=entertainment&destination=&sortBy=booked"
           style="display:inline-block;padding:11px 36px;border:2px solid #1a6fde;border-radius:30px;color:#1a6fde;font-weight:700;font-size:15px;text-decoration:none;transition:all 0.2s;background:white;"
           onmouseover="this.style.background='#1a6fde';this.style.color='white'"
           onmouseout="this.style.background='white';this.style.color='#1a6fde'">Xem thêm</a>
    </div>
</div>

<!-- SECTION 2: CÔNG VIÊN GIẢI TRÍ -->
<div class="container anim-section" style="padding-top:52px;">
    <h2 style="font-size:26px;font-weight:800;color:#222;margin-bottom:4px;">Công viên giải trí</h2>
    <p style="color:#888;font-size:14px;margin-bottom:24px;">Chơi thỏa thích - Vui phấn khích</p>
    <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:20px;">
        <c:forEach var="e" items="${parkList}" varStatus="st">
            <c:set var="animIdx" value="${(st.index % 3) + 1}"/>
            <div class="anim-card-${animIdx} ent-card"
                 onclick="window.location.href='MainController?action=entertainmentDetail&id=${e.entertainmentID}'">
                <div class="img-wrap">
                    <img src="${pageContext.request.contextPath}/images/EntertainmentImages/${e.imageUrl}"
                         onerror="this.src='https://via.placeholder.com/400x200?text=No+Image'">
                    <c:if test="${not empty e.discountType}">
                        <span style="position:absolute;top:10px;left:10px;background:#e53935;color:white;font-size:11px;font-weight:700;padding:3px 10px;border-radius:4px;z-index:1;">${e.discountType}</span>
                    </c:if>
                </div>
                <div style="padding:14px 16px 16px;">
                    <h6 style="font-size:15px;font-weight:800;color:#111;margin-bottom:8px;line-height:1.35;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;">${e.name}</h6>
                    <div style="display:flex;align-items:center;gap:6px;margin-bottom:8px;flex-wrap:wrap;">
                        <span style="background:#1a6fde;color:white;font-size:12px;font-weight:800;padding:2px 8px;border-radius:5px;">${e.rating}</span>
                        <span style="font-size:12px;color:#444;font-weight:600;">Xuất sắc</span>
                        <span style="font-size:12px;color:#999;">|
                            <c:choose><c:when test="${e.reviewCount >= 1000}"><fmt:formatNumber value="${e.reviewCount/1000}" maxFractionDigits="1"/>k+</c:when><c:otherwise>${e.reviewCount}</c:otherwise></c:choose>
                            đánh giá |
                            <span style="color:#1a6fde;font-weight:700;">
                                <c:choose><c:when test="${e.bookedCount >= 1000}"><fmt:formatNumber value="${e.bookedCount/1000}" maxFractionDigits="1"/>k+</c:when><c:otherwise>${e.bookedCount}</c:otherwise></c:choose>
                                đã đặt
                            </span>
                        </span>
                    </div>
                    <div style="font-size:12px;color:#33CCCC;margin-bottom:10px;line-height:1.6;">
                        <c:if test="${not empty e.description}"><div>• ${e.description}</div></c:if>
                        <c:if test="${not empty e.feature1}"><div>• ${e.feature1}</div></c:if>
                        <c:if test="${not empty e.feature2}"><div>• ${e.feature2}</div></c:if>
                    </div>
                    <div style="font-size:13px;color:#666;">Giá từ
                        <span style="font-size:16px;font-weight:800;color:#ff6b00;"><fmt:formatNumber value="${e.price}" type="number" groupingUsed="true"/> đ</span>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

</div>

<!-- ===== DROPDOWN — position:fixed đè lên tất cả ===== -->
<div class="ent-dropdown" id="entDropdown">
    <div id="popularSection">
        <div class="ent-section-title"><i class="fa-solid fa-fire me-1" style="color:#ff6b35"></i> Địa điểm phổ biến</div>
        <div class="ent-pills" id="popularPills">
            <span class="ent-pill" onclick="selectAndSearch('Hồ Chí Minh')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Hồ Chí Minh</span>
            <span class="ent-pill" onclick="selectAndSearch('Hà Nội')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Hà Nội</span>
            <span class="ent-pill" onclick="selectAndSearch('Đà Nẵng')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Đà Nẵng</span>
            <span class="ent-pill" onclick="selectAndSearch('Nha Trang')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Nha Trang</span>
            <span class="ent-pill" onclick="selectAndSearch('Phú Quốc')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Phú Quốc</span>
        </div>
        <hr class="ent-divider">
    </div>
    <div id="hotSection">
        <div class="ent-section-title" id="hotSectionTitle"><i class="fa-solid fa-bolt me-1" style="color:#febb02"></i> Vé bán chạy nhất</div>
        <div class="ent-hot-grid" id="hotGridDd">
            <c:forEach var="e" items="${entertainmentList}" end="5">
                <div class="ent-hot-item" data-name="${e.name}" onclick="goToDetail(${e.entertainmentID})">
                    <img src="${pageContext.request.contextPath}/images/EntertainmentImages/${e.imageUrl}"
                         onerror="this.src='https://via.placeholder.com/52'">
                    <div class="ent-hot-name">${e.name}</div>
                </div>
            </c:forEach>
        </div>
        <div class="ent-no-result" id="entNoResult">Không tìm thấy kết quả phù hợp</div>
    </div>
    <%-- Data store ẩn — toàn bộ danh sách để filter --%>
    <div id="entDataStore" style="display:none;">
        <c:forEach var="e" items="${entertainmentList}">
            <span class="ent-data"
                  data-name="${e.name}"
                  data-id="${e.entertainmentID}"
                  data-img="${e.imageUrl}"></span>
        </c:forEach>
    </div>
</div>

<script>
window.addEventListener("scroll", function() {
    document.getElementById("mainNavbar").classList.toggle("scrolled", window.scrollY > 20);
    if (document.getElementById("entDropdown").classList.contains("show")) positionDropdown();
});
window.addEventListener("resize", function() {
    if (document.getElementById("entDropdown").classList.contains("show")) positionDropdown();
});

function positionDropdown() {
    var rect = document.querySelector(".ent-search-wrapper").getBoundingClientRect();
    var dropdown = document.getElementById("entDropdown");
    dropdown.style.top   = (rect.bottom + 8) + "px";
    dropdown.style.left  = rect.left + "px";
    dropdown.style.width = rect.width + "px";
}

function showEntDropdown() {
    resetEntDropdown();
    positionDropdown();
    document.getElementById("entDropdown").classList.add("show");
}

function selectAndSearch(name) {
    document.getElementById("entInput").value = name;
    document.getElementById("entDropdown").classList.remove("show");
    document.getElementById("entSearchForm").submit();
}

function goToDetail(id) {
    window.location.href = "MainController?action=entertainmentDetail&id=" + id;
}

function resetEntDropdown() {
    document.getElementById("popularSection").style.display = "";
    document.getElementById("hotSection").style.display = "";
    document.getElementById("hotSectionTitle").innerHTML = '<i class="fa-solid fa-bolt me-1" style="color:#febb02"></i> Vé bán chạy nhất';
    document.querySelectorAll("#hotGridDd .ent-hot-item").forEach(function(i){ i.style.display = "flex"; });
    document.querySelectorAll("#hotGridDd .ent-extra-result").forEach(function(e){ e.remove(); });
    document.querySelectorAll("#popularPills .ent-pill").forEach(function(i){ i.style.display = "inline-flex"; });
    document.getElementById("entNoResult").style.display = "none";
}

function filterEnt(val) {
    positionDropdown();
    document.getElementById("entDropdown").classList.add("show");
    var q = val.trim().toLowerCase();

    if (!q) { resetEntDropdown(); return; }

    // Filter top items trong grid
    var found = 0;
    document.querySelectorAll("#hotGridDd .ent-hot-item:not(.ent-extra-result)").forEach(function(item) {
        var name = (item.dataset.name || item.querySelector(".ent-hot-name").innerText).toLowerCase();
        if (name.includes(q)) { item.style.display = "flex"; found++; }
        else { item.style.display = "none"; }
    });

    // Filter toàn bộ data store, thêm kết quả chưa có
    document.querySelectorAll("#hotGridDd .ent-extra-result").forEach(function(e){ e.remove(); });
    var shownNames = new Set();
    document.querySelectorAll("#hotGridDd .ent-hot-item[style*='flex']").forEach(function(i){
        shownNames.add((i.dataset.name||"").toLowerCase());
    });

    document.querySelectorAll("#entDataStore .ent-data").forEach(function(item) {
        if (item.dataset.name.toLowerCase().includes(q) && !shownNames.has(item.dataset.name.toLowerCase())) {
            var div = document.createElement("div");
            div.className = "ent-hot-item ent-extra-result";
            div.dataset.name = item.dataset.name;
            div.onclick = (function(id){ return function(){ goToDetail(id); }; })(item.dataset.id);
            div.innerHTML = '<img src="images/EntertainmentImages/' + item.dataset.img + '" onerror="this.src=\'https://via.placeholder.com/52\'">' +
                            '<div class="ent-hot-name">' + item.dataset.name + '</div>';
            document.getElementById("hotGridDd").appendChild(div);
            found++;
        }
    });

    // Filter pills
    document.querySelectorAll("#popularPills .ent-pill").forEach(function(pill) {
        pill.style.display = pill.innerText.toLowerCase().includes(q) ? "inline-flex" : "none";
    });

    if (found === 0) {
        document.getElementById("entNoResult").style.display = "block";
        document.getElementById("hotSectionTitle").textContent = "Không tìm thấy";
    } else {
        document.getElementById("entNoResult").style.display = "none";
        document.getElementById("hotSectionTitle").innerHTML = '<i class="fa-solid fa-magnifying-glass me-1" style="color:#1a6fde"></i> Kết quả (' + found + ')';
    }
}

function toggleAccountDropdown(e) {
    e.stopPropagation();
    var dd = document.getElementById("accountDropdown"), btn = document.getElementById("accountBtn");
    var isOpen = dd.classList.toggle("show"); btn.classList.toggle("open", isOpen);
}
function toggleUserDropdown(e) {
    e.stopPropagation();
    var dd = document.getElementById("userDropdown"), btn = document.getElementById("userBtn");
    if (!dd || !btn) return;
    var isOpen = dd.classList.toggle("show"); btn.classList.toggle("open", isOpen);
}
window.addEventListener("click", function(e) {
    if (!e.target.closest(".ent-search-wrapper") && !e.target.closest("#entDropdown"))
        document.getElementById("entDropdown").classList.remove("show");
    if (!e.target.closest('#accountWrapper')) {
        var dd=document.getElementById("accountDropdown"),btn=document.getElementById("accountBtn");
        if(dd)dd.classList.remove("show"); if(btn)btn.classList.remove("open");
    }
    if (!e.target.closest('#userWrapper')) {
        var dd=document.getElementById("userDropdown"),btn=document.getElementById("userBtn");
        if(dd)dd.classList.remove("show"); if(btn)btn.classList.remove("open");
    }
});
</script>
</body>
</html>
