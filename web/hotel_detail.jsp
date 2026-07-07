<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<fmt:setLocale value="vi_VN"/>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>${hotel.name} – Au-Delà</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
:root {
    --primary: #1a6fde; --accent: #febb02; --text: #1a1a2e;
    --muted: #6b7280; --border: #e5e7eb; --bg: #f0f4fa;
    --green: #2ecc71; --orange: #ff6b00;
}
* { box-sizing: border-box; margin: 0; padding: 0; }
body { font-family: 'Nunito', sans-serif; background-image: linear-gradient(135deg, #a0bde8 0%, #001e50 40%, #0d2b6b 70%, #1a3a7a 100%); background-attachment: fixed; min-height: 100vh; }
.navbar-custom { background: rgba(0,30,80,0.35); backdrop-filter: blur(16px); border-bottom: 1px solid rgba(255,255,255,0.12); position: fixed; top: 0; width: 100%; z-index: 9999; transition: background .3s; padding: 4px 0; }
.navbar-custom.scrolled { background: rgba(0,30,80,0.9); }
.navbar-brand { padding: 0; line-height: 1; display: flex; align-items: center; }
.navbar-logo { height: 56px; width: auto; overflow: visible; transition: transform 0.32s cubic-bezier(.34,1.56,.64,1); }
.navbar-brand:hover .navbar-logo { transform: scale(1.07); filter: brightness(1.2); }
.nav-back { color: rgba(255,255,255,.8); font-size: 14px; font-weight: 700; text-decoration: none; padding: 6px 14px; border-radius: 8px; border: 1px solid rgba(255,255,255,.25); transition: all .2s; display: flex; align-items: center; gap: 6px; }
.nav-back:hover { background: rgba(255,255,255,.15); color: #fff; }
.page-wrapper { max-width: 1140px; margin: 0 auto; padding: 88px 20px 60px; }
.top-grid { display: grid; grid-template-columns: 1fr 380px; gap: 28px; align-items: start; margin-bottom: 32px; }
.hero-img { width: 100%; height: 340px; object-fit: cover; border-radius: 16px; margin-bottom: 20px; box-shadow: 0 8px 32px rgba(0,0,0,.22); }
.stars-row { display: flex; gap: 3px; margin-bottom: 6px; }
.star-icon { color: #ffc62e; font-size: 16px; }
.hotel-title { font-size: 28px; font-weight: 900; color: #fff; margin-bottom: 6px; }
.hotel-address { color: rgba(255,255,255,.8); font-size: 14px; margin-bottom: 14px; display: flex; align-items: center; gap: 6px; }
.stats-row { display: flex; align-items: center; gap: 16px; flex-wrap: wrap; }
.rating-badge { display: inline-flex; align-items: center; gap: 6px; background: var(--green); color: #fff; font-weight: 800; font-size: 15px; padding: 4px 12px; border-radius: 8px; }
.stat-item { color: rgba(255,255,255,.85); font-size: 14px; font-weight: 600; }
.info-box { background: #fff; border-radius: 20px; padding: 22px; box-shadow: 0 4px 24px rgba(0,0,0,.12); }
.info-box-name { font-size: 17px; font-weight: 900; color: var(--text); margin-bottom: 2px; }
.info-box-sub { font-size: 13px; color: var(--muted); margin-bottom: 14px; }
.divider { height: 1px; background: #f0f0f0; margin: 14px 0; }
.info-section-label { font-size: 11px; font-weight: 800; color: var(--muted); text-transform: uppercase; letter-spacing: .5px; margin-bottom: 8px; }
.info-section-label i { margin-right: 5px; }
.amenity-tag { display: inline-flex; align-items: center; gap: 5px; background: #f8f9fa; color: #555; font-size: 12px; font-weight: 600; padding: 4px 10px; border-radius: 16px; margin: 2px; }
.info-chip { display: inline-flex; align-items: center; gap: 5px; background: #f0f5ff; color: var(--primary); font-size: 12px; font-weight: 700; padding: 5px 11px; border-radius: 20px; }
.info-chip.green { background: #e8f5e9; color: #2e7d32; }
.info-chip.orange { background: #fff3e0; color: #e65100; }
.info-row { display: flex; gap: 8px; flex-wrap: wrap; margin-bottom: 6px; }
p.desc-text { font-size: 13px; color: var(--muted); line-height: 1.6; }
.section-header { display: flex; align-items: center; gap: 10px; margin-bottom: 20px; }
.section-header h2 { font-size: 22px; font-weight: 900; color: #fff; margin: 0; }
.section-header .badge-count { background: rgba(255,255,255,.18); color: #fff; font-size: 12px; font-weight: 700; padding: 3px 10px; border-radius: 20px; backdrop-filter: blur(4px); }
.room-card { background: #fff; border-radius: 18px; overflow: hidden; margin-bottom: 16px; box-shadow: 0 3px 16px rgba(0,0,0,.09); display: grid; grid-template-columns: 240px 1fr 220px; transition: transform .2s, box-shadow .2s; cursor: pointer; border: 2px solid transparent; }
.room-card:hover { transform: translateY(-3px); box-shadow: 0 10px 30px rgba(0,0,0,.14); border-color: var(--primary); }
.room-card.selected { border-color: var(--primary); box-shadow: 0 0 0 3px rgba(26,111,222,.15); }
.room-img-wrap { position: relative; height: 100%; min-height: 180px; }
.room-img-wrap img { width: 100%; height: 100%; object-fit: cover; display: block; }
.room-img-placeholder { width: 100%; height: 100%; min-height: 180px; background: linear-gradient(135deg,#e8f0ff,#c8d8f8); display: flex; align-items: center; justify-content: center; font-size: 52px; }
.room-type-badge { position: absolute; top: 10px; left: 10px; background: var(--primary); color: #fff; font-size: 11px; font-weight: 800; padding: 3px 10px; border-radius: 6px; letter-spacing: .3px; }
.room-mid { padding: 20px 22px; display: flex; flex-direction: column; justify-content: space-between; border-right: 1px solid #f0f0f0; }
.room-number-chip { display: inline-flex; align-items: center; gap: 5px; background: #f0f5ff; color: var(--primary); font-size: 12px; font-weight: 700; padding: 3px 10px; border-radius: 20px; margin-bottom: 12px; }
.room-features { display: flex; flex-wrap: wrap; gap: 6px; margin-bottom: 14px; }
.feat-tag { display: inline-flex; align-items: center; gap: 5px; background: #f8f9fa; color: #444; font-size: 12px; font-weight: 600; padding: 4px 10px; border-radius: 12px; }
.feat-tag i { color: var(--primary); font-size: 11px; }
.room-desc { font-size: 12px; color: var(--muted); line-height: 1.6; margin-top: 4px; }
.room-right { padding: 20px 20px; display: flex; flex-direction: column; justify-content: space-between; align-items: flex-end; }
.price-label { font-size: 12px; color: var(--muted); font-weight: 600; text-align: right; margin-bottom: 2px; }
.price-amount { font-size: 26px; font-weight: 900; color: var(--orange); text-align: right; line-height: 1.1; }
.price-unit { font-size: 13px; color: var(--muted); font-weight: 600; text-align: right; margin-bottom: 4px; }
.price-nights { font-size: 12px; color: var(--muted); text-align: right; margin-bottom: 14px; min-height: 18px; }
.price-nights.has-total { font-size: 13px; font-weight: 700; color: var(--text); }
.btn-select { width: 100%; padding: 11px; background: var(--accent); border: none; border-radius: 12px; font-family: 'Nunito', sans-serif; font-size: 14px; font-weight: 800; cursor: pointer; text-align: center; transition: all .2s; margin-bottom: 8px; display: flex; align-items: center; justify-content: center; gap: 7px; }
.btn-select:hover { background: #f5a800; transform: translateY(-1px); box-shadow: 0 6px 18px rgba(254,187,2,.4); }
.btn-select.selected-state { background: var(--primary); color: #fff; }
.btn-select.selected-state:hover { background: #155dc0; }
.cap-row { display: flex; align-items: center; gap: 5px; justify-content: flex-end; font-size: 12px; color: var(--muted); font-weight: 600; margin-top: 6px; }
.cap-row i { color: var(--primary); }
.confirm-bar { position: fixed; bottom: 0; left: 0; right: 0; background: #fff; border-top: 2px solid var(--border); padding: 14px 24px; display: flex; align-items: center; justify-content: space-between; z-index: 8888; box-shadow: 0 -6px 28px rgba(0,0,0,.12); transform: translateY(100%); transition: transform .3s cubic-bezier(.34,1.56,.64,1); }
.confirm-bar.show { transform: translateY(0); }
.confirm-bar-left { display: flex; flex-direction: column; gap: 2px; }
.confirm-bar-left .cb-label { font-size: 13px; color: var(--muted); font-weight: 600; }
.confirm-bar-left .cb-room { font-size: 15px; font-weight: 800; color: var(--text); }
.confirm-bar-left .cb-total { font-size: 18px; font-weight: 900; color: var(--orange); }
.confirm-bar-right { display: flex; align-items: center; gap: 12px; }
.pay-dropdown-wrap { position: relative; }
.pay-dropdown-btn { display: flex; align-items: center; gap: 9px; padding: 9px 14px; border: 2px solid var(--border); border-radius: 10px; background: white; cursor: pointer; font-family: 'Nunito', sans-serif; font-size: 14px; font-weight: 700; color: #1a1a2e; white-space: nowrap; transition: border-color 0.2s; min-width: 160px; }
.pay-dropdown-btn:hover { border-color: var(--primary); }
.pay-dropdown-btn.open { border-color: var(--primary); border-radius: 10px 10px 0 0; }
.pay-dropdown-menu { position: absolute; bottom: calc(100% + 4px); left: 0; right: 0; background: white; border: 2px solid var(--primary); border-radius: 12px; box-shadow: 0 -8px 24px rgba(0,0,0,0.12); overflow: hidden; z-index: 9999; opacity: 0; transform: translateY(8px); pointer-events: none; transition: opacity 0.2s, transform 0.2s; }
.pay-dropdown-menu.show { opacity: 1; transform: translateY(0); pointer-events: auto; }
.pay-option { display: flex; align-items: center; gap: 10px; padding: 10px 14px; cursor: pointer; font-size: 14px; font-weight: 700; color: #1a1a2e; transition: background 0.15s; }
.pay-option:hover { background: #f5f8ff; }
.pay-option.selected { background: #eef4ff; color: var(--primary); }
.pay-icon { width: 26px; height: 26px; border-radius: 6px; flex-shrink: 0; display: flex; align-items: center; justify-content: center; font-size: 11px; font-weight: 900; color: white; letter-spacing: -0.3px; }
.btn-book-bar { padding: 11px 28px; background: var(--accent); border: none; border-radius: 12px; font-family: 'Nunito', sans-serif; font-size: 15px; font-weight: 800; cursor: pointer; transition: all .2s; white-space: nowrap; display: flex; align-items: center; gap: 8px; }
.btn-book-bar:hover { background: #f5a800; transform: translateY(-1px); box-shadow: 0 6px 18px rgba(254,187,2,.4); }
.btn-login-bar { padding: 11px 28px; background: var(--primary); color: #fff; border: none; border-radius: 12px; font-family: 'Nunito', sans-serif; font-size: 15px; font-weight: 800; cursor: pointer; transition: all .2s; display: flex; align-items: center; gap: 8px; }
.btn-login-bar:hover { background: #155dc0; transform: translateY(-1px); }
.no-room { background: #fff; border-radius: 18px; padding: 48px; text-align: center; box-shadow: 0 3px 16px rgba(0,0,0,.08); }
.no-room i { font-size: 48px; color: #ddd; display: block; margin-bottom: 12px; }
.no-room p { color: var(--muted); font-weight: 700; font-size: 16px; }
@media (max-width: 900px) { .top-grid { grid-template-columns: 1fr; } .room-card { grid-template-columns: 180px 1fr; } .room-right { grid-column: 1 / -1; border-top: 1px solid #f0f0f0; flex-direction: row; align-items: center; padding: 14px 18px; } .price-nights { margin-bottom: 0; } }
@media (max-width: 600px) { .room-card { grid-template-columns: 1fr; } .room-img-wrap { min-height: 160px; } .confirm-bar { flex-direction: column; gap: 10px; align-items: stretch; } }
</style>
</head>
<body>

<nav class="navbar-custom navbar navbar-dark navbar-expand-lg" id="mainNavbar">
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
        <a class="nav-back ms-auto" href="${not empty referer ? referer : 'MainController?action=searchHotel'}">
            <i class="fa-solid fa-arrow-left"></i> Quay lại
        </a>
    </div>
</nav>

<div class="page-wrapper">
    <div class="top-grid">
        <div>
            <img src="${pageContext.request.contextPath}/images/hotelImages/${hotel.imageUrl}" class="hero-img" onerror="this.src='https://via.placeholder.com/800x340?text=No+Image'">
            <div class="stars-row"><c:forEach begin="1" end="${hotel.stars}" var="s"><i class="fa-solid fa-star star-icon"></i></c:forEach></div>
            <div class="hotel-title">${hotel.name}</div>
            <div class="hotel-address"><i class="fa-solid fa-location-dot" style="color:#8ee0ff"></i> ${hotel.address}, ${hotel.city}</div>
            <div class="stats-row">
                <span class="rating-badge"><i class="fa-solid fa-star"></i> <fmt:formatNumber value="${hotel.rating}" maxFractionDigits="1"/></span>
                <span class="stat-item"><c:choose><c:when test="${hotel.reviewCount >= 1000}"><fmt:formatNumber value="${hotel.reviewCount/1000}" maxFractionDigits="1"/>k+</c:when><c:otherwise>${hotel.reviewCount}</c:otherwise></c:choose> đánh giá</span>
                <span class="stat-item"><i class="fa-solid fa-bed"></i> Từ <fmt:formatNumber value="${hotel.pricePerNight}" type="number" groupingUsed="true"/> đ/đêm</span>
            </div>
        </div>
        <div class="info-box">
            <div class="info-box-name">${hotel.name}</div>
            <div class="info-box-sub">${hotel.stars} sao · ${hotel.city}</div>
            <c:if test="${not empty hotel.description}"><div class="info-section-label"><i class="fa-solid fa-circle-info"></i> Mô tả</div><p class="desc-text">${hotel.description}</p><div class="divider"></div></c:if>
            <c:if test="${not empty hotel.amenities}">
                <div class="info-section-label"><i class="fa-solid fa-list-check"></i> Tiện nghi</div>
                <div style="margin-bottom:10px;"><c:forTokens items="${hotel.amenities}" delims="," var="am"><span class="amenity-tag"><i class="fa-solid fa-check" style="color:#2ecc71"></i> ${am}</span></c:forTokens></div>
                <div class="divider"></div>
            </c:if>
            <c:if test="${not empty checkIn}">
                <div class="info-section-label"><i class="fa-regular fa-calendar"></i> Thông tin tìm kiếm</div>
                <div class="info-row">
                    <span class="info-chip"><i class="fa-regular fa-calendar-check"></i> Nhận: ${checkIn}</span>
                    <span class="info-chip"><i class="fa-regular fa-calendar-xmark"></i> Trả: ${checkOut}</span>
                </div>
                <div class="info-row">
                    <c:if test="${not empty param.rooms}"><span class="info-chip green"><i class="fa-solid fa-door-open"></i> ${param.rooms} phòng</span></c:if>
                    <c:if test="${not empty param.capacity}"><span class="info-chip orange"><i class="fa-solid fa-users"></i> ${param.capacity} người</span></c:if>
                </div>
            </c:if>
        </div>
    </div>

    <div class="section-header">
        <h2><i class="fa-solid fa-bed" style="font-size:20px;opacity:.85"></i> Chọn phòng</h2>
        <c:if test="${not empty rooms}"><span class="badge-count">${rooms.size()} phòng trống</span></c:if>
    </div>

    <c:choose>
        <c:when test="${empty rooms}">
            <div class="no-room"><i class="fa-solid fa-bed"></i><p>Không có phòng trống cho thời gian này</p></div>
        </c:when>
        <c:otherwise>
            <c:forEach var="r" items="${rooms}">
                <div class="room-card" id="card-${r.roomId}" onclick="selectRoom(${r.roomId}, ${r.price}, '${r.roomNumber}', '${r.roomTypeName}')">
                    <div class="room-img-wrap">
                        <c:choose>
                            <c:when test="${not empty r.imageUrl}">
                                <img src="${pageContext.request.contextPath}/images/hotelImages/roomImages/${r.imageUrl}" alt="Phòng ${r.roomNumber}" onerror="this.style.display='none';this.nextElementSibling.style.display='flex'">
                                <div class="room-img-placeholder" style="display:none;">🛏️</div>
                            </c:when>
                            <c:otherwise><div class="room-img-placeholder">🛏️</div></c:otherwise>
                        </c:choose>
                        <span class="room-type-badge">${r.roomTypeName}</span>
                    </div>
                    <div class="room-mid">
                        <div>
                            <div class="room-number-chip"><i class="fa-solid fa-door-closed"></i> Phòng số ${r.roomNumber}</div>
                            <div class="room-features">
                                <span class="feat-tag"><i class="fa-solid fa-users"></i> ${r.capacity} khách</span>
                                <c:choose>
                                    <c:when test="${hotel.stars == 3}">
                                        <c:choose>
                                            <c:when test="${r.roomTypeName == 'Standard'}"><span class="feat-tag"><i class="fa-solid fa-wifi"></i> WiFi miễn phí</span><span class="feat-tag"><i class="fa-solid fa-tv"></i> TV</span><span class="feat-tag"><i class="fa-solid fa-snowflake"></i> Điều hòa</span></c:when>
                                            <c:when test="${r.roomTypeName == 'Deluxe'}"><span class="feat-tag"><i class="fa-solid fa-wifi"></i> WiFi miễn phí</span><span class="feat-tag"><i class="fa-solid fa-tv"></i> Smart TV</span><span class="feat-tag"><i class="fa-solid fa-snowflake"></i> Điều hòa</span><span class="feat-tag"><i class="fa-solid fa-mug-hot"></i> Mini bar</span></c:when>
                                            <c:when test="${r.roomTypeName == 'Suite'}"><span class="feat-tag"><i class="fa-solid fa-wifi"></i> WiFi miễn phí</span><span class="feat-tag"><i class="fa-solid fa-tv"></i> Smart TV</span><span class="feat-tag"><i class="fa-solid fa-snowflake"></i> Điều hòa</span><span class="feat-tag"><i class="fa-solid fa-mug-hot"></i> Mini bar</span><span class="feat-tag"><i class="fa-solid fa-bath"></i> Bồn tắm</span></c:when>
                                        </c:choose>
                                    </c:when>
                                    <c:when test="${hotel.stars == 4}">
                                        <c:choose>
                                            <c:when test="${r.roomTypeName == 'Standard'}"><span class="feat-tag"><i class="fa-solid fa-wifi"></i> WiFi tốc độ cao</span><span class="feat-tag"><i class="fa-solid fa-tv"></i> Smart TV</span><span class="feat-tag"><i class="fa-solid fa-snowflake"></i> Điều hòa</span><span class="feat-tag"><i class="fa-solid fa-shirt"></i> Dịch vụ giặt</span></c:when>
                                            <c:when test="${r.roomTypeName == 'Deluxe'}"><span class="feat-tag"><i class="fa-solid fa-wifi"></i> WiFi tốc độ cao</span><span class="feat-tag"><i class="fa-solid fa-tv"></i> Smart TV 50"</span><span class="feat-tag"><i class="fa-solid fa-snowflake"></i> Điều hòa</span><span class="feat-tag"><i class="fa-solid fa-mug-hot"></i> Mini bar</span><span class="feat-tag"><i class="fa-solid fa-bath"></i> Bồn tắm</span></c:when>
                                            <c:when test="${r.roomTypeName == 'Suite'}"><span class="feat-tag"><i class="fa-solid fa-wifi"></i> WiFi tốc độ cao</span><span class="feat-tag"><i class="fa-solid fa-tv"></i> Smart TV 55"</span><span class="feat-tag"><i class="fa-solid fa-snowflake"></i> Điều hòa</span><span class="feat-tag"><i class="fa-solid fa-mug-hot"></i> Mini bar cao cấp</span><span class="feat-tag"><i class="fa-solid fa-bath"></i> Bồn tắm Jacuzzi</span><span class="feat-tag"><i class="fa-solid fa-spa"></i> Phòng khách riêng</span></c:when>
                                        </c:choose>
                                    </c:when>
                                    <c:when test="${hotel.stars == 5}">
                                        <c:choose>
                                            <c:when test="${r.roomTypeName == 'Standard'}"><span class="feat-tag"><i class="fa-solid fa-wifi"></i> WiFi fiber</span><span class="feat-tag"><i class="fa-solid fa-tv"></i> Smart TV 4K</span><span class="feat-tag"><i class="fa-solid fa-snowflake"></i> Điều hòa thông minh</span><span class="feat-tag"><i class="fa-solid fa-mug-hot"></i> Mini bar</span><span class="feat-tag"><i class="fa-solid fa-shirt"></i> Bộ đồ dùng cao cấp</span></c:when>
                                            <c:when test="${r.roomTypeName == 'Deluxe'}"><span class="feat-tag"><i class="fa-solid fa-wifi"></i> WiFi fiber</span><span class="feat-tag"><i class="fa-solid fa-tv"></i> Smart TV 4K 55"</span><span class="feat-tag"><i class="fa-solid fa-snowflake"></i> Điều hòa thông minh</span><span class="feat-tag"><i class="fa-solid fa-mug-hot"></i> Mini bar cao cấp</span><span class="feat-tag"><i class="fa-solid fa-bath"></i> Bồn tắm Jacuzzi</span><span class="feat-tag"><i class="fa-solid fa-spa"></i> Dép & Áo choàng</span></c:when>
                                            <c:when test="${r.roomTypeName == 'Suite'}"><span class="feat-tag"><i class="fa-solid fa-wifi"></i> WiFi fiber riêng</span><span class="feat-tag"><i class="fa-solid fa-tv"></i> Smart TV 4K 65"</span><span class="feat-tag"><i class="fa-solid fa-snowflake"></i> Điều hòa thông minh</span><span class="feat-tag"><i class="fa-solid fa-mug-hot"></i> Bar đầy đủ</span><span class="feat-tag"><i class="fa-solid fa-bath"></i> Bồn tắm + Vòi sen Rain</span><span class="feat-tag"><i class="fa-solid fa-spa"></i> Butler riêng</span><span class="feat-tag"><i class="fa-solid fa-water"></i> Hồ bơi riêng</span></c:when>
                                        </c:choose>
                                    </c:when>
                                </c:choose>
                            </div>
                        </div>
                        <div style="margin-top:10px;display:inline-flex;align-items:center;gap:6px;background:linear-gradient(135deg,#fff8e1,#fff3cd);border:1.5px solid #febb02;border-radius:20px;padding:5px 13px;font-size:12px;font-weight:800;color:#b8860b;">
                            <i class="fa-solid fa-crown" style="color:#febb02;font-size:13px;"></i>
                            Nhận <span style="color:#ff6b00;font-size:13px;">+<fmt:formatNumber value="${r.price / 10000}" maxFractionDigits="0"/> điểm EXP</span> khi đặt phòng này
                        </div>
                        <div class="room-desc" style="margin-top:10px;">
                            <i class="fa-solid fa-circle-check" style="color:var(--green)"></i> Xác nhận tức thì &nbsp;·&nbsp;
                            <i class="fa-solid fa-rotate-left" style="color:var(--primary)"></i> Hủy miễn phí trước 24h
                        </div>
                    </div>
                    <div class="room-right">
                        <div style="text-align:right;">
                            <div class="price-label">Giá chỉ từ</div>
                            <div class="price-amount"><fmt:formatNumber value="${r.price}" type="number" groupingUsed="true"/> đ</div>
                            <div class="price-unit">/đêm</div>
                        </div>
                        <div style="width:100%;">
                            <div class="cap-row" style="margin-bottom:8px;"><i class="fa-solid fa-users"></i> Tối đa ${r.capacity} khách</div>
                            <button class="btn-select" id="btn-${r.roomId}" onclick="event.stopPropagation(); selectRoom(${r.roomId}, ${r.price}, '${r.roomNumber}', '${r.roomTypeName}', ${r.capacity})">
                                <i class="fa-solid fa-bed"></i> Chọn phòng này
                            </button>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>

<div class="confirm-bar" id="confirmBar">
    <div class="confirm-bar-left">
        <span class="cb-label">Phòng đã chọn</span>
        <span class="cb-room" id="cbRoom">—</span>
        <span class="cb-total" id="cbTotal">—</span>
    </div>
    <div class="confirm-bar-right">
        <select class="pay-select-bar" id="paymentSelect" onchange="syncPayment(this.value)" style="display:none;">
            <option value="BANKING">Chuyển khoản</option>
            <option value="MOMO">MoMo</option>
            <option value="ZALOPAY">ZaloPay</option>
        </select>
        <div class="pay-dropdown-wrap" id="payDropWrap">
            <button class="pay-dropdown-btn" id="payDropBtn" onclick="togglePayDrop()" type="button">
                <span id="payDropIcon" class="pay-icon" style="background:#3b82f6;">🏦</span>
                <span id="payDropLabel">Chuyển khoản</span>
                <i class="fa-solid fa-chevron-up" style="font-size:10px;margin-left:auto;color:#888;transition:transform 0.2s;" id="payDropChevron"></i>
            </button>
            <div class="pay-dropdown-menu" id="payDropMenu">
                <div class="pay-option selected" onclick="selectPayment('BANKING','Chuyển khoản','🏦','#3b82f6')"><span class="pay-icon" style="background:#3b82f6;">🏦</span> Chuyển khoản</div>
                <div class="pay-option" onclick="selectPayment('MOMO','MoMo',null,'#ae2070')"><span class="pay-icon" style="background:#ae2070;"><svg width="16" height="16" viewBox="0 0 40 40" fill="none"><circle cx="12" cy="20" r="7" fill="white"/><circle cx="28" cy="20" r="7" fill="white"/><circle cx="12" cy="20" r="3.5" fill="#ae2070"/><circle cx="28" cy="20" r="3.5" fill="#ae2070"/></svg></span> MoMo</div>
                <div class="pay-option" onclick="selectPayment('ZALOPAY','ZaloPay',null,'#0068ff')"><span class="pay-icon" style="background:#0068ff;"><svg width="16" height="14" viewBox="0 0 40 34" fill="none"><path d="M4 26L14 8h6L10 26H4z" fill="white"/><path d="M16 26L26 8h6L22 26h-6z" fill="white" opacity="0.7"/><path d="M28 26L36 12v14H28z" fill="white" opacity="0.5"/></svg></span> ZaloPay</div>
            </div>
        </div>
        <c:choose>
            <c:when test="${not empty sessionScope.user}">
                <button class="btn-book-bar" id="bookBtn" onclick="openConfirmModal()"><i class="fa-solid fa-check-circle"></i> Xác nhận đặt phòng</button>
            </c:when>
            <c:otherwise>
                <button class="btn-login-bar" onclick="window.location.href='login.jsp'"><i class="fa-solid fa-right-to-bracket"></i> Đăng nhập để đặt</button>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<style>
.modal-input { width:100%; padding:11px 14px; border:2px solid #e8ecf4; border-radius:12px; font-family:'Nunito',sans-serif; font-size:14px; font-weight:600; outline:none; transition:border-color 0.2s, box-shadow 0.2s; background:#fafbff; color:#1a1a2e; box-sizing:border-box; }
.modal-input:focus { border-color:#1a6fde; box-shadow:0 0 0 3px rgba(26,111,222,0.1); background:white; }
.modal-input.error { border-color:#e53935; box-shadow:0 0 0 3px rgba(229,57,53,0.1); }
.modal-input.ok { border-color:#2ecc71; box-shadow:0 0 0 3px rgba(46,204,113,0.1); }
.modal-label { font-size:11px; font-weight:800; color:#6b7280; text-transform:uppercase; letter-spacing:0.6px; display:block; margin-bottom:6px; }
</style>

<div id="confirmModal" style="display:none;position:fixed;inset:0;background:rgba(10,22,50,0.65);z-index:99999;align-items:center;justify-content:center;backdrop-filter:blur(6px);">
    <div id="confirmModalBox" style="background:white;border-radius:24px;padding:0;max-width:500px;width:94%;box-shadow:0 32px 80px rgba(0,0,0,0.28);transform:translateY(50px) scale(0.94);opacity:0;transition:transform 0.4s cubic-bezier(.34,1.56,.64,1),opacity 0.3s ease;overflow:visible;max-height:90vh;overflow-y:auto;">
        <div style="background:linear-gradient(135deg,#003580,#1a6fde);padding:22px 24px 18px;position:relative;">
            <div style="display:flex;align-items:center;gap:12px;">
                <div style="width:42px;height:42px;background:rgba(255,255,255,0.15);border-radius:12px;display:flex;align-items:center;justify-content:center;flex-shrink:0;"><i class="fa-solid fa-clipboard-check" style="color:white;font-size:18px;"></i></div>
                <div>
                    <div style="font-size:18px;font-weight:900;color:white;line-height:1.2;">Xác nhận đặt phòng</div>
                    <div style="font-size:12px;color:rgba(255,255,255,0.7);margin-top:2px;">Kiểm tra & chỉnh sửa thông tin trước khi đặt</div>
                </div>
            </div>
            <button onclick="closeConfirmModal()" style="position:absolute;top:16px;right:16px;background:rgba(255,255,255,0.15);border:none;cursor:pointer;width:30px;height:30px;border-radius:50%;color:white;font-size:16px;display:flex;align-items:center;justify-content:center;" onmouseover="this.style.background='rgba(255,255,255,0.25)'" onmouseout="this.style.background='rgba(255,255,255,0.15)'">&times;</button>
        </div>
        <div style="padding:20px 24px 24px;">
            <div style="background:linear-gradient(135deg,#f0f5ff,#e8f0fe);border-radius:14px;padding:14px 16px;margin-bottom:18px;border:1px solid #c7d8fa;display:flex;align-items:center;justify-content:space-between;gap:12px;">
                <div>
                    <div style="font-size:11px;font-weight:800;color:#1a6fde;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:4px;"><i class="fa-solid fa-hotel me-1"></i>${hotel.name}</div>
                    <div id="modal-room" style="font-size:15px;font-weight:800;color:#1a1a2e;">—</div>
                </div>
                <div style="text-align:right;flex-shrink:0;">
                    <div style="font-size:11px;font-weight:700;color:#888;text-transform:uppercase;margin-bottom:2px;">Tổng tiền</div>
                    <div id="modal-total" style="font-size:16px;font-weight:900;color:#ff6b00;">—</div>
                </div>
            </div>

            <%-- ✅ Chỉ thêm badge giảm giá ở đây --%>
            <c:if test="${not empty sessionScope.user and sessionScope.user.expPoints >= 15000}">
            <div style="background:linear-gradient(135deg,#e8f5e9,#f0fdf4);border:1.5px solid #a5d6a7;border-radius:12px;padding:10px 14px;margin-bottom:14px;display:flex;align-items:center;gap:10px;">
                <i class="fa-solid fa-tag" style="color:#16a34a;font-size:16px;flex-shrink:0;"></i>
                <span style="font-size:13px;font-weight:800;color:#15803d;">
                    Ưu đãi hạng
                    <c:choose>
                        <c:when test="${sessionScope.user.expPoints >= 25000}">Vương miện Vàng 👑 — giảm 10%</c:when>
                        <c:otherwise>Vương miện Bạc 🥈 — giảm 5%</c:otherwise>
                    </c:choose>
                    đã được áp dụng
                </span>
            </div>
            </c:if>

            <div style="background:#f8f9fc;border-radius:12px;padding:12px 14px;margin-bottom:16px;border:1px solid #eaecf4;">
                <div style="font-size:11px;font-weight:800;color:#6b7280;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:10px;"><i class="fa-solid fa-lock me-1"></i>Thông tin đặt phòng</div>
                <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:10px;">
                    <div><div style="font-size:10px;color:#9ca3af;font-weight:700;text-transform:uppercase;margin-bottom:3px;">Nhận phòng</div><div style="font-size:13px;font-weight:800;color:#1a1a2e;">${checkIn}</div></div>
                    <div><div style="font-size:10px;color:#9ca3af;font-weight:700;text-transform:uppercase;margin-bottom:3px;">Trả phòng</div><div style="font-size:13px;font-weight:800;color:#1a1a2e;">${checkOut}</div></div>
                    <div><div style="font-size:10px;color:#9ca3af;font-weight:700;text-transform:uppercase;margin-bottom:3px;">Số người</div><div style="font-size:13px;font-weight:800;color:#1a1a2e;" id="modal-cap-display">${capacity}</div></div>
                </div>
            </div>

            <div style="font-size:11px;font-weight:800;color:#6b7280;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:10px;"><i class="fa-solid fa-user-pen me-1"></i>Thông tin khách hàng</div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;margin-bottom:12px;">
                <div><label class="modal-label"><i class="fa-solid fa-user me-1"></i>Họ tên</label><input id="modal-name" class="modal-input" type="text" value="${sessionScope.user.name}" onfocus="this.classList.remove('error','ok')" onblur="if(this.value.trim())this.classList.add('ok')"></div>
                <div><label class="modal-label"><i class="fa-solid fa-id-card me-1"></i>CCCD / Passport</label><input id="modal-cccd" class="modal-input" type="text" value="${not empty sessionScope.user.cccd ? sessionScope.user.cccd : ''}" placeholder="Nhập số CCCD" onfocus="this.classList.remove('error','ok')" onblur="if(this.value.trim())this.classList.add('ok')"></div>
            </div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;margin-bottom:18px;">
                <div><label class="modal-label"><i class="fa-solid fa-phone me-1"></i>Số điện thoại</label><input id="modal-phone" class="modal-input" type="tel" value="${not empty sessionScope.user.phone ? sessionScope.user.phone : ''}" placeholder="Nhập số điện thoại" onfocus="this.classList.remove('error','ok')" onblur="if(this.value.trim())this.classList.add('ok')"></div>
                <div><label class="modal-label"><i class="fa-solid fa-envelope me-1"></i>Email</label><input id="modal-email" class="modal-input" type="email" value="${not empty sessionScope.user.email ? sessionScope.user.email : ''}" placeholder="Nhập email" onfocus="this.classList.remove('error','ok')" onblur="if(this.value.trim())this.classList.add('ok')"></div>
            </div>
            <div style="margin-bottom:20px;">
                <label class="modal-label"><i class="fa-solid fa-credit-card me-1"></i>Phương thức thanh toán</label>
                <div class="pay-dropdown-wrap" id="modalPayDropWrap" style="width:100%;">
                    <button class="pay-dropdown-btn" id="modalPayDropBtn" onclick="toggleModalPayDrop()" type="button" style="width:100%;">
                        <span id="modalPayDropIcon" class="pay-icon" style="background:#3b82f6;">🏦</span>
                        <span id="modalPayDropLabel">Chuyển khoản</span>
                        <i class="fa-solid fa-chevron-down" style="font-size:10px;margin-left:auto;color:#888;transition:transform 0.2s;" id="modalPayDropChevron"></i>
                    </button>
                    <div class="pay-dropdown-menu" id="modalPayDropMenu" style="bottom:auto;top:calc(100% + 4px);border-radius:0 0 12px 12px;box-shadow:0 8px 24px rgba(0,0,0,0.12);z-index:999999;">
                        <div class="pay-option selected" onclick="selectModalPayment('BANKING','Chuyển khoản','🏦','#3b82f6')"><span class="pay-icon" style="background:#3b82f6;">🏦</span> Chuyển khoản</div>
                        <div class="pay-option" onclick="selectModalPayment('MOMO','MoMo',null,'#ae2070')"><span class="pay-icon" style="background:#ae2070;"><svg width="16" height="16" viewBox="0 0 40 40" fill="none"><circle cx="12" cy="20" r="7" fill="white"/><circle cx="28" cy="20" r="7" fill="white"/><circle cx="12" cy="20" r="3.5" fill="#ae2070"/><circle cx="28" cy="20" r="3.5" fill="#ae2070"/></svg></span> MoMo</div>
                        <div class="pay-option" onclick="selectModalPayment('ZALOPAY','ZaloPay',null,'#0068ff')"><span class="pay-icon" style="background:#0068ff;"><svg width="16" height="14" viewBox="0 0 40 34" fill="none"><path d="M4 26L14 8h6L10 26H4z" fill="white"/><path d="M16 26L26 8h6L22 26h-6z" fill="white" opacity="0.7"/><path d="M28 26L36 12v14H28z" fill="white" opacity="0.5"/></svg></span> ZaloPay</div>
                    </div>
                </div>
                <input type="hidden" id="modal-payment" value="BANKING">
            </div>
            <div style="display:flex;gap:10px;">
                <button onclick="closeConfirmModal()" style="flex:1;padding:13px;border:2px solid #e5e7eb;border-radius:12px;background:white;font-family:'Nunito',sans-serif;font-size:14px;font-weight:700;cursor:pointer;color:#6b7280;transition:all 0.2s;" onmouseover="this.style.borderColor='#6b7280';this.style.color='#374151'" onmouseout="this.style.borderColor='#e5e7eb';this.style.color='#6b7280'"><i class="fa-solid fa-xmark me-1"></i> Huỷ</button>
                <button onclick="submitBookingFromModal()" style="flex:2;padding:13px;border:none;border-radius:12px;background:linear-gradient(135deg,#febb02,#f5a800);font-family:'Nunito',sans-serif;font-size:15px;font-weight:800;cursor:pointer;transition:all 0.2s;display:flex;align-items:center;justify-content:center;gap:8px;color:#1a1a2e;box-shadow:0 4px 14px rgba(254,187,2,0.4);" onmouseover="this.style.transform='translateY(-2px)';this.style.boxShadow='0 6px 20px rgba(254,187,2,0.5)'" onmouseout="this.style.transform='';this.style.boxShadow='0 4px 14px rgba(254,187,2,0.4)'"><i class="fa-solid fa-qrcode"></i> Tiến hành thanh toán</button>
            </div>
        </div>
    </div>
</div>

<form id="bookForm" action="MainController" method="post" style="display:none;">
    <input type="hidden" name="action" value="createBooking">
    <input type="hidden" id="roomIdInput" name="roomId" value="">
    <input type="hidden" id="checkInInput" name="checkIn" value="${checkIn}">
    <input type="hidden" id="checkOutInput" name="checkOut" value="${checkOut}">
    <input type="hidden" id="paymentInput" name="paymentMethod" value="BANKING">
    <input type="hidden" id="payStatusInput" name="payStatus" value="UNPAID">
</form>

<div id="qrModal" style="display:none;position:fixed;inset:0;background:rgba(10,22,50,0.65);z-index:100000;align-items:center;justify-content:center;backdrop-filter:blur(6px);">
    <div id="qrModalBox" style="background:white;border-radius:24px;max-width:460px;width:94%;box-shadow:0 32px 80px rgba(0,0,0,0.3);transform:translateY(50px) scale(0.94);opacity:0;transition:transform 0.4s cubic-bezier(.34,1.56,.64,1),opacity 0.3s ease;overflow:hidden;">
        <div id="qrHeader" style="padding:16px 20px 14px;display:flex;align-items:center;gap:10px;background:linear-gradient(135deg,#3b82f6,#1a6fde);">
            <span id="qrHeaderIcon" style="width:36px;height:36px;border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:18px;flex-shrink:0;background:rgba(255,255,255,0.2);">🏦</span>
            <div><div id="qrHeaderTitle" style="font-size:15px;font-weight:900;color:white;">Chuyển khoản</div><div style="font-size:11px;color:rgba(255,255,255,0.75);">Quét mã QR để thanh toán · MB Bank 0984643093</div></div>
            <button onclick="closeQrModal()" style="margin-left:auto;background:rgba(255,255,255,0.2);border:none;cursor:pointer;width:28px;height:28px;border-radius:50%;color:white;font-size:15px;display:flex;align-items:center;justify-content:center;">&times;</button>
        </div>
        <div style="padding:20px 24px 20px;text-align:center;">
            <img id="qrImage" src="" style="width:100%;max-width:340px;height:auto;display:block;margin:0 auto 16px;border-radius:16px;box-shadow:0 4px 24px rgba(0,0,0,0.13);" alt="QR Thanh toán">
            <div style="background:#f8faff;border-radius:12px;padding:14px 16px;margin-bottom:16px;text-align:left;border:1px solid #e8f0fe;">
                <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:8px;">
                    <span style="font-size:13px;color:#888;font-weight:700;">Số tiền</span>
                    <span id="qrAmount" style="font-size:17px;font-weight:900;color:#ff6b00;">—</span>
                </div>
                <div style="display:flex;justify-content:space-between;align-items:flex-start;">
                    <span style="font-size:13px;color:#888;font-weight:700;white-space:nowrap;margin-right:8px;">Nội dung</span>
                    <span id="qrContent" style="font-size:13px;font-weight:700;color:#1a1a2e;text-align:right;word-break:break-word;">—</span>
                </div>
            </div>
            <div style="display:flex;gap:10px;margin-bottom:4px;">
                <button onclick="closeQrModal()" style="flex:1;padding:13px;border:2px solid #e5e7eb;border-radius:12px;background:white;font-family:'Nunito',sans-serif;font-size:14px;font-weight:700;cursor:pointer;color:#e53935;transition:all 0.2s;" onmouseover="this.style.borderColor='#e53935'" onmouseout="this.style.borderColor='#e5e7eb'"><i class="fa-solid fa-xmark me-1"></i> Huỷ</button>
                <button onclick="confirmQrPayment()" style="flex:2;padding:13px;border:none;border-radius:12px;background:linear-gradient(135deg,#22c55e,#16a34a);font-family:'Nunito',sans-serif;font-size:14px;font-weight:800;cursor:pointer;color:white;transition:all 0.2s;display:flex;align-items:center;justify-content:center;gap:7px;box-shadow:0 4px 14px rgba(34,197,94,0.35);" onmouseover="this.style.transform='translateY(-2px)'" onmouseout="this.style.transform=''"><i class="fa-solid fa-circle-check"></i> Xác nhận đã chuyển khoản</button>
            </div>
        </div>
    </div>
</div>

<script>
var selectedRoomId       = null;
var selectedRoomPrice    = 0;
var selectedRoomCapacity = 1;
var selectedRoomNumber   = '';
var checkIn  = '${checkIn}';
var checkOut = '${checkOut}';
var nights   = 0;
if (checkIn && checkOut) {
    nights = Math.round((new Date(checkOut) - new Date(checkIn)) / 86400000);
    if (nights < 1) nights = 0;
}

// ✅ Discount rate theo rank EXP
var userExpPoints = ${not empty sessionScope.user ? sessionScope.user.expPoints : 0};
var discountRate  = userExpPoints >= 25000 ? 0.10 : userExpPoints >= 15000 ? 0.05 : 0.0;
function applyDiscount(amt) { return Math.round(amt * (1 - discountRate) / 1000) * 1000; }

function buildVietQR(roomNum, amount, payMethod) {
    var userId  = '${sessionScope.user.userID}';
    var content = 'KH' + userId + ' thanh toan ' + roomNum;
    return 'https://img.vietqr.io/image/970422-0984643093-compact2.png'
         + '?amount=' + Math.round(amount)
         + '&addInfo=' + encodeURIComponent(content)
         + '&accountName=' + encodeURIComponent('AU-DELA BOOKING');
}

function selectRoom(id, price, number, typeName, capacity) {
    document.querySelectorAll('.room-card').forEach(function(c) { c.classList.remove('selected'); });
    document.querySelectorAll('.btn-select').forEach(function(b) {
        b.classList.remove('selected-state');
        b.innerHTML = '<i class="fa-solid fa-bed"></i> Chọn phòng này';
    });
    selectedRoomId       = id;
    selectedRoomPrice    = price;
    selectedRoomCapacity = capacity || 1;
    selectedRoomNumber   = number;
    document.getElementById('card-' + id).classList.add('selected');
    var btn = document.getElementById('btn-' + id);
    btn.classList.add('selected-state');
    btn.innerHTML = '<i class="fa-solid fa-check-circle"></i> Đã chọn';
    document.getElementById('roomIdInput').value = id;
    var bar = document.getElementById('confirmBar');
    bar.classList.add('show');
    document.getElementById('cbRoom').textContent = 'Phòng ' + number + ' – ' + typeName;
    if (nights > 0) {
        document.getElementById('cbTotal').textContent =
            (nights * price).toLocaleString('vi-VN') + ' đ (' + nights + ' đêm)';
    } else {
        document.getElementById('cbTotal').textContent =
            price.toLocaleString('vi-VN') + ' đ / đêm';
    }
    window.scrollBy({ top: 80, behavior: 'smooth' });
}

function openConfirmModal() {
    if (!selectedRoomId) return;
    document.getElementById('modal-room').textContent  = document.getElementById('cbRoom').textContent;
    document.getElementById('modal-total').textContent = document.getElementById('cbTotal').textContent;
    document.getElementById('modal-payment').value     = currentPayVal;
    var opts = {'BANKING':['Chuyển khoản','🏦','#3b82f6'],'MOMO':['MoMo',null,'#ae2070'],'ZALOPAY':['ZaloPay',null,'#0068ff']};
    var o = opts[currentPayVal] || opts['BANKING'];
    var iconEl = document.getElementById('modalPayDropIcon');
    iconEl.style.background = o[2];
    iconEl.innerHTML = o[1] ? o[1] : getPaySVG(currentPayVal);
    document.getElementById('modalPayDropLabel').textContent = o[0];
    currentModalPayVal = currentPayVal;
    var modal = document.getElementById('confirmModal');
    var box   = document.getElementById('confirmModalBox');
    modal.style.display = 'flex';
    setTimeout(function() { box.style.transform='translateY(0) scale(1)'; box.style.opacity='1'; }, 10);
}

function closeConfirmModal() {
    var box   = document.getElementById('confirmModalBox');
    var modal = document.getElementById('confirmModal');
    box.style.transform = 'translateY(50px) scale(0.94)';
    box.style.opacity   = '0';
    setTimeout(function() { modal.style.display = 'none'; }, 320);
}

function submitBookingFromModal() {
    if (!selectedRoomId) return;
    var name  = document.getElementById('modal-name').value.trim();
    var phone = document.getElementById('modal-phone').value.trim();
    if (!name)  { document.getElementById('modal-name').classList.add('error');  document.getElementById('modal-name').focus();  return; }
    if (!phone) { document.getElementById('modal-phone').classList.add('error'); document.getElementById('modal-phone').focus(); return; }

    var payVal = document.getElementById('modal-payment').value;
    document.getElementById('checkInInput').value  = '${checkIn}';
    document.getElementById('checkOutInput').value = '${checkOut}';
    document.getElementById('paymentInput').value  = payVal;

    // ✅ Tính tiền SAU discount để hiện trong QR
    var rawAmt   = nights > 0 ? nights * selectedRoomPrice : selectedRoomPrice;
    var totalAmt = applyDiscount(rawAmt);

    document.getElementById('qrImage').src = buildVietQR(selectedRoomNumber, totalAmt, payVal);

    // ✅ Hiện số tiền sau giảm + label giảm giá
    if (discountRate > 0) {
        document.getElementById('qrAmount').innerHTML =
            totalAmt.toLocaleString('vi-VN') + ' đ '
            + '<span style="color:#16a34a;font-size:13px;font-weight:700;">(giảm ' + (discountRate*100) + '%)</span>';
    } else {
        var totalLabel = document.getElementById('cbTotal').textContent;
        var amtMatch   = totalLabel.match(/([\d.,]+)\s*đ/);
        document.getElementById('qrAmount').textContent = amtMatch ? amtMatch[1] + ' đ' : totalLabel;
    }

    document.getElementById('qrContent').textContent = 'KH' + '${sessionScope.user.userID}' + ' thanh toan ' + selectedRoomNumber;

    var payLabels = {'BANKING':['🏦','Chuyển khoản','#3b82f6'],'MOMO':['💜','MoMo','#ae2070'],'ZALOPAY':['💙','ZaloPay','#0068ff']};
    var pl = payLabels[payVal] || payLabels['BANKING'];
    document.getElementById('qrHeader').style.background = pl[2];
    document.getElementById('qrHeaderIcon').style.background = 'rgba(255,255,255,0.2)';
    document.getElementById('qrHeaderIcon').textContent = pl[0];
    document.getElementById('qrHeaderTitle').textContent = pl[1];

    closeConfirmModal();
    setTimeout(function() { openQrModal(); }, 350);
}

function openQrModal() {
    var modal = document.getElementById('qrModal');
    var box   = document.getElementById('qrModalBox');
    modal.style.display = 'flex';
    setTimeout(function() { box.style.transform='translateY(0) scale(1)'; box.style.opacity='1'; }, 10);
}
function closeQrModal() {
    var box   = document.getElementById('qrModalBox');
    var modal = document.getElementById('qrModal');
    box.style.transform = 'translateY(50px) scale(0.94)';
    box.style.opacity   = '0';
    setTimeout(function() { modal.style.display='none'; }, 320);
}
function confirmQrPayment() {
    document.getElementById('payStatusInput').value = 'PAID';
    var roomLabel = document.getElementById('cbRoom') ? document.getElementById('cbRoom').textContent : '';
    localStorage.setItem('pendingBooking_ts', Date.now().toString());
    localStorage.setItem('pendingBooking_label', roomLabel);
    document.getElementById('bookForm').submit();
}

var currentPayVal      = 'BANKING';
var currentModalPayVal = 'BANKING';
function togglePayDrop() {
    var menu = document.getElementById('payDropMenu'), btn = document.getElementById('payDropBtn'), chev = document.getElementById('payDropChevron');
    var isOpen = menu.classList.toggle('show'); btn.classList.toggle('open', isOpen); chev.style.transform = isOpen ? 'rotate(180deg)' : '';
}
function selectPayment(val, label, emoji, color) {
    currentPayVal = val; document.getElementById('paymentSelect').value = val;
    var iconEl = document.getElementById('payDropIcon'); iconEl.style.background = color; iconEl.innerHTML = emoji ? emoji : getPaySVG(val);
    document.getElementById('payDropLabel').textContent = label;
    document.querySelectorAll('#payDropMenu .pay-option').forEach(function(o){ o.classList.remove('selected'); });
    event.currentTarget.classList.add('selected'); togglePayDrop();
}
function toggleModalPayDrop() {
    var menu = document.getElementById('modalPayDropMenu'), btn = document.getElementById('modalPayDropBtn'), chev = document.getElementById('modalPayDropChevron');
    var isOpen = menu.classList.toggle('show'); btn.classList.toggle('open', isOpen); chev.style.transform = isOpen ? 'rotate(180deg)' : '';
}
function selectModalPayment(val, label, emoji, color) {
    currentModalPayVal = val; document.getElementById('modal-payment').value = val;
    var iconEl = document.getElementById('modalPayDropIcon'); iconEl.style.background = color; iconEl.innerHTML = emoji ? emoji : getPaySVG(val);
    document.getElementById('modalPayDropLabel').textContent = label;
    document.querySelectorAll('#modalPayDropMenu .pay-option').forEach(function(o){ o.classList.remove('selected'); });
    event.currentTarget.classList.add('selected'); toggleModalPayDrop();
}
function getPaySVG(val) {
    if (val === 'MOMO')    return '<svg width="16" height="16" viewBox="0 0 40 40" fill="none"><circle cx="12" cy="20" r="7" fill="white"/><circle cx="28" cy="20" r="7" fill="white"/><circle cx="12" cy="20" r="3.5" fill="#ae2070"/><circle cx="28" cy="20" r="3.5" fill="#ae2070"/></svg>';
    if (val === 'ZALOPAY') return '<svg width="16" height="14" viewBox="0 0 40 34" fill="none"><path d="M4 26L14 8h6L10 26H4z" fill="white"/><path d="M16 26L26 8h6L22 26h-6z" fill="white" opacity="0.7"/><path d="M28 26L36 12v14H28z" fill="white" opacity="0.5"/></svg>';
    return '';
}
document.addEventListener('click', function(e) {
    if (!e.target.closest('#payDropWrap')) { var m=document.getElementById('payDropMenu'),b=document.getElementById('payDropBtn'),c=document.getElementById('payDropChevron'); if(m){m.classList.remove('show');b.classList.remove('open');c.style.transform='';} }
    if (!e.target.closest('#modalPayDropWrap')) { var m2=document.getElementById('modalPayDropMenu'),b2=document.getElementById('modalPayDropBtn'),c2=document.getElementById('modalPayDropChevron'); if(m2){m2.classList.remove('show');b2.classList.remove('open');c2.style.transform='';} }
    if (e.target === document.getElementById('confirmModal')) closeConfirmModal();
});
window.addEventListener('scroll', function() {
    document.getElementById('mainNavbar').classList.toggle('scrolled', window.scrollY > 20);
});
</script>
</body>
</html>
