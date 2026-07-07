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
<title>Kết quả tìm kiếm khách sạn</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
<script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>
<script src="https://cdn.jsdelivr.net/npm/flatpickr/dist/l10n/vn.js"></script>
<style>
body { font-family: 'Nunito', sans-serif; background: #f5f7fa; }
.navbar-custom { background: rgba(0,30,80,0.35); backdrop-filter: blur(16px); -webkit-backdrop-filter: blur(16px); border-bottom: 1px solid rgba(255,255,255,0.12); position: fixed; top: 0; width: 100%; z-index: 9999; transition: background 0.3s ease; padding-top: 4px; padding-bottom: 4px; overflow: visible; }
.navbar-custom.scrolled { background: rgba(0,30,80,0.85); }
.navbar-brand { padding: 0; line-height: 1; display: flex; align-items: center; overflow: visible; }
.navbar-logo { height: 56px; width: auto; overflow: visible; transition: transform 0.32s cubic-bezier(.34,1.56,.64,1); }
.navbar-brand:hover .navbar-logo { transform: scale(1.07); filter: brightness(1.2); }
.navbar-dark .navbar-nav .nav-link { font-family: 'Nunito', sans-serif; color: rgba(255,255,255,0.85); font-size: 18px; font-weight: 700; margin-right: 6px; padding: 8px 20px; border-radius: 8px; letter-spacing: 0.4px; position: relative; align-self: center; transition: color 0.2s ease, background 0.2s ease, transform 0.2s ease; }
.navbar-dark .navbar-nav .nav-link::after { content: ''; position: absolute; bottom: 2px; left: 50%; transform: translateX(-50%) scaleX(0); width: 60%; height: 2px; background: #ffc107; border-radius: 2px; transition: transform 0.25s ease; }
.navbar-dark .navbar-nav .nav-link:hover { color: #ffffff; background: rgba(255,255,255,0.12); transform: translateY(-1px); }
.navbar-dark .navbar-nav .nav-link:hover::after { transform: translateX(-50%) scaleX(1); }
.navbar-dark .navbar-nav .nav-link.active { color: #ffffff; background: rgba(255,255,255,0.15); font-weight: 700; }
.navbar-dark .navbar-nav .nav-link.active::after { transform: translateX(-50%) scaleX(1); }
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
.page-header { background: linear-gradient(135deg, #001e50 0%, #003580 60%, #1a6fde 100%); padding: 90px 0 30px; }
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
.sd-section-title { font-size:11px; font-weight:800; color:#999; text-transform:uppercase; letter-spacing:0.6px; margin-bottom:8px; }
.sd-pills { display:flex; flex-wrap:wrap; gap:7px; margin-bottom:14px; }
.sd-pill { display:inline-flex; align-items:center; gap:5px; border:1px solid #ddd; border-radius:20px; padding:4px 12px; font-size:13px; font-weight:600; color:#333; cursor:pointer; background:white; transition:background 0.15s,border-color 0.15s; }
.sd-pill:hover { background:#fff3cd; border-color:#febb02; }
.sd-pill i { font-size:11px; color:#aaa; }
.sd-dest-header { display:flex; align-items:center; gap:10px; padding:10px 12px; border-radius:10px; cursor:pointer; background:#f0f5ff; margin-bottom:10px; transition:background 0.15s; }
.sd-dest-header:hover { background:#e0ecff; }
.sd-dest-icon { width:30px; height:30px; border-radius:8px; background:#1a6fde; display:flex; align-items:center; justify-content:center; color:white; font-size:13px; flex-shrink:0; }
.sd-dest-label { font-size:14px; font-weight:800; color:#1a6fde; }
.sd-dest-count { font-size:12px; color:#666; font-weight:600; }
.sd-list-item { display:flex; align-items:center; gap:10px; padding:9px 10px; border-radius:9px; cursor:pointer; transition:background 0.12s; }
.sd-list-item:hover { background:#f5f7ff; }
.sd-list-name { flex:1; font-size:13px; font-weight:700; color:#222; white-space:nowrap; overflow:hidden; text-overflow:ellipsis; }
.sd-list-title { font-size:11px; font-weight:800; color:#999; text-transform:uppercase; letter-spacing:0.6px; margin-bottom:6px; padding:0 4px; }
.filter-box { background:white; border-radius:14px; padding:18px; box-shadow:0 2px 12px rgba(0,0,0,0.07); margin-bottom:18px; }
.filter-title { font-size:15px; font-weight:800; color:#111; margin-bottom:14px; display:flex; align-items:center; gap:8px; }
.filter-title i { color:#1a6fde; font-size:16px; }
.filter-section-label { font-size:13px; font-weight:700; color:#555; margin-bottom:10px; text-transform:uppercase; letter-spacing:0.5px; }
.star-item { display:flex; align-items:center; gap:10px; padding:8px 0; cursor:pointer; border-radius:8px; transition:background 0.15s; }
.star-item:hover { background:#fafafa; padding-left:4px; }
.star-item input { width:17px; height:17px; cursor:pointer; accent-color:#1a6fde; flex-shrink:0; }
.star-item label { cursor:pointer; display:flex; align-items:center; gap:7px; font-size:14px; font-weight:600; color:#333; margin:0; }
.stars { color:#febb02; font-size:13px; }
.price-range-label { display:flex; justify-content:space-between; margin-bottom:6px; }
input[type=range] { width:100%; accent-color:#1a6fde; }
.btn-reset-filter { width:100%; margin-top:8px; background:white; color:#888; border:1px solid #ddd; border-radius:10px; padding:9px; font-weight:600; font-size:14px; cursor:pointer; font-family:'Nunito',sans-serif; transition:background 0.2s; }
.btn-reset-filter:hover { background:#f5f5f5; }
.result-area { flex:1; min-width:0; }
.kw-tag { display:inline-flex; align-items:center; gap:8px; background:#e8f0fe; color:#1a6fde; border-radius:20px; padding:5px 14px; font-size:14px; font-weight:700; margin-bottom:18px; }
.kw-tag button { background:none; border:none; color:#1a6fde; font-size:16px; cursor:pointer; padding:0; line-height:1; }
.sort-bar-wrap { background:white; border-radius:12px; padding:12px 18px; box-shadow:0 2px 10px rgba(0,0,0,0.07); margin-bottom:16px; display:flex; align-items:center; gap:10px; flex-wrap:wrap; }
.sort-label { font-size:13px; font-weight:700; color:#555; white-space:nowrap; margin-right:4px; }
.sort-btn { border:1.5px solid #e0e0e0; background:white; border-radius:20px; padding:6px 16px; font-size:13px; font-weight:700; cursor:pointer; font-family:'Nunito',sans-serif; color:#555; transition:all 0.15s; white-space:nowrap; }
.sort-btn:hover { border-color:#1a6fde; color:#1a6fde; background:#f0f5ff; }
.sort-btn.active { border-color:#1a6fde; background:#1a6fde; color:white; }
.result-card { background:white; border-radius:16px; overflow:hidden; box-shadow:0 2px 12px rgba(0,0,0,0.07); margin-bottom:16px; display:flex; cursor:pointer; min-height:200px; transition:box-shadow 0.2s,transform 0.2s; }
.result-card:hover { box-shadow:0 8px 28px rgba(0,0,0,0.13); transform:translateY(-2px); }
.result-card .card-thumb { width:260px; min-width:260px; flex-shrink:0; background-size:cover; background-position:center; background-repeat:no-repeat; position:relative; overflow:hidden; border-radius:12px 0 0 12px; min-height:200px; }
.result-card .card-body { padding:20px 22px; flex:1; display:flex; flex-direction:column; justify-content:space-between; }
.hotel-stars { color:#febb02; font-size:14px; margin-bottom:6px; }
.hotel-stars span { color:#888; font-size:13px; font-weight:600; margin-left:4px; }
.card-name { font-size:17px; font-weight:800; color:#003580; margin-bottom:6px; }
.card-address { font-size:13px; color:#888; margin-bottom:10px; display:flex; align-items:center; gap:5px; }
.rating-box { background:#2ecc71; color:white; font-weight:800; padding:3px 8px; border-radius:6px; font-size:13px; }
.rating-label { color:#2ecc71; font-weight:700; font-size:14px; margin-left:6px; }
.rating-meta { color:#888; font-size:13px; margin-left:4px; }
.amenity-item { color:#555; font-size:14px; margin-bottom:5px; }
.amenity-item i { color:#1a6fde; margin-right:7px; font-size:13px; }
.card-footer-area { display:flex; align-items:flex-end; justify-content:space-between; margin-top:12px; }
.price-info { text-align:right; }
.price-from { color:#888; font-size:12px; }
.price-nights { color:#888; font-size:12px; margin-top:2px; }
.price-val { color:#ff6600; font-size:22px; font-weight:800; }
.btn-book { background:#febb02; border:none; border-radius:10px; padding:11px 22px; font-weight:800; font-size:15px; cursor:pointer; font-family:'Nunito',sans-serif; white-space:nowrap; transition:background 0.2s,transform 0.15s; }
.btn-book:hover { background:#f5a800; transform:translateY(-1px); }
.promo-badge { position:absolute; top:0; left:0; padding:6px 14px 6px 10px; font-size:12px; font-weight:800; color:#fff; border-radius:0 0 14px 0; display:flex; align-items:center; gap:5px; box-shadow:0 2px 8px rgba(0,0,0,0.22); z-index:2; background:linear-gradient(135deg,#e53935,#ff6b35); }
.empty-state { text-align:center; padding:60px 0; }
.empty-state i { font-size:55px; color:#ddd; display:block; margin-bottom:18px; }
.empty-state h5 { font-size:19px; font-weight:700; color:#555; }
.empty-state p { color:#999; }
/* ===== PAGINATION ===== */
.pagination-bar { display:flex; align-items:center; justify-content:center; gap:8px; margin-top:24px; padding-bottom:8px; }
.pg-btn { width:40px; height:40px; border-radius:10px; border:1.5px solid #e0e6f0; background:white; font-size:14px; font-weight:700; color:#555; cursor:pointer; transition:all 0.18s; display:flex; align-items:center; justify-content:center; }
.pg-btn:hover { border-color:#1a6fde; color:#1a6fde; background:#f0f5ff; }
.pg-btn.active { background:#1a6fde; color:white; border-color:#1a6fde; }
.pg-btn.disabled { opacity:0.35; pointer-events:none; }
.pg-info { font-size:13px; color:#888; font-weight:600; margin:0 6px; }
@keyframes qsSlideDown { from{opacity:0;transform:translateY(-10px)} to{opacity:1;transform:translateY(0)} }
@keyframes qsSlideUp   { from{opacity:1;transform:translateY(0)} to{opacity:0;transform:translateY(-10px)} }
/* Ẩn mũi tên spinner của input number */
input[type=number]::-webkit-inner-spin-button,
input[type=number]::-webkit-outer-spin-button { -webkit-appearance:none; margin:0; }
input[type=number] { -moz-appearance:textfield; }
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
            <a class="nav-link active" href="MainController?action=home">Khách sạn</a>
            <a class="nav-link" href="MainController?action=entertainment">Vé vui chơi</a>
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
            <a href="MainController?action=home" style="color:#febb02;text-decoration:none;">Trang chủ</a>
            <span style="margin:0 7px;">/</span><span>Tìm kiếm khách sạn</span>
        </div>
        <h2>Khách sạn tại "<span>${destination}</span>"</h2>
        <div class="result-count-txt">
            <c:choose>
                <c:when test="${empty hotels}">Không tìm thấy kết quả nào</c:when>
                <c:otherwise>
                    Tìm thấy ${fn:length(hotels)} khách sạn
                    <c:if test="${not empty checkIn}"> · ${checkIn} → ${checkOut} · ${rooms} phòng · ${capacity} người</c:if>
                </c:otherwise>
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
                <form action="MainController" method="post" id="sideSearchForm">
                    <input type="hidden" name="action" value="searchHotel">
                    <div class="sidebar-input-wrap" style="position:relative;">
                        <i class="fa-solid fa-location-dot" style="color:#1a6fde"></i>
                        <input type="text" id="sideInput" name="destination" value="${destination}"
                               placeholder="Bạn muốn đi đâu?" autocomplete="off"
                               onfocus="showSideDropdown()" oninput="filterSide(this.value)">
                    </div>
                    <input type="hidden" name="checkIn" value="${checkIn}">
                    <input type="hidden" name="checkOut" value="${checkOut}">
                    <input type="hidden" name="rooms" value="${rooms}">
                    <input type="hidden" name="capacity" value="${capacity}">
                    <button type="submit" style="width:100%;margin-top:10px;height:42px;background:#febb02;border:none;border-radius:10px;font-weight:800;font-size:14px;cursor:pointer;font-family:'Nunito',sans-serif;"
                            onmouseover="this.style.background='#f5a800'" onmouseout="this.style.background='#febb02'">
                        <i class="fa-solid fa-magnifying-glass me-1"></i> Tìm
                    </button>
                </form>
                <div class="sidebar-dropdown" id="sideDropdown">
                    <div id="sdDefaultPanel">
                        <div class="sd-section-title"><i class="fa-solid fa-fire me-1" style="color:#ff6b35"></i> Địa điểm phổ biến</div>
                        <div class="sd-pills">
                            <span class="sd-pill" onclick="sideSearch('Hồ Chí Minh')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Hồ Chí Minh</span>
                            <span class="sd-pill" onclick="sideSearch('Hà Nội')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Hà Nội</span>
                            <span class="sd-pill" onclick="sideSearch('Đà Nẵng')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Đà Nẵng</span>
                            <span class="sd-pill" onclick="sideSearch('Nha Trang')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Nha Trang</span>
                            <span class="sd-pill" onclick="sideSearch('Phú Quốc')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Phú Quốc</span>
                            <span class="sd-pill" onclick="sideSearch('Đà Lạt')"><i class="fa-solid fa-location-dot" style="color:#1a6fde"></i> Đà Lạt</span>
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
                <div class="filter-section-label"><i class="fa-solid fa-star me-1" style="color:#febb02"></i> Hạng sao</div>
                <div id="starFilters">
                    <div class="star-item"><input type="checkbox" id="star5" value="5" onchange="applyFilters()"><label for="star5"><span class="stars">★★★★★</span><span style="color:#888;font-size:13px;margin-left:4px;">5 sao</span></label></div>
                    <div class="star-item"><input type="checkbox" id="star4" value="4" onchange="applyFilters()"><label for="star4"><span class="stars">★★★★</span><span style="color:#888;font-size:13px;margin-left:4px;">4 sao</span></label></div>
                    <div class="star-item"><input type="checkbox" id="star3" value="3" onchange="applyFilters()"><label for="star3"><span class="stars">★★★</span><span style="color:#888;font-size:13px;margin-left:4px;">3 sao</span></label></div>
                    <div class="star-item"><input type="checkbox" id="star2" value="2" onchange="applyFilters()"><label for="star2"><span class="stars">★★</span><span style="color:#888;font-size:13px;margin-left:4px;">2 sao</span></label></div>
                    <div class="star-item"><input type="checkbox" id="star1" value="1" onchange="applyFilters()"><label for="star1"><span class="stars">★</span><span style="color:#888;font-size:13px;margin-left:4px;">1 sao</span></label></div>
                </div>
                <hr style="border-color:#f0f0f0;margin:14px 0">
                <div class="filter-section-label"><i class="fa-solid fa-wifi me-1" style="color:#1a6fde"></i> Tiện nghi</div>
                <div id="amenityFilters">
                    <div class="star-item"><input type="checkbox" id="am1" value="wifi" onchange="applyFilters()"><label for="am1"><i class="fa-solid fa-wifi" style="color:#1a6fde;width:18px"></i> Wifi miễn phí</label></div>
                    <div class="star-item"><input type="checkbox" id="am2" value="pool" onchange="applyFilters()"><label for="am2"><i class="fa-solid fa-person-swimming" style="color:#0ea5e9;width:18px"></i> Hồ bơi</label></div>
                    <div class="star-item"><input type="checkbox" id="am3" value="parking" onchange="applyFilters()"><label for="am3"><i class="fa-solid fa-square-parking" style="color:#6366f1;width:18px"></i> Bãi đỗ xe</label></div>
                    <div class="star-item"><input type="checkbox" id="am4" value="breakfast" onchange="applyFilters()"><label for="am4"><i class="fa-solid fa-mug-hot" style="color:#f59e0b;width:18px"></i> Bữa sáng</label></div>
                    <div class="star-item"><input type="checkbox" id="am5" value="spa" onchange="applyFilters()"><label for="am5"><i class="fa-solid fa-spa" style="color:#ec4899;width:18px"></i> Spa</label></div>
                </div>
                <hr style="border-color:#f0f0f0;margin:14px 0">
                <div class="filter-section-label"><i class="fa-solid fa-tag me-1" style="color:#1a6fde"></i> Giá / đêm</div>
                <div class="price-range-label">
                    <span style="font-size:13px;color:#888">0 đ</span>
                    <span id="maxPriceLabel" style="font-size:13px;color:#888">5.000.000 đ</span>
                </div>
                <input type="range" id="priceRange" min="0" max="5000000" step="100000" value="5000000" oninput="updatePriceLabel(this.value);applyFilters()">
                <div style="font-size:13px;color:#1a6fde;font-weight:700;margin-top:4px;">Tối đa: <span id="priceDisplay">5.000.000 đ</span></div>
                <button class="btn-reset-filter" onclick="resetFilters()"><i class="fa-solid fa-rotate-left me-1"></i> Xóa bộ lọc</button>
            </div>
        </div>

        <!-- RESULT AREA -->
        <div class="result-area">
            <span class="kw-tag">
                <i class="fa-solid fa-location-dot"></i> ${destination}
                <button onclick="window.location.href='MainController?action=searchHotel&destination=&checkIn=${checkIn}&checkOut=${checkOut}&rooms=${rooms}&capacity=${capacity}'" title="Xóa">&times;</button>
            </span>

            <%-- Form cập nhật ngày / số người - Flatpickr style --%>
            <div id="qsBar" style="background:white;border-radius:16px;overflow:hidden;box-shadow:0 4px 20px rgba(0,0,0,0.09);margin-bottom:18px;">

                <%-- Header --%>
                <div style="background:linear-gradient(135deg,#003580,#1a6fde);padding:11px 18px;display:flex;align-items:center;gap:8px;cursor:pointer;" onclick="toggleQsBar()">
                    <i class="fa-solid fa-sliders" style="color:white;font-size:14px;"></i>
                    <span style="color:white;font-size:13px;font-weight:800;letter-spacing:0.3px;">Cập nhật tìm kiếm</span>
                    <span id="qs-summary" style="color:rgba(255,255,255,0.75);font-size:12px;margin-left:4px;"></span>
                    <i id="qs-chevron" class="fa-solid fa-chevron-down" style="color:white;font-size:11px;margin-left:auto;transition:transform 0.3s;"></i>
                </div>

                <%-- Body --%>
                <div id="qsBody" style="padding:14px 18px;display:flex;align-items:center;gap:12px;flex-wrap:nowrap;border-top:1px solid #f0f4ff;">

                    <%-- Date range flatpickr — chiếm hết phần còn lại --%>
                    <div style="flex:1;min-width:0;">
                        <label style="font-size:10px;font-weight:800;color:#9ca3af;text-transform:uppercase;letter-spacing:0.5px;display:block;margin-bottom:5px;">Ngày nhận → Trả phòng</label>
                        <div id="qs-dateRangeBox"
                             style="display:flex;background:#f8faff;border-radius:11px;border:2px solid #e5e7eb;cursor:pointer;overflow:hidden;height:46px;transition:border-color 0.2s,box-shadow 0.2s;"
                             onmouseover="this.style.borderColor='#1a6fde';this.style.boxShadow='0 0 0 3px rgba(26,111,222,0.1)'"
                             onmouseout="this.style.borderColor='#e5e7eb';this.style.boxShadow='none'">
                            <div style="display:flex;align-items:center;gap:8px;padding:0 14px;flex:1;border-right:1px solid #e5e7eb;">
                                <i class="fa-regular fa-calendar" style="color:#1a6fde;font-size:14px;flex-shrink:0;"></i>
                                <div style="min-width:0;">
                                    <div style="font-size:9px;color:#aaa;font-weight:700;text-transform:uppercase;line-height:1;">Nhận phòng</div>
                                    <div id="qs-checkinDisplay" style="font-size:13px;font-weight:700;color:#1a1a2e;white-space:nowrap;">Chọn ngày</div>
                                </div>
                            </div>
                            <div style="display:flex;align-items:center;gap:8px;padding:0 14px;flex:1;">
                                <i class="fa-regular fa-calendar-check" style="color:#1a6fde;font-size:14px;flex-shrink:0;"></i>
                                <div style="min-width:0;">
                                    <div style="font-size:9px;color:#aaa;font-weight:700;text-transform:uppercase;line-height:1;">Trả phòng</div>
                                    <div id="qs-checkoutDisplay" style="font-size:13px;font-weight:700;color:#1a1a2e;white-space:nowrap;">Chọn ngày</div>
                                </div>
                            </div>
                        </div>
                        <input type="hidden" id="qs-checkin"  value="${checkIn}">
                        <input type="hidden" id="qs-checkout" value="${checkOut}">
                    </div>

                    <%-- Số người --%>
                    <div style="flex-shrink:0;">
                        <label style="font-size:10px;font-weight:800;color:#9ca3af;text-transform:uppercase;letter-spacing:0.5px;display:block;margin-bottom:5px;"><i class="fa-solid fa-users me-1"></i>Số người</label>
                        <div style="display:flex;align-items:center;background:#f8faff;border:2px solid #e5e7eb;border-radius:11px;overflow:hidden;height:46px;">
                            <button onclick="changeCapacity(-1)" type="button"
                                    style="width:38px;height:100%;border:none;background:transparent;font-size:18px;font-weight:700;cursor:pointer;color:#1a6fde;flex-shrink:0;display:flex;align-items:center;justify-content:center;transition:background 0.15s;"
                                    onmouseover="this.style.background='#eef4ff'" onmouseout="this.style.background='transparent'">−</button>
                            <input type="number" id="qs-capacity" min="1" max="20"
                                   value="${not empty capacity ? capacity : 1}"
                                   style="width:38px;border:none;background:transparent;font-family:'Nunito',sans-serif;font-size:15px;font-weight:800;text-align:center;outline:none;color:#1a1a2e;-moz-appearance:textfield;"
                                   oninput="updateQsSummary()">
                            <button onclick="changeCapacity(1)" type="button"
                                    style="width:38px;height:100%;border:none;background:transparent;font-size:18px;font-weight:700;cursor:pointer;color:#1a6fde;flex-shrink:0;display:flex;align-items:center;justify-content:center;transition:background 0.15s;"
                                    onmouseover="this.style.background='#eef4ff'" onmouseout="this.style.background='transparent'">+</button>
                        </div>
                    </div>

                    <%-- Nút cập nhật --%>
                    <div style="flex-shrink:0;">
                        <label style="font-size:10px;font-weight:800;color:transparent;text-transform:uppercase;letter-spacing:0.5px;display:block;margin-bottom:5px;">_</label>
                        <button onclick="applyQuickSearch()" type="button"
                                style="height:46px;padding:0 20px;background:linear-gradient(135deg,#febb02,#f5a800);color:#1a1a2e;border:none;border-radius:11px;font-family:'Nunito',sans-serif;font-size:14px;font-weight:800;cursor:pointer;white-space:nowrap;box-shadow:0 4px 12px rgba(254,187,2,0.35);transition:all 0.2s;display:flex;align-items:center;gap:7px;"
                                onmouseover="this.style.transform='translateY(-2px)';this.style.boxShadow='0 6px 18px rgba(254,187,2,0.45)'"
                                onmouseout="this.style.transform='';this.style.boxShadow='0 4px 12px rgba(254,187,2,0.35)'">
                            <i class="fa-solid fa-magnifying-glass"></i> Cập nhật
                        </button>
                    </div>
                </div>
            </div>
            <div class="sort-bar-wrap">
                <span class="sort-label"><i class="fa-solid fa-arrow-up-wide-short me-1"></i> Sắp xếp theo:</span>
                <button class="sort-btn active" onclick="sortCards('rating','desc')" id="sort-rating-desc">⭐ Đánh giá cao</button>
                <button class="sort-btn" onclick="sortCards('price','asc')"  id="sort-price-asc">💰 Giá thấp → cao</button>
                <button class="sort-btn" onclick="sortCards('price','desc')" id="sort-price-desc">💰 Giá cao → thấp</button>
                <button class="sort-btn" onclick="sortCards('stars','desc')" id="sort-stars-desc">🌟 Hạng sao</button>
                <button class="sort-btn" onclick="sortCards('name','asc')"  id="sort-name-asc">A → Z</button>
            </div>
            <div id="resultList">
                <c:choose>
                    <c:when test="${empty hotels}">
                        <div class="empty-state">
                            <i class="fa-solid fa-magnifying-glass"></i>
                            <h5>Không tìm thấy khách sạn nào</h5>
                            <p>Thử tìm kiếm với địa điểm khác như "Hà Nội", "Đà Nẵng"...</p>
                            <a href="MainController?action=home" class="btn mt-3" style="background:#febb02;font-weight:700;padding:10px 28px;border-radius:10px;">Tìm lại</a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="h" items="${hotels}">
                            <div class="result-card"
                                 data-price="${h.pricePerNight}"
                                 data-stars="${h.stars}"
                                 data-rating="${h.rating}"
                                 data-name="${fn:toLowerCase(h.name)}"
                                 data-amenities="${fn:toLowerCase(h.amenities)}"
                                 onclick="window.location.href='MainController?action=hotelDetail&id=${h.hotelID}&checkIn=${checkIn}&checkOut=${checkOut}&rooms=${rooms}&capacity=${not empty capacity ? capacity : 1}'">
                                <div class="card-thumb" style="background-image:url('${pageContext.request.contextPath}/images/hotelImages/${h.imageUrl}');">
                                    <c:if test="${h.pricePerNight < 500000}">
                                        <div class="promo-badge"><i class="fa-solid fa-fire"></i> GIÁ TỐT</div>
                                    </c:if>
                                </div>
                                <div class="card-body">
                                    <div>
                                        <div class="hotel-stars">
                                            <c:forEach begin="1" end="${h.stars}" var="s">★</c:forEach>
                                            <span>${h.stars} sao</span>
                                        </div>
                                        <div class="card-name">${h.name}</div>
                                        <div class="card-address">
                                            <i class="fa-solid fa-location-dot" style="color:#1a6fde;font-size:12px"></i>
                                            ${h.address}
                                        </div>
                                        <div class="mb-2">
                                            <span class="rating-box">${h.rating}</span>
                                            <span class="rating-label">
                                                <c:choose>
                                                    <c:when test="${h.rating >= 9.5}">Tuyệt vời</c:when>
                                                    <c:when test="${h.rating >= 9.0}">Xuất sắc</c:when>
                                                    <c:when test="${h.rating >= 8.0}">Rất tốt</c:when>
                                                    <c:otherwise>Tốt</c:otherwise>
                                                </c:choose>
                                            </span>
                                            <span class="rating-meta">| ${h.reviewCount} đánh giá</span>
                                        </div>
                                        <div class="amenity-item"><i class="fa-solid fa-wifi"></i> Wifi miễn phí</div>
                                        <div class="amenity-item"><i class="fa-solid fa-utensils"></i> ${h.description}</div>
                                    </div>
                                    <div class="card-footer-area">
                                        <div class="price-info">
                                            <div class="price-from">Giá từ</div>
                                            <div class="price-val"><fmt:formatNumber value="${h.pricePerNight}" type="number" groupingUsed="true"/> đ</div>
                                            <div class="price-nights">/đêm · chưa thuế</div>
                                        </div>
                                        <button class="btn-book"
                                                onclick="event.stopPropagation();window.location.href='MainController?action=hotelDetail&id=${h.hotelID}&checkIn=${checkIn}&checkOut=${checkOut}&rooms=${rooms}&capacity=${not empty capacity ? capacity : 1}'">
                                            Đặt ngay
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
            <!-- PAGINATION -->
            <div class="pagination-bar" id="paginationBar"></div>
        </div>
    </div>
</div>

<script>
window.addEventListener("scroll", function() {
    document.getElementById("mainNavbar").classList.toggle("scrolled", window.scrollY > 20);
});
window.addEventListener("DOMContentLoaded", function() {
    // Init flatpickr range
    var initCi = '${checkIn}';
    var initCo = '${checkOut}';
    var qsPicker = flatpickr("#qs-dateRangeBox", {
        mode: "range",
        minDate: "today",
        dateFormat: "Y-m-d",
        locale: "vn",
        defaultDate: (initCi && initCo) ? [initCi, initCo] : [],
        onReady: function(sel, str, fp) {
            if (initCi) document.getElementById('qs-checkinDisplay').textContent  = formatDisplay(initCi);
            if (initCo) document.getElementById('qs-checkoutDisplay').textContent = formatDisplay(initCo);
            updateQsSummary();
        },
        onChange: function(dates) {
            if (dates[0]) {
                var ci = flatpickr.formatDate(dates[0], "Y-m-d");
                document.getElementById('qs-checkin').value = ci;
                document.getElementById('qs-checkinDisplay').textContent = formatDisplay(ci);
            }
            if (dates[1]) {
                var co = flatpickr.formatDate(dates[1], "Y-m-d");
                document.getElementById('qs-checkout').value = co;
                document.getElementById('qs-checkoutDisplay').textContent = formatDisplay(co);
            }
            updateQsSummary();
        }
    });

    applyFilters();
});

function formatDisplay(dateStr) {
    if (!dateStr) return 'Chọn ngày';
    var d = new Date(dateStr);
    return ('0'+d.getDate()).slice(-2) + '/' + ('0'+(d.getMonth()+1)).slice(-2) + '/' + d.getFullYear();
}

function updateQsSummary() {
    var ci  = document.getElementById('qs-checkin').value;
    var co  = document.getElementById('qs-checkout').value;
    var cap = document.getElementById('qs-capacity').value;
    var txt = '';
    if (ci && co) {
        var n = Math.round((new Date(co)-new Date(ci))/86400000);
        txt = formatDisplay(ci) + ' → ' + formatDisplay(co) + (n>0?' ('+n+' đêm)':'');
    }
    if (cap) txt += (txt?' · ':'') + cap + ' người';
    document.getElementById('qs-summary').textContent = txt ? '· ' + txt : '';
}

var qsOpen = true;
function toggleQsBar() {
    qsOpen = !qsOpen;
    var body    = document.getElementById('qsBody');
    var chevron = document.getElementById('qs-chevron');
    if (qsOpen) {
        body.style.display = 'flex';
        body.style.animation = 'qsSlideDown 0.25s ease';
        chevron.style.transform = 'rotate(0deg)';
    } else {
        body.style.animation = 'qsSlideUp 0.22s ease forwards';
        chevron.style.transform = 'rotate(-90deg)';
        setTimeout(function(){ body.style.display='none'; }, 220);
    }
}

function changeCapacity(delta) {
    var el = document.getElementById('qs-capacity');
    var v  = Math.max(1, Math.min(20, (parseInt(el.value)||1) + delta));
    el.value = v;
    updateQsSummary();
}

function applyQuickSearch() {
    var ci  = document.getElementById('qs-checkin').value;
    var co  = document.getElementById('qs-checkout').value;
    var cap = document.getElementById('qs-capacity').value || 1;
    var dest = encodeURIComponent('${destination}');
    if (!ci || !co || co <= ci) {
        alert('Vui lòng chọn ngày hợp lệ!'); return;
    }
    window.location.href = 'MainController?action=searchHotel&destination=' + dest
        + '&checkIn=' + ci + '&checkOut=' + co + '&rooms=1&capacity=' + cap;
}

function toggleUserDropdown(e) {
    e.stopPropagation();
    const dd=document.getElementById("userDropdown"),btn=document.getElementById("userBtn");
    if(!dd||!btn) return;
    const isOpen=dd.classList.toggle("show"); btn.classList.toggle("open",isOpen);
}
function toggleAccountDropdown(e) {
    e.stopPropagation();
    const dd=document.getElementById("accountDropdown"),btn=document.getElementById("accountBtn");
    const isOpen=dd.classList.toggle("show"); btn.classList.toggle("open",isOpen);
}
window.addEventListener("click", function(e) {
    if(!e.target.closest('#userWrapper'))    { const d=document.getElementById("userDropdown"),b=document.getElementById("userBtn"); if(d)d.classList.remove("show"); if(b)b.classList.remove("open"); }
    if(!e.target.closest('#accountWrapper')) { const d=document.getElementById("accountDropdown"),b=document.getElementById("accountBtn"); if(d)d.classList.remove("show"); if(b)b.classList.remove("open"); }
    if(!e.target.closest('.sidebar-search-box')) { closeSideDropdown(); }
});
function closeSideDropdown() {
    const dd=document.getElementById("sideDropdown");
    if(!dd.classList.contains("show")) return;
    dd.classList.remove("show"); dd.classList.add("hide");
    setTimeout(function(){dd.classList.remove("hide");dd.style.display="";},180);
}
function showSideDropdown() {
    const input=document.querySelector(".sidebar-input-wrap");
    const dd=document.getElementById("sideDropdown");
    const boxRect=document.querySelector(".sidebar-search-box").getBoundingClientRect();
    const rect=input.getBoundingClientRect();
    dd.style.top=(rect.bottom-boxRect.top+8)+"px"; dd.style.display="";
    document.getElementById("sdDefaultPanel").style.display="block";
    document.getElementById("sdSearchPanel").style.display="none";
    dd.classList.remove("hide"); dd.classList.add("show");
}
function sideSearch(name) { document.getElementById("sideInput").value=name; closeSideDropdown(); document.getElementById("sideSearchForm").submit(); }
function goToHotel(id) { window.location.href="MainController?action=hotelDetail&id="+id; }

const ALL_HOTELS = [
    <c:forEach var="h" items="${allHotelsForSearch}" varStatus="st">
    {id:${h.hotelID},name:"${fn:escapeXml(h.name)}",city:"${fn:escapeXml(h.city)}",address:"${fn:escapeXml(h.address)}",stars:${h.stars},rating:${h.rating}}<c:if test="${!st.last}">,</c:if>
    </c:forEach>
];
function filterSide(val) {
    const dd=document.getElementById("sideDropdown"); const q=val.trim();
    if(!dd.classList.contains("show")){dd.classList.remove("hide");dd.style.display="block";dd.classList.add("show");}
    if(!q){document.getElementById("sdDefaultPanel").style.display="block";document.getElementById("sdSearchPanel").style.display="none";return;}
    document.getElementById("sdDefaultPanel").style.display="none";
    document.getElementById("sdSearchPanel").style.display="block";
    function normalize(str){
        if(!str) return '';
        return str.toLowerCase()
            .replace(/à|á|ả|ã|ạ|ă|ắ|ặ|ằ|ẳ|ẵ|â|ấ|ầ|ẩ|ẫ|ậ/g,'a')
            .replace(/è|é|ẻ|ẽ|ẹ|ê|ế|ề|ể|ễ|ệ/g,'e')
            .replace(/ì|í|ỉ|ĩ|ị/g,'i')
            .replace(/ò|ó|ỏ|õ|ọ|ô|ố|ồ|ổ|ỗ|ộ|ơ|ớ|ờ|ở|ỡ|ợ/g,'o')
            .replace(/ù|ú|ủ|ũ|ụ|ư|ứ|ừ|ử|ữ|ự/g,'u')
            .replace(/ỳ|ý|ỷ|ỹ|ỵ/g,'y')
            .replace(/đ/g,'d')
            .replace(/\s+/g,' ').trim();
    }
    const qn=normalize(q);
    const cityMatches=ALL_HOTELS.filter(h=>normalize(h.city).includes(qn));
    const nameMatches=ALL_HOTELS.filter(h=>normalize(h.name).includes(qn));
    const finalMatches=cityMatches.length>0?cityMatches:nameMatches;
    var header=document.getElementById("sdSearchHeader"),results=document.getElementById("sdSearchResults");
    if(finalMatches.length===0){header.innerHTML='';results.innerHTML='<div style="text-align:center;padding:24px;color:#aaa;font-size:13px;"><i class="fa-solid fa-face-frown me-2"></i>Không tìm thấy khách sạn</div>';return;}
    var label=q.charAt(0).toUpperCase()+q.slice(1);
    header.innerHTML='<div class="sd-dest-header" onclick="sideSearch(\''+q+'\')"><span class="sd-dest-icon"><i class="fa-solid fa-location-dot"></i></span><span class="sd-dest-label">'+label.toUpperCase()+'</span><span class="sd-dest-count">'+finalMatches.length+' KHÁCH SẠN</span><i class="fa-solid fa-chevron-right" style="color:#ccc;font-size:11px;margin-left:auto"></i></div><div class="sd-list-title"><i class="fa-solid fa-hotel me-1"></i> KHÁCH SẠN TẠI '+label.toUpperCase()+'</div>';
    results.innerHTML=finalMatches.map(h=>'<div class="sd-list-item" onclick="goToHotel('+h.id+')"><i class="fa-solid fa-hotel" style="color:#1a6fde;width:16px;flex-shrink:0"></i><span class="sd-list-name">'+h.name+'</span><span style="color:#febb02;font-size:11px;flex-shrink:0">'+'★'.repeat(h.stars)+'</span></div>').join('');
}

/* ===== PAGINATION + FILTER ===== */
const PAGE_SIZE = 10;
let currentPage = 1, filteredCards = [];
const AMENITY_KEYWORDS = { wifi:'wifi', pool:'hồ bơi|bể bơi|pool|swimming', parking:'bãi đỗ|parking|xe', breakfast:'bữa sáng|breakfast|ăn sáng', spa:'spa|massage' };

function getFilteredCards() {
    const checkedStars=[...document.querySelectorAll("#starFilters input:checked")].map(cb=>parseInt(cb.value));
    const checkedAmenities=[...document.querySelectorAll("#amenityFilters input:checked")].map(cb=>cb.value);
    const maxPrice=parseFloat(document.getElementById("priceRange").value);
    return [...document.querySelectorAll(".result-card")].filter(card=>{
        const price=parseFloat(card.dataset.price||0), stars=parseInt(card.dataset.stars||0);
        const amenities=(card.dataset.amenities||'').toLowerCase();
        const passStar=checkedStars.length===0||checkedStars.includes(stars);
        const passAm=checkedAmenities.length===0||checkedAmenities.every(a=>{const kw=AMENITY_KEYWORDS[a]||a;return new RegExp(kw).test(amenities);});
        return passStar&&passAm&&price<=maxPrice;
    });
}
function renderPage(page) {
    currentPage=page;
    document.querySelectorAll(".result-card").forEach(c=>c.style.display="none");
    filteredCards.slice((page-1)*PAGE_SIZE, page*PAGE_SIZE).forEach(c=>c.style.display="flex");
    document.getElementById("noFilterResult").style.display=filteredCards.length===0?"block":"none";
    renderPagination();
    // không scroll lên đầu khi filter
}
function renderPagination() {
    var bar=document.getElementById("paginationBar"), tp=Math.ceil(filteredCards.length/PAGE_SIZE);
    if(tp<=1){bar.innerHTML="";return;}
    var h='<button class="pg-btn'+(currentPage==1?" disabled":"")+'" onclick="renderPage('+(currentPage-1)+')"><i class="fa-solid fa-chevron-left" style="font-size:12px;"></i></button>';
    for(var i=1;i<=tp;i++){
        if(i==1||i==tp||(i>=currentPage-2&&i<=currentPage+2)) h+='<button class="pg-btn'+(i==currentPage?" active":"")+'" onclick="renderPage('+i+')">'+i+'</button>';
        else if(i==currentPage-3||i==currentPage+3) h+='<span class="pg-info">...</span>';
    }
    h+='<button class="pg-btn'+(currentPage==tp?" disabled":"")+'" onclick="renderPage('+(currentPage+1)+')"><i class="fa-solid fa-chevron-right" style="font-size:12px;"></i></button>';
    h+='<span class="pg-info">'+filteredCards.length+' khách sạn</span>';
    bar.innerHTML=h;
}
function applyFilters() { filteredCards=getFilteredCards(); renderPage(1); }
function updatePriceLabel(val) {
    const fmt=new Intl.NumberFormat('vi-VN').format(val);
    document.getElementById("maxPriceLabel").innerText=fmt+" đ";
    document.getElementById("priceDisplay").innerText=fmt+" đ";
}
function resetFilters() {
    document.querySelectorAll("#starFilters input,#amenityFilters input").forEach(cb=>cb.checked=false);
    document.getElementById("priceRange").value=5000000;
    updatePriceLabel(5000000); applyFilters();
}
function sortCards(by, dir) {
    document.querySelectorAll(".sort-btn").forEach(b=>b.classList.remove("active"));
    const btn=document.getElementById("sort-"+by+"-"+dir); if(btn)btn.classList.add("active");
    const list=document.getElementById("resultList");
    const cards=[...list.querySelectorAll(".result-card")];
    cards.sort((a,b)=>{
        if(by==='price') {const va=parseFloat(a.dataset.price||0),vb=parseFloat(b.dataset.price||0);return dir==='asc'?va-vb:vb-va;}
        if(by==='stars') {const va=parseInt(a.dataset.stars||0),vb=parseInt(b.dataset.stars||0);return dir==='asc'?va-vb:vb-va;}
        if(by==='rating'){const va=parseFloat(a.dataset.rating||0),vb=parseFloat(b.dataset.rating||0);return dir==='asc'?va-vb:vb-va;}
        if(by==='name')  {const va=(a.dataset.name||'').trim(),vb=(b.dataset.name||'').trim();return dir==='asc'?va.localeCompare(vb,'vi'):vb.localeCompare(va,'vi');}
        return 0;
    });
    cards.forEach(c=>list.appendChild(c));
    applyFilters();
}
</script>
</body>
</html>
