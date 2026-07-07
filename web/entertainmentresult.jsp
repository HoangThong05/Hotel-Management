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
<title>Kết quả tìm kiếm - ${destination}</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<style>
body { font-family: 'Nunito', sans-serif; background: #f5f7fa; }
.nav-account-wrapper { position:relative; }
.btn-user { display:flex; align-items:center; gap:9px; font-family:'Nunito',sans-serif; font-size:15px; font-weight:700; color:white; border:1.5px solid rgba(255,255,255,0.45); border-radius:30px; padding:6px 14px 6px 8px; background:rgba(255,255,255,0.1); cursor:pointer; text-decoration:none; white-space:nowrap; transition:background 0.2s,border-color 0.2s,transform 0.2s; }
.btn-user:hover { background:rgba(255,255,255,0.2); border-color:rgba(255,255,255,0.8); color:white; transform:translateY(-1px); }
.btn-user .avatar { width:30px; height:30px; border-radius:50%; background:linear-gradient(135deg,#febb02,#ff8c00); display:flex; align-items:center; justify-content:center; font-size:13px; font-weight:800; color:#003580; flex-shrink:0; }
.btn-user .chevron { font-size:11px; margin-left:2px; transition:transform 0.2s; }
.btn-user.open .chevron { transform:rotate(180deg); }
.btn-account { display:flex; align-items:center; gap:8px; font-family:'Nunito',sans-serif; font-size:15px; font-weight:700; color:white; border:1.5px solid rgba(255,255,255,0.5); border-radius:10px; padding:7px 16px; background:transparent; cursor:pointer; text-decoration:none; white-space:nowrap; transition:background 0.2s,border-color 0.2s,transform 0.2s; }
.btn-account:hover { background:rgba(255,255,255,0.15); border-color:white; color:white; transform:translateY(-1px); }
.btn-account .chevron { font-size:11px; transition:transform 0.2s; margin-left:2px; }
.btn-account.open .chevron { transform:rotate(180deg); }
.user-dropdown, .account-dropdown { position:absolute; top:calc(100% + 10px); right:0; min-width:220px; background:white; border-radius:14px; box-shadow:0 20px 50px rgba(0,0,0,0.18); border:1px solid #eee; overflow:hidden; z-index:10000; opacity:0; transform:translateY(-10px) scale(0.97); transform-origin:top right; transition:opacity 0.22s,transform 0.22s; pointer-events:none; }
.user-dropdown.show, .account-dropdown.show { opacity:1; transform:translateY(0) scale(1); pointer-events:auto; }
.user-dropdown-header { padding:14px 16px; display:flex; align-items:center; gap:12px; border-bottom:1px solid #f0f0f0; background:#fafafa; }
.user-dropdown-header .avatar-lg { width:40px; height:40px; border-radius:50%; background:linear-gradient(135deg,#febb02,#ff8c00); display:flex; align-items:center; justify-content:center; font-size:16px; font-weight:800; color:#003580; flex-shrink:0; }
.user-dropdown-header .user-info .name { font-size:15px; font-weight:800; color:#111; }
.user-dropdown-header .user-info .email { font-size:12px; color:#888; }
.user-dropdown-menu { padding:6px 0; }
.user-dropdown-item { display:flex; align-items:center; gap:12px; padding:10px 16px; font-size:14px; font-weight:600; color:#333; text-decoration:none; transition:background 0.15s; }
.user-dropdown-item:hover { background:#f5f8ff; color:#1a6fde; }
.user-dropdown-item i { width:18px; text-align:center; font-size:15px; color:#1a6fde; }
.user-dropdown-item.danger { color:#e53935; }
.user-dropdown-item.danger i { color:#e53935; }
.user-dropdown-item.danger:hover { background:#fff5f5; }
.user-dropdown-divider { height:1px; background:#f0f0f0; margin:4px 0; }
.acc-dropdown-header { padding:16px 18px 10px; font-size:13px; color:#888; font-weight:600; border-bottom:1px solid #f0f0f0; }
.acc-dropdown-header strong { display:block; font-size:15px; color:#222; margin-bottom:2px; }
.acc-btn-register { display:block; margin:12px 14px 6px; background:#1a6fde; color:white; font-weight:700; font-size:14px; text-align:center; padding:10px; border-radius:9px; text-decoration:none; }
.acc-btn-register:hover { background:#155dc0; color:white; }
.acc-btn-login { display:block; margin:0 14px 12px; background:white; color:#1a6fde; font-weight:700; font-size:14px; text-align:center; padding:9px; border-radius:9px; text-decoration:none; border:1.5px solid #1a6fde; }
.acc-btn-login:hover { background:#f0f5ff; }

/* Rank badge in dropdown */
.dropdown-rank-badge{display:inline-flex;align-items:center;gap:5px;font-size:11px;font-weight:800;padding:3px 10px;border-radius:100px;margin-top:5px;}
.drb-bronze{background:linear-gradient(135deg,#cd7f32,#e8a96a);color:white;}
.drb-silver{background:linear-gradient(135deg,#757575,#bdbdbd);color:white;}
.drb-gold{background:linear-gradient(135deg,#f5a800,#ffc62e);color:#3d2000;box-shadow:0 2px 8px rgba(255,198,46,0.4);}

/* ===== NAVBAR ===== */
.navbar-custom { background:rgba(0,30,80,0.35); backdrop-filter:blur(16px); -webkit-backdrop-filter:blur(16px); border-bottom:1px solid rgba(255,255,255,0.12); position:fixed; top:0; width:100%; z-index:9999; transition:background 0.3s ease; padding-top:4px; padding-bottom:4px; overflow:visible; }
.navbar-custom.scrolled { background:rgba(0,30,80,0.85); }
.navbar-brand { padding:0; line-height:1; display:flex; align-items:center; overflow:visible; }
.navbar-logo { height:56px; width:auto; overflow:visible; transition:transform 0.35s cubic-bezier(.34,1.56,.64,1), filter 0.35s ease; }
.navbar-brand:hover .navbar-logo { transform:scale(1.18); filter:brightness(1.5) drop-shadow(0 0 10px rgba(142,224,255,0.9)) drop-shadow(0 0 22px rgba(255,198,46,0.6)); }
.navbar-dark .navbar-nav .nav-link { font-family:'Nunito',sans-serif; color:rgba(255,255,255,0.85); font-size:18px; font-weight:700; margin-right:6px; padding:8px 20px; border-radius:8px; letter-spacing:0.4px; position:relative; align-self:center; transition:color 0.2s,background 0.2s,transform 0.2s; }
.navbar-dark .navbar-nav .nav-link::after { content:''; position:absolute; bottom:2px; left:50%; transform:translateX(-50%) scaleX(0); width:60%; height:2px; background:#ffc107; border-radius:2px; transition:transform 0.25s; }
.navbar-dark .navbar-nav .nav-link:hover { color:#fff; background:rgba(255,255,255,0.12); transform:translateY(-1px); }
.navbar-dark .navbar-nav .nav-link:hover::after { transform:translateX(-50%) scaleX(1); }
.navbar-dark .navbar-nav .nav-link.active { color:#fff; background:rgba(255,255,255,0.15); }
.navbar-dark .navbar-nav .nav-link.active::after { transform:translateX(-50%) scaleX(1); }
.page-header { background:linear-gradient(135deg,#001e50 0%,#003580 60%,#1a6fde 100%); padding:90px 0 30px; }
.page-header h2 { color:white; font-size:26px; font-weight:800; margin:0; }
.page-header h2 span { color:#febb02; }
.page-header .result-count-txt { color:rgba(255,255,255,0.7); font-size:14px; margin-top:4px; }
.main-layout { display:flex; gap:24px; padding:28px 0 48px; align-items:flex-start; }
.sidebar { width:280px; min-width:280px; flex-shrink:0; }
.sidebar-search-box { background:white; border-radius:14px; padding:18px; box-shadow:0 2px 12px rgba(0,0,0,0.07); margin-bottom:18px; }
.sidebar-search-title { font-size:13px; font-weight:800; color:#555; text-transform:uppercase; letter-spacing:0.6px; margin-bottom:12px; }
.sidebar-input-wrap { display:flex; align-items:center; background:#f5f7fa; border-radius:10px; padding:0 14px; height:46px; gap:10px; position:relative; border:1.5px solid #e8e8e8; transition:border-color 0.2s; }
.sidebar-input-wrap:focus-within { border-color:#1a6fde; background:white; }
.sidebar-input-wrap i { color:#aaa; font-size:15px; flex-shrink:0; }
.sidebar-input-wrap input { border:none; outline:none; background:transparent; width:100%; font-size:14px; font-weight:500; font-family:'Nunito',sans-serif; }
.sidebar-dropdown { position:absolute; top:58px; left:0; width:560px; background:white; border-radius:16px; box-shadow:0 16px 50px rgba(0,0,0,0.18); border:1px solid #eee; padding:18px; z-index:9999; opacity:0; pointer-events:none; transform:translateY(-8px); display:none; }
.sidebar-dropdown.show { display:block; pointer-events:auto; animation:sdFadeIn 0.2s ease forwards; }
.sidebar-dropdown.hide { display:block; animation:sdFadeOut 0.18s ease forwards; pointer-events:none; }
@keyframes sdFadeIn  { from{opacity:0;transform:translateY(-8px)} to{opacity:1;transform:translateY(0)} }
@keyframes sdFadeOut { from{opacity:1;transform:translateY(0)} to{opacity:0;transform:translateY(-8px)} }
.sd-dest-header { display:flex; align-items:center; gap:10px; padding:10px 12px; border-radius:10px; cursor:pointer; background:#f0f5ff; margin-bottom:10px; transition:background 0.15s; }
.sd-dest-header:hover { background:#e0ecff; }
.sd-dest-icon { width:30px; height:30px; border-radius:8px; background:#1a6fde; display:flex; align-items:center; justify-content:center; color:white; font-size:13px; flex-shrink:0; }
.sd-dest-label { font-size:14px; font-weight:800; color:#1a6fde; }
.sd-dest-count { font-size:12px; color:#666; font-weight:600; }
.sd-list-title { font-size:11px; font-weight:800; color:#999; text-transform:uppercase; letter-spacing:0.6px; margin-bottom:6px; padding:0 4px; }
.sd-list-item { display:flex; align-items:center; gap:10px; padding:9px 10px; border-radius:9px; cursor:pointer; transition:background 0.12s; }
.sd-list-item:hover { background:#f5f7ff; }
.sd-list-name { flex:1; font-size:13px; font-weight:700; color:#222; white-space:nowrap; overflow:hidden; text-overflow:ellipsis; }
.sd-section-title { font-size:11px; font-weight:800; color:#999; text-transform:uppercase; letter-spacing:0.6px; margin-bottom:8px; }
.sd-pills { display:flex; flex-wrap:wrap; gap:7px; margin-bottom:14px; }
.sd-pill { display:inline-flex; align-items:center; gap:5px; border:1px solid #ddd; border-radius:20px; padding:4px 12px; font-size:13px; font-weight:600; color:#333; cursor:pointer; background:white; transition:background 0.15s,border-color 0.15s; }
.sd-pill:hover { background:#fff3cd; border-color:#febb02; }
.sd-pill i { font-size:11px; color:#aaa; }
.sd-hot-grid { display:grid; grid-template-columns:1fr 1fr 1fr; gap:8px; }
.sd-hot-item { display:flex; align-items:center; gap:10px; padding:8px; border-radius:9px; cursor:pointer; transition:background 0.15s; }
.sd-hot-item:hover { background:#f7f7f7; }
.sd-hot-item img { width:52px; height:52px; border-radius:8px; object-fit:cover; flex-shrink:0; }
.sd-hot-name { font-size:12px; font-weight:700; color:#222; line-height:1.3; display:-webkit-box; -webkit-line-clamp:2; -webkit-box-orient:vertical; overflow:hidden; }
.sd-divider { border:none; border-top:1px solid #f0f0f0; margin:10px 0; }
.filter-box { background:white; border-radius:14px; padding:18px; box-shadow:0 2px 12px rgba(0,0,0,0.07); margin-bottom:18px; }
.filter-title { font-size:15px; font-weight:800; color:#111; margin-bottom:14px; display:flex; align-items:center; gap:8px; }
.filter-title i { color:#1a6fde; font-size:16px; }
.filter-section-label { font-size:13px; font-weight:700; color:#555; margin-bottom:10px; text-transform:uppercase; letter-spacing:0.5px; }
.star-item { display:flex; align-items:center; gap:10px; padding:8px 0; cursor:pointer; border-radius:8px; transition:background 0.15s; }
.star-item:hover { background:#fafafa; padding-left:4px; }
.star-item input { width:17px; height:17px; cursor:pointer; accent-color:#1a6fde; flex-shrink:0; }
.star-item label { cursor:pointer; display:flex; align-items:center; gap:7px; font-size:14px; font-weight:600; color:#333; margin:0; }
.price-range-label { display:flex; justify-content:space-between; margin-bottom:6px; }
input[type=range] { width:100%; accent-color:#1a6fde; }
.btn-reset-filter { width:100%; margin-top:8px; background:white; color:#888; border:1px solid #ddd; border-radius:10px; padding:9px; font-weight:600; font-size:14px; cursor:pointer; font-family:'Nunito',sans-serif; transition:background 0.2s; }
.btn-reset-filter:hover { background:#f5f5f5; }
.result-area { flex:1; min-width:0; }
.kw-tag { display:inline-flex; align-items:center; gap:8px; background:#e8f0fe; color:#1a6fde; border-radius:20px; padding:5px 14px; font-size:14px; font-weight:700; margin-bottom:18px; }
.kw-tag button { background:none; border:none; color:#1a6fde; font-size:16px; cursor:pointer; padding:0; line-height:1; }
.result-card { background:white; border-radius:16px; overflow:hidden; box-shadow:0 2px 12px rgba(0,0,0,0.07); margin-bottom:16px; display:flex; cursor:pointer; min-height:200px; transition:box-shadow 0.2s,transform 0.2s; }
.result-card:hover { box-shadow:0 8px 28px rgba(0,0,0,0.13); transform:translateY(-2px); }
.result-card .card-thumb { width:260px; min-width:260px; flex-shrink:0; background-size:cover; background-position:center; background-repeat:no-repeat; position:relative; overflow:hidden; border-radius:12px 0 0 12px; min-height:200px; }
.discount-badge { position:absolute; top:0; left:0; padding:6px 14px 6px 10px; font-size:12px; font-weight:800; color:#fff; letter-spacing:0.4px; border-radius:0 0 14px 0; display:flex; align-items:center; gap:5px; box-shadow:0 2px 8px rgba(0,0,0,0.22); z-index:2; }
.discount-sale  { background:linear-gradient(135deg,#e53935,#ff6b35); }
.discount-free  { background:linear-gradient(135deg,#00897b,#26c6da); }
.discount-combo { background:linear-gradient(135deg,#f59e0b,#e65100); }
.result-card .card-body { padding:20px 22px; flex:1; display:flex; flex-direction:column; justify-content:space-between; }
.card-name { font-size:17px; font-weight:800; color:#003580; margin-bottom:9px; }
.rating-box { background:#2ecc71; color:white; font-weight:800; padding:3px 8px; border-radius:6px; font-size:13px; }
.rating-label { color:#2ecc71; font-weight:700; font-size:14px; margin-left:6px; }
.rating-meta { color:#888; font-size:13px; margin-left:4px; }
.feature-item { color:#555; font-size:14px; margin-bottom:5px; }
.feature-item i { color:#2ecc71; margin-right:7px; font-size:13px; }
.card-footer-area { display:flex; align-items:flex-end; justify-content:space-between; margin-top:12px; }
.price-from { color:#888; font-size:13px; margin-bottom:2px; }
.price-original { font-size:14px; font-weight:600; color:#aaa; text-decoration:line-through; margin-bottom:1px; }
.price-val { color:#ff6600; font-size:22px; font-weight:800; }
.btn-book { background:#febb02; border:none; border-radius:10px; padding:11px 22px; font-weight:800; font-size:15px; cursor:pointer; font-family:'Nunito',sans-serif; white-space:nowrap; transition:background 0.2s,transform 0.15s; }
.btn-book:hover { background:#f5a800; transform:translateY(-1px); }

/* ✅ EXP CHIP */
.exp-chip{display:inline-flex;align-items:center;gap:5px;background:linear-gradient(135deg,#fffbea,#fff3c0);border:1.5px solid #fde68a;border-radius:100px;padding:3px 10px;font-size:12px;font-weight:800;color:#b8860b;margin-top:5px;white-space:nowrap;}
.exp-chip i{color:#f5a800;font-size:10px;}

.combo-desc-bar { display:inline-flex; align-items:stretch; border-radius:10px; overflow:hidden; margin-top:10px; border:1.5px solid #f59e0b; max-width:100%; }
.combo-desc-label { background:linear-gradient(135deg,#f59e0b,#e65100); color:white; font-size:12px; font-weight:900; padding:7px 12px; display:flex; align-items:center; gap:5px; white-space:nowrap; letter-spacing:0.5px; flex-shrink:0; }
.combo-desc-text { background:#fffbeb; color:#92400e; font-size:13px; font-weight:700; padding:7px 12px; display:flex; align-items:center; line-height:1.4; }
.sort-bar-wrap { background:white; border-radius:12px; padding:12px 18px; box-shadow:0 2px 10px rgba(0,0,0,0.07); margin-bottom:16px; display:flex; align-items:center; gap:10px; flex-wrap:wrap; }
.sort-label { font-size:13px; font-weight:700; color:#555; white-space:nowrap; margin-right:4px; }
.sort-btn { border:1.5px solid #e0e0e0; background:white; border-radius:20px; padding:6px 16px; font-size:13px; font-weight:700; cursor:pointer; font-family:'Nunito',sans-serif; color:#555; transition:all 0.15s; white-space:nowrap; }
.sort-btn:hover { border-color:#1a6fde; color:#1a6fde; background:#f0f5ff; }
.sort-btn.active { border-color:#1a6fde; background:#1a6fde; color:white; }
.empty-state { text-align:center; padding:60px 0; }
.empty-state i { font-size:55px; color:#ddd; display:block; margin-bottom:18px; }
.empty-state h5 { font-size:19px; font-weight:700; color:#555; }
.empty-state p { color:#999; }
.pagination-bar { display:flex; align-items:center; justify-content:center; gap:8px; margin-top:32px; padding-bottom:8px; }
.pg-btn { width:40px; height:40px; border-radius:10px; border:1.5px solid #e0e6f0; background:white; font-size:14px; font-weight:700; color:#555; cursor:pointer; transition:all 0.18s; display:flex; align-items:center; justify-content:center; }
.pg-btn:hover { border-color:#1a6fde; color:#1a6fde; background:#f0f5ff; }
.pg-btn.active { background:#1a6fde; color:white; border-color:#1a6fde; }
.pg-btn.disabled { opacity:0.35; pointer-events:none; }
.pg-info { font-size:13px; color:#888; font-weight:600; margin:0 6px; }
</style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark navbar-custom" id="mainNavbar">
    <div class="container">
        <a class="navbar-brand" href="MainController?action=home">
            <svg class="navbar-logo" height="56" viewBox="-14 -4 340 92" xmlns="http://www.w3.org/2000/svg">
                <defs>
                    <linearGradient id="sg" x1="0%" y1="0%" x2="100%" y2="100%">
                        <stop offset="0%" stop-color="#64c8ff"/><stop offset="100%" stop-color="#1a5fa8"/>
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
            <a class="nav-link" href="MainController?action=home">Khách sạn</a>
            <a class="nav-link active" href="MainController?action=entertainment">Vé vui chơi</a>
            <a class="nav-link" href="customer_support.jsp">Hỗ trợ khách hàng</a>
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
                                        int _de=0;
                                        if(session.getAttribute("user")!=null) _de=((model.UserDTO)session.getAttribute("user")).getExpPoints();
                                        String _dc=_de>=4000?"drb-gold":_de>=2500?"drb-silver":"drb-bronze";
                                        String _dl=_de>=4000?"Vương miện Vàng":_de>=2500?"Vương miện Bạc":_de>=1000?"Vương miện Đồng":"Thành viên";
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

<div class="page-header">
    <div class="container">
        <div style="font-size:13px;color:rgba(255,255,255,0.6);margin-bottom:6px;">
            <a href="MainController?action=entertainment" style="color:#febb02;text-decoration:none;">Trang chủ</a>
            <span style="margin:0 7px;">/</span><span>Tìm kiếm</span>
        </div>
        <h2>Kết quả tìm kiếm "<span>${destination}</span>"</h2>
        <div class="result-count-txt">
            <c:choose>
                <c:when test="${empty entertainmentList}">Không tìm thấy kết quả nào</c:when>
                <c:otherwise>Tìm thấy ${fn:length(entertainmentList)} kết quả</c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<div class="container">
    <div class="main-layout">

        <!-- SIDEBAR -->
        <div class="sidebar">
            <div class="sidebar-search-box" style="position:relative;">
                <div class="sidebar-search-title"><i class="fa-solid fa-magnifying-glass me-2" style="color:#1a6fde"></i>Tìm kiếm</div>
                <form action="MainController" method="get" id="sideSearchForm">
                    <input type="hidden" name="action" value="entertainment">
                    <div class="sidebar-input-wrap" style="position:relative;">
                        <i class="fa-solid fa-location-dot" style="color:#1a6fde"></i>
                        <input type="text" id="sideInput" name="destination" value="${destination}"
                               placeholder="Bạn muốn đi đâu?" autocomplete="off"
                               onfocus="showSideDropdown()" oninput="filterSide(this.value)">
                    </div>
                    <button type="submit" style="width:100%;margin-top:10px;height:42px;background:#febb02;border:none;border-radius:10px;font-weight:800;font-size:14px;cursor:pointer;font-family:'Nunito',sans-serif;"
                            onmouseover="this.style.background='#f5a800'" onmouseout="this.style.background='#febb02'">
                        <i class="fa-solid fa-magnifying-glass me-1"></i> Tìm
                    </button>
                </form>
                <div class="sidebar-dropdown" id="sideDropdown">
                    <div id="sdDefaultPanel">
                        <div class="sd-section-title"><i class="fa-solid fa-fire me-1" style="color:#ff6b35"></i> Địa điểm phổ biến</div>
                        <div class="sd-pills" id="sidePopularPills">
                            <span class="sd-pill" onclick="sideSearch('Hồ Chí Minh')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Hồ Chí Minh</span>
                            <span class="sd-pill" onclick="sideSearch('Hà Nội')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Hà Nội</span>
                            <span class="sd-pill" onclick="sideSearch('Đà Nẵng')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Đà Nẵng</span>
                            <span class="sd-pill" onclick="sideSearch('Nha Trang')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Nha Trang</span>
                            <span class="sd-pill" onclick="sideSearch('Phú Quốc')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Phú Quốc</span>
                        </div>
                        <hr class="sd-divider">
                        <div class="sd-section-title"><i class="fa-solid fa-bolt me-1" style="color:#febb02"></i> Vé bán chạy nhất</div>
                        <div class="sd-hot-grid" id="sideHotGrid">
                            <c:forEach var="e" items="${allEntertainmentList}" end="5">
                                <div class="sd-hot-item" onclick="goToDetail(${e.entertainmentID})">
                                    <img src="${pageContext.request.contextPath}/images/EntertainmentImages/${e.imageUrl}" onerror="this.src='https://via.placeholder.com/52'">
                                    <div class="sd-hot-name">${e.name}</div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                    <div id="sdSearchPanel" style="display:none;">
                        <div id="sdSearchHeader" class="sd-section-title" style="margin-bottom:12px;"></div>
                        <div id="sdSearchResults"></div>
                    </div>
                </div>
            </div>

            <div class="filter-box">
                <div class="filter-title"><i class="fa-solid fa-sliders"></i> Bộ lọc</div>
                <div class="filter-section-label"><i class="fa-solid fa-tags me-1" style="color:#1a6fde"></i> Loại hình</div>
                <div id="typeFilters">
                    <div class="star-item"><input type="checkbox" id="type1" value="cong-vien" onchange="applyFilters()"><label for="type1"><i class="fa-solid fa-star" style="color:#ff6b35;width:18px"></i> Công viên giải trí</label></div>
                    <div class="star-item"><input type="checkbox" id="type2" value="spa-suoi" onchange="applyFilters()"><label for="type2"><i class="fa-solid fa-hot-tub-person" style="color:#00a8cc;width:18px"></i> Spa & Suối nước nóng</label></div>
                    <div class="star-item"><input type="checkbox" id="type3" value="cap-treo" onchange="applyFilters()"><label for="type3"><i class="fa-solid fa-cable-car" style="color:#8b5cf6;width:18px"></i> Cáp treo & Ngắm cảnh</label></div>
                    <div class="star-item"><input type="checkbox" id="type4" value="bien-dao" onchange="applyFilters()"><label for="type4"><i class="fa-solid fa-umbrella-beach" style="color:#0ea5e9;width:18px"></i> Biển & Đảo</label></div>
                    <div class="star-item"><input type="checkbox" id="type5" value="van-hoa" onchange="applyFilters()"><label for="type5"><i class="fa-solid fa-torii-gate" style="color:#f59e0b;width:18px"></i> Văn hóa & Di tích</label></div>
                </div>
                <hr style="border-color:#f0f0f0;margin:14px 0">
                <div class="filter-section-label"><i class="fa-solid fa-fire me-1" style="color:#ff6b35"></i> Mức độ phổ biến</div>
                <div id="popularFilters">
                    <div class="star-item"><input type="radio" name="popular" id="pop0" value="0" onchange="applyFilters()" checked><label for="pop0">Tất cả</label></div>
                    <div class="star-item"><input type="radio" name="popular" id="pop3" value="10000" onchange="applyFilters()"><label for="pop3"><span style="background:#ff4d4f;color:white;font-size:11px;font-weight:800;padding:2px 8px;border-radius:10px;margin-right:6px;">🔥 HOT</span>10.000+ đã đặt</label></div>
                    <div class="star-item"><input type="radio" name="popular" id="pop2" value="5000" onchange="applyFilters()"><label for="pop2"><span style="background:#febb02;color:#003580;font-size:11px;font-weight:800;padding:2px 8px;border-radius:10px;margin-right:6px;">⭐ PHỔ BIẾN</span>5.000+ đã đặt</label></div>
                    <div class="star-item"><input type="radio" name="popular" id="pop1" value="1000" onchange="applyFilters()"><label for="pop1"><span style="background:#e8f0fe;color:#1a6fde;font-size:11px;font-weight:800;padding:2px 8px;border-radius:10px;margin-right:6px;">✨ MỚI NỔI</span>1.000+ đã đặt</label></div>
                </div>
                <hr style="border-color:#f0f0f0;margin:14px 0">
                <div class="filter-section-label"><i class="fa-solid fa-percent me-1" style="color:#e53935"></i> Khuyến mãi</div>
                <div id="saleFilters">
                    <div class="star-item"><input type="checkbox" id="sale1" value="sale" onchange="applyFilters()"><label for="sale1"><span style="background:#fff0f0;color:#e53935;font-size:12px;font-weight:800;padding:2px 10px;border-radius:10px;border:1px solid #ffd0d0;margin-right:6px;">SALE</span>Đang giảm giá</label></div>
                    <div class="star-item"><input type="checkbox" id="sale2" value="freeship" onchange="applyFilters()"><label for="sale2"><span style="background:#f0fff4;color:#2ecc71;font-size:12px;font-weight:800;padding:2px 8px;border-radius:10px;border:1px solid #b2f5d0;margin-right:6px;">FREE</span>Xuất vé miễn phí</label></div>
                    <div class="star-item"><input type="checkbox" id="sale3" value="combo" onchange="applyFilters()"><label for="sale3"><span style="background:#fff8e1;color:#f59e0b;font-size:12px;font-weight:800;padding:2px 8px;border-radius:10px;border:1px solid #fde68a;margin-right:6px;">COMBO</span>Giá combo tiết kiệm</label></div>
                </div>
                <hr style="border-color:#f0f0f0;margin:14px 0">
                <div class="filter-section-label"><i class="fa-solid fa-tag me-1" style="color:#1a6fde"></i> Mức giá</div>
                <div class="price-range-label">
                    <span style="font-size:13px;color:#888">0 đ</span>
                    <span id="maxPriceLabel" style="font-size:13px;color:#888">2.000.000 đ</span>
                </div>
                <input type="range" id="priceRange" min="0" max="2000000" step="50000" value="2000000" oninput="updatePriceLabel(this.value);applyFilters()">
                <div style="font-size:13px;color:#1a6fde;font-weight:700;margin-top:4px;">Tối đa: <span id="priceDisplay">2.000.000 đ</span></div>
                <button class="btn-reset-filter" onclick="resetFilters()"><i class="fa-solid fa-rotate-left me-1"></i> Xóa bộ lọc</button>
            </div>
        </div>

        <!-- RESULT AREA -->
        <div class="result-area">
            <span class="kw-tag" style="margin-bottom:12px;display:inline-flex;">
                <i class="fa-solid fa-location-dot"></i> ${destination}
                <button onclick="window.location.href='MainController?action=entertainment&destination=&submitted=1'" title="Xóa">&times;</button>
            </span>

            <div class="sort-bar-wrap">
                <span class="sort-label"><i class="fa-solid fa-arrow-up-wide-short me-1"></i> Sắp xếp theo:</span>
                <button class="sort-btn active" onclick="sortCards('booked','desc')" id="sort-booked-desc">🔥 Phổ biến nhất</button>
                <button class="sort-btn" onclick="sortCards('price','asc')"  id="sort-price-asc">💰 Giá thấp → cao</button>
                <button class="sort-btn" onclick="sortCards('price','desc')" id="sort-price-desc">💰 Giá cao → thấp</button>
                <button class="sort-btn" onclick="sortCards('name','asc')"  id="sort-name-asc">A → Z</button>
                <button class="sort-btn" onclick="sortCards('name','desc')" id="sort-name-desc">Z → A</button>
            </div>

            <div id="resultList">
                <c:choose>
                    <c:when test="${empty entertainmentList}">
                        <div class="empty-state">
                            <i class="fa-solid fa-magnifying-glass"></i>
                            <h5>Không tìm thấy vé vui chơi nào</h5>
                            <p>Thử tìm kiếm với từ khóa khác như "Nha Trang", "Đà Nẵng"...</p>
                            <a href="MainController?action=entertainment" class="btn mt-3" style="background:#febb02;font-weight:700;padding:10px 28px;border-radius:10px;">Xem tất cả vé</a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="e" items="${entertainmentList}">
                            <div class="result-card"
                                 data-rating="${e.rating}"
                                 data-price="${e.price}"
                                 data-booked="${e.bookedCount}"
                                 data-name="${fn:toLowerCase(e.name)}"
                                 data-desc="${fn:toLowerCase(e.description)}"
                                 data-discount="${fn:toLowerCase(e.discountType)}"
                                 onclick="window.location.href='MainController?action=entertainmentDetail&id=${e.entertainmentID}'">
                                <div class="card-thumb" style="background-image:url('${pageContext.request.contextPath}/images/EntertainmentImages/${e.imageUrl}');">
                                    <c:if test="${not empty e.discountType}">
                                        <div class="discount-badge discount-${fn:toLowerCase(e.discountType)}">
                                            <c:choose>
                                                <c:when test="${e.discountType == 'SALE'}"><i class="fa-solid fa-bolt"></i> SALE<c:if test="${e.discountPercent > 0}"> -${e.discountPercent}%</c:if></c:when>
                                                <c:when test="${e.discountType == 'FREE'}"><i class="fa-solid fa-ticket"></i> FREE VÉ</c:when>
                                                <c:when test="${e.discountType == 'COMBO'}"><i class="fa-solid fa-layer-group"></i> COMBO</c:when>
                                            </c:choose>
                                        </div>
                                    </c:if>
                                </div>
                                <div class="card-body">
                                    <div>
                                        <div class="card-name">${e.name}</div>
                                        <div class="mb-2">
                                            <span class="rating-box">${e.rating}</span>
                                            <span class="rating-label">Xuất sắc</span>
                                            <span class="rating-meta">|
                                                <c:choose><c:when test="${e.reviewCount >= 1000}"><fmt:formatNumber value="${e.reviewCount/1000}" maxFractionDigits="1"/>k+</c:when><c:otherwise>${e.reviewCount}</c:otherwise></c:choose>
                                                đánh giá |
                                                <c:choose><c:when test="${e.bookedCount >= 1000}"><fmt:formatNumber value="${e.bookedCount/1000}" maxFractionDigits="1"/>k+</c:when><c:otherwise>${e.bookedCount}</c:otherwise></c:choose>
                                                đã đặt
                                            </span>
                                        </div>
                                        <div class="feature-item"><i class="fa-solid fa-circle-check"></i> ${e.description}</div>
                                        <div class="feature-item"><i class="fa-solid fa-circle-check"></i> ${e.feature1}</div>
                                        <div class="feature-item"><i class="fa-solid fa-circle-check"></i> ${e.feature2}</div>
                                        <c:if test="${e.discountType == 'COMBO' and not empty e.comboDescription}">
                                            <div class="combo-desc-bar">
                                                <div class="combo-desc-label"><i class="fa-solid fa-layer-group"></i> COMBO</div>
                                                <div class="combo-desc-text">${e.comboDescription}</div>
                                            </div>
                                        </c:if>
                                    </div>
                                    <div class="card-footer-area">
                                        <div>
                                            <div class="price-from">Giá chỉ từ</div>
                                            <c:if test="${not empty e.discountType and e.discountPercent > 0}">
                                                <div class="price-original">
                                                    <fmt:formatNumber value="${e.price * 100 / (100 - e.discountPercent)}" type="number" maxFractionDigits="0" groupingUsed="true"/> đ
                                                </div>
                                            </c:if>
                                            <div class="price-val">
                                                <fmt:formatNumber value="${e.price}" type="number" groupingUsed="true"/> đ
                                            </div>
                                            <%-- ✅ EXP chip --%>
                                            <div class="exp-chip">
                                                <i class="fa-solid fa-crown"></i>
                                               Nhận
                            <span style="color:#ff6b00; font-size:13px;">
                                +<fmt:formatNumber value="${e.price / 10000}" maxFractionDigits="0"/> điểm EXP
                            </span>
                            khi đặt vé này
                                            </div>
                                        </div>
                                        <button class="btn-book" onclick="event.stopPropagation();window.location.href='MainController?action=entertainmentDetail&id=${e.entertainmentID}'">
                                            Đặt vé ngay
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>

            <div id="noFilterResult" style="display:none;" class="empty-state">
                <i class="fa-solid fa-filter-circle-xmark"></i>
                <h5>Không có kết quả phù hợp</h5>
                <p>Thử thay đổi bộ lọc của bạn</p>
            </div>
            <div class="pagination-bar" id="paginationBar"></div>
        </div>
    </div>
</div>

<script>
window.addEventListener("scroll", function() {
    document.getElementById("mainNavbar").classList.toggle("scrolled", window.scrollY > 20);
});
window.addEventListener("DOMContentLoaded", function() {
    applyFilters();
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get("sortBy") === "booked") sortCards("booked", "desc");
});
function toggleUserDropdown(e) { e.stopPropagation(); const dd=document.getElementById("userDropdown"),btn=document.getElementById("userBtn"); if(!dd||!btn)return; const isOpen=dd.classList.toggle("show"); btn.classList.toggle("open",isOpen); }
function toggleAccountDropdown(e) { e.stopPropagation(); const dd=document.getElementById("accountDropdown"),btn=document.getElementById("accountBtn"); const isOpen=dd.classList.toggle("show"); btn.classList.toggle("open",isOpen); }
window.addEventListener("click", function(e) {
    if (!e.target.closest('#userWrapper')) { const dd=document.getElementById("userDropdown"),btn=document.getElementById("userBtn"); if(dd)dd.classList.remove("show"); if(btn)btn.classList.remove("open"); }
    if (!e.target.closest('#accountWrapper')) { const dd=document.getElementById("accountDropdown"),btn=document.getElementById("accountBtn"); if(dd)dd.classList.remove("show"); if(btn)btn.classList.remove("open"); }
    if (!e.target.closest('.sidebar-search-box')) closeSideDropdown();
});

const CTX = "${pageContext.request.contextPath}";
const ALL_TICKETS = [
    <c:forEach var="e" items="${allEntertainmentList}" varStatus="st">
    { id:${e.entertainmentID}, name:"${fn:escapeXml(e.name)}", address:"${fn:escapeXml(e.address)}", price:${e.price}, img:"${e.imageUrl}", discount:"${empty e.discountType ? '' : e.discountType}", discountPct:${empty e.discountPercent ? 0 : e.discountPercent} }<c:if test="${!st.last}">,</c:if>
    </c:forEach>
];
function closeSideDropdown() { const dd=document.getElementById("sideDropdown"); if(!dd.classList.contains("show"))return; dd.classList.remove("show");dd.classList.add("hide"); setTimeout(function(){dd.classList.remove("hide");dd.style.display="";},180); }
function showSideDropdown() { const input=document.querySelector(".sidebar-input-wrap"),dd=document.getElementById("sideDropdown"),boxRect=document.querySelector(".sidebar-search-box").getBoundingClientRect(),rect=input.getBoundingClientRect(); dd.style.top=(rect.bottom-boxRect.top+8)+"px"; dd.style.display=""; document.getElementById("sdDefaultPanel").style.display="block"; document.getElementById("sdSearchPanel").style.display="none"; dd.classList.remove("hide");dd.classList.add("show"); }
function sideSearch(name) { document.getElementById("sideInput").value=name; closeSideDropdown(); document.getElementById("sideSearchForm").submit(); }
function goToDetail(id) { window.location.href="MainController?action=entertainmentDetail&id="+id; }
function filterSide(val) {
    const dd=document.getElementById("sideDropdown"),q=val.trim();
    if(!dd.classList.contains("show")){dd.classList.remove("hide");dd.style.display="block";dd.classList.add("show");}
    if(!q){document.getElementById("sdDefaultPanel").style.display="block";document.getElementById("sdSearchPanel").style.display="none";return;}
    document.getElementById("sdDefaultPanel").style.display="none"; document.getElementById("sdSearchPanel").style.display="block";
    function normalize(str){return(str||'').toLowerCase().replace(/đ/g,'d').normalize('NFD').replace(/[\u0300-\u036f]/g,'');}
    const qn=normalize(q),addrM=ALL_TICKETS.filter(t=>normalize(t.address).includes(qn)),nameM=ALL_TICKETS.filter(t=>normalize(t.name).includes(qn)),fin=addrM.length>0?addrM:nameM;
    var hdr=document.getElementById("sdSearchHeader"),res=document.getElementById("sdSearchResults");
    if(fin.length===0){hdr.innerHTML='';res.innerHTML='<div style="text-align:center;padding:24px;color:#aaa;font-size:13px;"><i class="fa-solid fa-face-frown me-2"></i>Không tìm thấy địa điểm</div>';return;}
    var lbl=q.charAt(0).toUpperCase()+q.slice(1);
    hdr.innerHTML='<div class="sd-dest-header" onclick="sideSearch(\''+q+'\')"><span class="sd-dest-icon"><i class="fa-solid fa-location-dot"></i></span><span class="sd-dest-label">'+lbl+'</span><span class="sd-dest-count">'+fin.length+' hoạt động</span><i class="fa-solid fa-chevron-right" style="color:#ccc;font-size:11px;margin-left:auto"></i></div><div class="sd-list-title"><i class="fa-solid fa-ticket me-1"></i> Hoạt động tại '+lbl+'</div>';
    res.innerHTML=fin.map(t=>'<div class="sd-list-item" onclick="goToDetail('+t.id+')"><i class="fa-solid fa-umbrella-beach" style="color:#1a6fde;width:16px;flex-shrink:0"></i><span class="sd-list-name">'+t.name+'</span></div>').join("");
}
const TYPE_KEYWORDS={'cong-vien':['công viên','vinwonders','sun world','vui chơi','giải trí'],'spa-suoi':['spa','suối','nước nóng','khoáng'],'cap-treo':['cáp treo','bà nà','fansipan','núi','ngắm cảnh'],'bien-dao':['biển','đảo','phú quốc','snorkeling'],'van-hoa':['văn hóa','di tích','đền','chùa','bảo tàng']};
function isSale(c){return c.dataset.discount==='sale';} function isFreeShip(c){return c.dataset.discount==='free';} function isCombo(c){return c.dataset.discount==='combo';}
function cardMatchType(card,types){if(types.length===0)return true;const txt=(card.dataset.name||'')+' '+(card.dataset.desc||'');return types.some(t=>TYPE_KEYWORDS[t].some(kw=>txt.includes(kw)));}
function updatePriceLabel(val){const fmt=new Intl.NumberFormat('vi-VN').format(val);document.getElementById("maxPriceLabel").innerText=fmt+" đ";document.getElementById("priceDisplay").innerText=fmt+" đ";}
const PAGE_SIZE=15; let currentPage=1,filteredCards=[];
function getFilteredCards(){const ct=[...document.querySelectorAll("#typeFilters input:checked")].map(cb=>cb.value),pm=parseInt(document.querySelector('input[name="popular"]:checked')?.value||0),wS=document.getElementById("sale1").checked,wF=document.getElementById("sale2").checked,wC=document.getElementById("sale3").checked,aS=wS||wF||wC,mp=parseFloat(document.getElementById("priceRange").value);return[...document.querySelectorAll(".result-card")].filter(card=>{const b=parseInt(card.dataset.booked||0),p=parseFloat(card.dataset.price||0);return cardMatchType(card,ct)&&b>=pm&&(!aS||(wS&&isSale(card))||(wF&&isFreeShip(card))||(wC&&isCombo(card)))&&p<=mp;});}
function renderPage(page){currentPage=page;document.querySelectorAll(".result-card").forEach(c=>c.style.display="none");filteredCards.slice((page-1)*PAGE_SIZE,page*PAGE_SIZE).forEach(c=>c.style.display="flex");document.getElementById("noFilterResult").style.display=filteredCards.length===0?"block":"none";renderPagination();}
function renderPagination(){var bar=document.getElementById("paginationBar"),tp=Math.ceil(filteredCards.length/PAGE_SIZE);if(tp<=1){bar.innerHTML="";return;}var html='<button class="pg-btn'+(currentPage==1?" disabled":"")+'" onclick="renderPage('+(currentPage-1)+')"><i class="fa-solid fa-chevron-left" style="font-size:12px;"></i></button>';for(var i=1;i<=tp;i++){if(i==1||i==tp||(i>=currentPage-2&&i<=currentPage+2))html+='<button class="pg-btn'+(i==currentPage?" active":"")+'" onclick="renderPage('+i+')">'+i+'</button>';else if(i==currentPage-3||i==currentPage+3)html+='<span class="pg-info">...</span>';}html+='<button class="pg-btn'+(currentPage==tp?" disabled":"")+'" onclick="renderPage('+(currentPage+1)+')"><i class="fa-solid fa-chevron-right" style="font-size:12px;"></i></button><span class="pg-info">'+filteredCards.length+' kết quả</span>';bar.innerHTML=html;}
function applyFilters(){filteredCards=getFilteredCards();renderPage(1);}
function resetFilters(){document.querySelectorAll("#typeFilters input,#saleFilters input").forEach(cb=>cb.checked=false);document.getElementById("pop0").checked=true;document.getElementById("priceRange").value=2000000;updatePriceLabel(2000000);applyFilters();}
function sortCards(by,dir){document.querySelectorAll(".sort-btn").forEach(b=>b.classList.remove("active"));document.getElementById("sort-"+by+"-"+dir).classList.add("active");const list=document.getElementById("resultList"),cards=[...list.querySelectorAll(".result-card")];cards.sort((a,b)=>{if(by==="price")return dir==="asc"?parseFloat(a.dataset.price||0)-parseFloat(b.dataset.price||0):parseFloat(b.dataset.price||0)-parseFloat(a.dataset.price||0);if(by==="booked")return dir==="asc"?parseInt(a.dataset.booked||0)-parseInt(b.dataset.booked||0):parseInt(b.dataset.booked||0)-parseInt(a.dataset.booked||0);if(by==="name"){const va=(a.dataset.name||"").trim(),vb=(b.dataset.name||"").trim();return dir==="asc"?va.localeCompare(vb,"vi"):vb.localeCompare(va,"vi");}return 0;});cards.forEach(c=>list.appendChild(c));applyFilters();}
</script>
</body>
</html>
