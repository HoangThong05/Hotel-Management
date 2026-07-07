<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<fmt:setLocale value="vi_VN"/>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>${entertainment.name} – Au-Delà</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
<style>
:root{--primary:#1a6fde;--accent:#febb02;--text:#1a1a2e;--muted:#6b7280;--border:#e5e7eb;--bg:#f0f4fa;}
*{box-sizing:border-box;}
body{font-family:'Nunito',sans-serif;background:var(--bg);color:var(--text);background-image:linear-gradient(135deg,#a0bde8 0%,#001e50 40%,#0d2b6b 70%,#1a3a7a 100%);background-attachment:fixed;min-height:100vh;}
.navbar-custom{background:rgba(0,30,80,0.35);backdrop-filter:blur(16px);-webkit-backdrop-filter:blur(16px);border-bottom:1px solid rgba(255,255,255,0.12);position:fixed;top:0;width:100%;z-index:9999;transition:background 0.3s;padding:4px 0;overflow:visible;}
.navbar-custom.scrolled{background:rgba(0,30,80,0.85);}
.navbar-brand{padding:0;line-height:1;display:flex;align-items:center;overflow:visible;}
.navbar-logo{height:56px;width:auto;transition:transform .32s cubic-bezier(.34,1.56,.64,1);}
.navbar-brand:hover .navbar-logo{transform:scale(1.07);filter:brightness(1.2);}
.nav-back{color:rgba(255,255,255,0.8);font-size:14px;font-weight:600;text-decoration:none;padding:6px 14px;border-radius:8px;border:1px solid rgba(255,255,255,0.25);transition:all 0.2s;}
.nav-back:hover{background:rgba(255,255,255,0.12);color:white;}
.page-wrapper{max-width:1100px;margin:0 auto;padding:90px 20px 48px;}
.content-grid{display:grid;grid-template-columns:1fr 380px;gap:28px;align-items:start;}
.hero-img{width:100%;height:360px;object-fit:cover;border-radius:16px;margin-bottom:24px;box-shadow:0 8px 32px rgba(0,0,0,0.12);}
.ent-title{font-size:26px;font-weight:900;color:white;margin-bottom:6px;}
.ent-address{color:white;font-size:14px;margin-bottom:12px;display:flex;align-items:center;gap:6px;}
.rating-badge{display:inline-flex;align-items:center;gap:6px;background:#2ecc71;color:white;font-weight:800;font-size:15px;padding:4px 12px;border-radius:8px;}
.stats-row{display:flex;align-items:center;gap:16px;margin:12px 0 20px;flex-wrap:wrap;}
.stat-item{color:white;font-size:14px;font-weight:600;}
.info-card{background:white;border-radius:16px;padding:24px;box-shadow:0 2px 12px rgba(0,0,0,0.06);margin-bottom:20px;}
.info-card h3{font-size:16px;font-weight:800;margin-bottom:14px;color:var(--text);border-bottom:2px solid var(--bg);padding-bottom:10px;}
.feature-item{display:flex;align-items:flex-start;gap:10px;margin-bottom:10px;font-size:14px;font-weight:600;}
.feature-item i{color:var(--primary);margin-top:2px;flex-shrink:0;}
.booking-box{background:white;border-radius:20px;padding:28px;box-shadow:0 4px 24px rgba(0,0,0,0.1);position:sticky;top:80px;}
.price-display{font-size:13px;color:var(--muted);font-weight:600;margin-bottom:4px;}
.price-big{font-size:28px;font-weight:900;color:#ff6b00;margin-bottom:20px;}
.price-big span{font-size:15px;font-weight:600;color:var(--muted);}
.section-label{font-size:13px;font-weight:800;color:var(--text);margin-bottom:8px;text-transform:uppercase;letter-spacing:0.4px;}
.flatpickr-input{width:100%;padding:11px 14px;border:2px solid var(--border);border-radius:10px;font-family:'Nunito',sans-serif;font-size:15px;font-weight:600;outline:none;cursor:pointer;transition:border-color 0.2s;}
.flatpickr-input:focus{border-color:var(--primary);}
.qty-box{display:flex;align-items:center;border:2px solid var(--border);border-radius:10px;overflow:hidden;margin-bottom:16px;}
.qty-btn{width:44px;height:44px;border:none;background:#f8f9fa;font-size:18px;font-weight:700;cursor:pointer;display:flex;align-items:center;justify-content:center;transition:background 0.15s;flex-shrink:0;}
.qty-btn:hover{background:#e9ecef;}
.qty-num{flex:1;text-align:center;font-size:17px;font-weight:800;border:none;outline:none;background:white;}
.total-row{display:flex;justify-content:space-between;align-items:center;padding:14px 0;border-top:2px solid var(--bg);margin-top:4px;}
.total-label{font-size:15px;font-weight:700;color:var(--muted);}
.total-price{font-size:22px;font-weight:900;color:#ff6b00;}
.btn-book{width:100%;padding:14px;background:var(--accent);border:none;border-radius:12px;font-family:'Nunito',sans-serif;font-size:17px;font-weight:800;cursor:pointer;transition:all 0.2s;margin-top:8px;display:flex;align-items:center;justify-content:center;gap:8px;}
.btn-book:hover{background:#f5a800;transform:translateY(-1px);box-shadow:0 6px 20px rgba(254,187,2,0.4);}
.login-note{text-align:center;margin-top:12px;font-size:13px;color:var(--muted);}
.login-note a{color:var(--primary);font-weight:700;}
.alert-err{background:#ffebee;color:#c62828;padding:10px 14px;border-radius:10px;font-size:13px;font-weight:600;margin-bottom:14px;display:flex;align-items:center;gap:8px;}
.pay-dropdown-wrap{position:relative;margin-bottom:16px;}
.pay-dropdown-btn{display:flex;align-items:center;gap:9px;width:100%;padding:11px 14px;border:2px solid var(--border);border-radius:10px;background:white;cursor:pointer;font-family:'Nunito',sans-serif;font-size:15px;font-weight:600;color:var(--text);transition:border-color 0.2s;}
.pay-dropdown-btn:hover,.pay-dropdown-btn.open{border-color:var(--primary);}
.pay-dropdown-menu{position:absolute;top:calc(100% + 4px);left:0;right:0;background:white;border:2px solid var(--primary);border-radius:12px;box-shadow:0 8px 24px rgba(0,0,0,0.12);overflow:hidden;z-index:999;opacity:0;transform:translateY(-6px);pointer-events:none;transition:opacity 0.2s,transform 0.2s;}
.pay-dropdown-menu.show{opacity:1;transform:translateY(0);pointer-events:auto;}
.pay-opt{display:flex;align-items:center;gap:10px;padding:10px 14px;cursor:pointer;font-size:14px;font-weight:700;color:var(--text);transition:background 0.15s;}
.pay-opt:hover{background:#f5f8ff;}
.pay-opt.selected{background:#eef4ff;color:var(--primary);}
.pay-icon{width:26px;height:26px;border-radius:6px;display:flex;align-items:center;justify-content:center;font-size:13px;flex-shrink:0;}
.moverlay{display:none;position:fixed;inset:0;background:rgba(10,22,50,0.65);z-index:99999;align-items:center;justify-content:center;backdrop-filter:blur(6px);}
.moverlay.show{display:flex;}
.mbox{background:white;border-radius:24px;max-width:460px;width:94%;box-shadow:0 32px 80px rgba(0,0,0,0.28);transform:translateY(40px) scale(0.95);opacity:0;transition:transform 0.35s cubic-bezier(.34,1.56,.64,1),opacity 0.3s;overflow:hidden;}
.mbox.open{transform:translateY(0) scale(1);opacity:1;}
.exp-reward-box{display:flex;align-items:center;gap:12px;background:linear-gradient(135deg,#fffbea,#fff8d6);border:2px solid #fde68a;border-radius:14px;padding:13px 16px;margin-bottom:16px;position:relative;overflow:hidden;}
.exp-reward-box::before{content:'';position:absolute;right:-20px;top:-20px;width:80px;height:80px;border-radius:50%;background:rgba(255,198,46,.12);pointer-events:none;}
.exp-reward-icon{width:40px;height:40px;border-radius:11px;background:linear-gradient(135deg,#f5a800,#ffc62e);display:flex;align-items:center;justify-content:center;flex-shrink:0;box-shadow:0 3px 10px rgba(245,168,0,.35);}
.exp-reward-label{font-size:11px;color:#92400e;font-weight:700;margin-bottom:2px;}
.exp-reward-pts{font-size:18px;font-weight:900;color:#ff6b00;line-height:1;}
.exp-reward-pts span{font-size:12px;color:#b8860b;font-weight:700;}
.exp-reward-note{font-size:11px;color:#a16207;margin-top:1px;}
@media(max-width:768px){.content-grid{grid-template-columns:1fr;}.booking-box{position:static;}}
</style>
</head>
<body>

<nav class="navbar-custom navbar navbar-expand-lg" id="mainNavbar">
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
        <a class="nav-back ms-auto" href="${not empty referer ? referer : 'MainController?action=entertainment'}">
            <i class="fa-solid fa-arrow-left"></i> Quay lại
        </a>
    </div>
</nav>

<div class="page-wrapper">
    <div class="content-grid">
        <!-- LEFT -->
        <div>
            <img src="${pageContext.request.contextPath}/images/EntertainmentImages/${entertainment.imageUrl}"
                 class="hero-img" onerror="this.src='https://via.placeholder.com/800x360?text=No+Image'">
            <div class="ent-title">${entertainment.name}</div>
            <div class="ent-address"><i class="fa-solid fa-location-dot" style="color:var(--primary)"></i>${entertainment.address}</div>
            <div class="stats-row">
                <span class="rating-badge"><i class="fa-solid fa-star"></i> ${entertainment.rating}</span>
                <span class="stat-item"><c:choose><c:when test="${entertainment.reviewCount>=1000}"><fmt:formatNumber value="${entertainment.reviewCount/1000}" maxFractionDigits="1"/>k+</c:when><c:otherwise>${entertainment.reviewCount}</c:otherwise></c:choose> đánh giá</span>
                <span class="stat-item" style="color:#2ecc71;"><i class="fa-solid fa-circle-check"></i> <c:choose><c:when test="${entertainment.bookedCount>=1000}"><fmt:formatNumber value="${entertainment.bookedCount/1000}" maxFractionDigits="1"/>k+</c:when><c:otherwise>${entertainment.bookedCount}</c:otherwise></c:choose> đã đặt</span>
            </div>
            <div class="info-card">
                <h3><i class="fa-solid fa-circle-info" style="color:var(--primary)"></i> Mô tả</h3>
                <p style="color:var(--muted);font-size:15px;line-height:1.7;">${entertainment.description}</p>
            </div>
            <div class="info-card">
                <h3><i class="fa-solid fa-list-check" style="color:var(--primary)"></i> Dịch vụ bao gồm</h3>
                <div class="feature-item"><i class="fa-solid fa-check"></i>${entertainment.feature1}</div>
                <div class="feature-item"><i class="fa-solid fa-check"></i>${entertainment.feature2}</div>
            </div>
        </div>

        <!-- RIGHT: booking box -->
        <div>
            <div class="booking-box">
                <div class="price-display">Giá từ</div>
                <div class="price-big"><fmt:formatNumber value="${entertainment.price}" type="number" groupingUsed="true"/> đ <span>/ người</span></div>

                <c:if test="${not empty param.error}">
                    <div class="alert-err"><i class="fa-solid fa-circle-xmark"></i> Đặt vé thất bại, vui lòng thử lại.</div>
                </c:if>

                <form action="MyTicketsController" method="post" id="bookForm">
                    <input type="hidden" name="entertainmentID" value="${entertainment.entertainmentID}">
                    <input type="hidden" id="hdVisitDate"  name="visitDate"     value="">
                    <input type="hidden" id="hdQuantity"   name="quantity"      value="1">
                    <input type="hidden" id="hdPayMethod"  name="paymentMethod" value="BANKING">
                    <input type="hidden" id="hdExpPoints"  name="expPoints"     value="0">
                </form>

                <div class="section-label">Chọn ngày tham quan</div>
                <div style="margin-bottom:16px;">
                    <input type="text" id="visitDatePicker" placeholder="Chọn ngày..." readonly class="flatpickr-input">
                </div>

                <div class="section-label">Số lượng vé</div>
                <div class="qty-box">
                    <button type="button" class="qty-btn" onclick="changeQty(-1)">−</button>
                    <input type="number" id="qtyInput" value="1" min="1" max="20" class="qty-num" readonly>
                    <button type="button" class="qty-btn" onclick="changeQty(1)">+</button>
                </div>

                <div class="section-label">Phương thức thanh toán</div>
                <div class="pay-dropdown-wrap" id="entPayWrap">
                    <button class="pay-dropdown-btn" id="entPayBtn" type="button" onclick="toggleEntPay()">
                        <span id="entPayIcon" class="pay-icon" style="background:#3b82f6;">🏦</span>
                        <span id="entPayLabel">Chuyển khoản</span>
                        <i class="fa-solid fa-chevron-down" id="entPayChev" style="font-size:10px;margin-left:auto;color:#888;transition:transform 0.2s;"></i>
                    </button>
                    <div class="pay-dropdown-menu" id="entPayMenu">
                        <div class="pay-opt selected" onclick="pickEntPay('BANKING','Chuyển khoản','🏦','#3b82f6')">
                            <span class="pay-icon" style="background:#3b82f6;">🏦</span>Chuyển khoản
                        </div>
                        <div class="pay-opt" onclick="pickEntPay('MOMO','MoMo',null,'#ae2070')">
                            <span class="pay-icon" style="background:#ae2070;"><svg width="16" height="16" viewBox="0 0 40 40" fill="none"><circle cx="12" cy="20" r="7" fill="white"/><circle cx="28" cy="20" r="7" fill="white"/><circle cx="12" cy="20" r="3.5" fill="#ae2070"/><circle cx="28" cy="20" r="3.5" fill="#ae2070"/></svg></span>MoMo
                        </div>
                        <div class="pay-opt" onclick="pickEntPay('ZALOPAY','ZaloPay',null,'#0068ff')">
                            <span class="pay-icon" style="background:#0068ff;"><svg width="16" height="14" viewBox="0 0 40 34" fill="none"><path d="M4 26L14 8h6L10 26H4z" fill="white"/><path d="M16 26L26 8h6L22 26h-6z" fill="white" opacity="0.7"/><path d="M28 26L36 12v14H28z" fill="white" opacity="0.5"/></svg></span>ZaloPay
                        </div>
                    </div>
                </div>

                <div class="total-row">
                    <span class="total-label">Tổng cộng</span>
                    <span class="total-price" id="totalDisplay"><fmt:formatNumber value="${entertainment.price}" type="number" groupingUsed="true"/> đ</span>
                </div>

                <div class="exp-reward-box">
                    <div class="exp-reward-icon">
                        <i class="fa-solid fa-crown" style="color:white;font-size:16px"></i>
                    </div>
                    <div style="flex:1">
                        <div class="exp-reward-label">Điểm EXP nhận được khi đặt vé này</div>
                        <div class="exp-reward-pts" id="expRewardPts">
                            +<fmt:formatNumber value="${entertainment.price / 1000}" type="number" maxFractionDigits="0"/> <span>điểm EXP</span>
                        </div>
                        <div class="exp-reward-note">1.000đ = 1 điểm &nbsp;·&nbsp; Cộng sau khi xác nhận</div>
                    </div>
                </div>

                <%-- ✅ Badge giảm giá theo rank --%>
                <c:if test="${sessionScope.user.expPoints >= 15000}">
                <div style="background:linear-gradient(135deg,#e8f5e9,#f0fdf4);border:1.5px solid #a5d6a7;border-radius:12px;padding:11px 14px;margin-bottom:12px;display:flex;align-items:center;gap:10px;">
                    <div style="width:34px;height:34px;border-radius:9px;background:linear-gradient(135deg,#22c55e,#16a34a);display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                        <i class="fa-solid fa-tag" style="color:white;font-size:14px;"></i>
                    </div>
                    <div>
                        <div style="font-size:11px;font-weight:800;color:#16a34a;margin-bottom:1px;">
                            Ưu đãi
                            <c:choose>
                                <c:when test="${sessionScope.user.expPoints >= 25000}">Vương miện Vàng 👑</c:when>
                                <c:otherwise>Vương miện Bạc 🥈</c:otherwise>
                            </c:choose>
                        </div>
                        <div style="font-size:13px;font-weight:900;color:#15803d;">
                            Giảm
                            <c:choose>
                                <c:when test="${sessionScope.user.expPoints >= 25000}">10%</c:when>
                                <c:otherwise>5%</c:otherwise>
                            </c:choose>
                            tổng đơn hàng
                        </div>
                    </div>
                </div>
                </c:if>

                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <button type="button" class="btn-book" onclick="openEntQr()">
                            <i class="fa-solid fa-qrcode"></i> Tiến hành thanh toán
                        </button>
                    </c:when>
                    <c:otherwise>
                        <button type="button" class="btn-book" onclick="window.location.href='login.jsp'">
                            <i class="fa-solid fa-right-to-bracket"></i> Đăng nhập để đặt
                        </button>
                        <div class="login-note"><a href="login.jsp">Đăng nhập</a> để đặt vé</div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<!-- QR MODAL -->
<div class="moverlay" id="entQrModal" onclick="if(event.target===this)closeEntQr()">
    <div class="mbox" id="entQrBox">
        <div id="entQrHeader" style="background:linear-gradient(135deg,#3b82f6,#1a6fde);padding:16px 20px;display:flex;align-items:center;gap:10px;">
            <span id="entQrIcon" style="font-size:22px;">🏦</span>
            <div>
                <div id="entQrTitle" style="font-size:15px;font-weight:900;color:white;">Chuyển khoản</div>
                <div style="font-size:11px;color:rgba(255,255,255,0.75);">Quét mã QR để hoàn tất</div>
            </div>
            <button onclick="closeEntQr()" style="margin-left:auto;background:rgba(255,255,255,0.2);border:none;cursor:pointer;width:28px;height:28px;border-radius:50%;color:white;font-size:15px;display:flex;align-items:center;justify-content:center;">&times;</button>
        </div>
        <div style="padding:20px 24px 20px;text-align:center;">
            <!-- ✅ VietQR full width — không clip -->
            <img id="entQrImage"
                 src=""
                 style="width:100%;max-width:340px;height:auto;display:block;margin:0 auto 16px;border-radius:16px;box-shadow:0 4px 24px rgba(0,0,0,0.13);" alt="QR">
            <div style="background:#f8faff;border-radius:12px;padding:14px 16px;margin-bottom:14px;text-align:left;border:1px solid #e8f0fe;">
                <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:8px;">
                    <span style="font-size:13px;color:#888;font-weight:700;">Số tiền</span>
                    <span id="entQrAmt" style="font-size:17px;font-weight:900;color:#ff6b00;"></span>
                </div>
                <div style="display:flex;justify-content:space-between;align-items:flex-start;">
                    <span style="font-size:13px;color:#888;font-weight:700;white-space:nowrap;margin-right:8px;">Nội dung</span>
                    <span id="entQrContent" style="font-size:13px;font-weight:700;color:#1a1a2e;text-align:right;word-break:break-word;"></span>
                </div>
            </div>
            <div style="display:flex;gap:10px;">
                <button onclick="closeEntQr()" style="flex:1;padding:13px;border:2px solid #e5e7eb;border-radius:12px;background:white;font-family:'Nunito',sans-serif;font-size:13px;font-weight:700;cursor:pointer;color:#e53935;" onmouseover="this.style.borderColor='#e53935'" onmouseout="this.style.borderColor='#e5e7eb'">
                    <i class="fa-solid fa-xmark me-1"></i>Huỷ
                </button>
                <button onclick="confirmEntQr()" style="flex:2;padding:13px;border:none;border-radius:12px;background:linear-gradient(135deg,#22c55e,#16a34a);font-family:'Nunito',sans-serif;font-size:13px;font-weight:800;cursor:pointer;color:white;display:flex;align-items:center;justify-content:center;gap:7px;box-shadow:0 4px 14px rgba(34,197,94,0.35);" onmouseover="this.style.transform='translateY(-2px)'" onmouseout="this.style.transform=''">
                    <i class="fa-solid fa-circle-check"></i>Xác nhận đã chuyển khoản
                </button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>
<script src="https://npmcdn.com/flatpickr/dist/l10n/vn.js"></script>
<script>
var unitPrice = ${entertainment.price};
var entPayVal = 'BANKING';

flatpickr("#visitDatePicker",{
    locale:"vn", minDate:"today", dateFormat:"Y-m-d", disableMobile:true,
    onChange:function(dates,str){ document.getElementById('hdVisitDate').value=str; updateTotal(); }
});

function changeQty(d){
    var el=document.getElementById('qtyInput');
    var v=Math.min(20,Math.max(1,(parseInt(el.value)||1)+d));
    el.value=v;
    document.getElementById('hdQuantity').value=v;
    updateTotal();
    updateExpReward();
}

function updateTotal(){
    var qty=parseInt(document.getElementById('qtyInput').value)||1;
    document.getElementById('totalDisplay').textContent=(qty*unitPrice).toLocaleString('vi-VN')+' đ';
}

function updateExpReward(){
    var qty=parseInt(document.getElementById('qtyInput').value)||1;
    var pts=Math.floor(qty*unitPrice/1000);
    var el=document.getElementById('expRewardPts');
    if(el) el.innerHTML='+'+pts.toLocaleString('vi-VN')+' <span>điểm EXP</span>';
    document.getElementById('hdExpPoints').value=pts;
}

// ✅ Hàm tạo VietQR động — MB Bank STK 0984643093
function buildVietQREnt(entName, qty, amount) {
    var userId  = '${sessionScope.user.userID}';
    var short   = entName.toUpperCase().replace(/\s+/g,'').substring(0,12);
    var content = 'KH' + userId + ' thanh toan VE' + qty + ' ' + short;
    return 'https://img.vietqr.io/image/970422-0984643093-compact2.png'
         + '?amount='      + Math.round(amount)
         + '&addInfo='     + encodeURIComponent(content)
         + '&accountName=' + encodeURIComponent('AU-DELA BOOKING');
}

// ✅ Discount rate từ rank EXP
var userExpPoints = ${not empty sessionScope.user ? sessionScope.user.expPoints : 0};
var discountRate  = userExpPoints >= 25000 ? 0.10 : userExpPoints >= 15000 ? 0.05 : 0.0;

function applyDiscount(amount) {
    return Math.round(amount * (1 - discountRate) / 1000) * 1000;
}

// Payment dropdown
var payIcons={
    'MOMO':'<svg width="16" height="16" viewBox="0 0 40 40" fill="none"><circle cx="12" cy="20" r="7" fill="white"/><circle cx="28" cy="20" r="7" fill="white"/><circle cx="12" cy="20" r="3.5" fill="#ae2070"/><circle cx="28" cy="20" r="3.5" fill="#ae2070"/></svg>',
    'ZALOPAY':'<svg width="16" height="14" viewBox="0 0 40 34" fill="none"><path d="M4 26L14 8h6L10 26H4z" fill="white"/><path d="M16 26L26 8h6L22 26h-6z" fill="white" opacity="0.7"/><path d="M28 26L36 12v14H28z" fill="white" opacity="0.5"/></svg>'
};
function toggleEntPay(){
    var m=document.getElementById('entPayMenu'),c=document.getElementById('entPayChev');
    var open=m.classList.toggle('show');
    c.style.transform=open?'rotate(180deg)':'';
    document.getElementById('entPayBtn').classList.toggle('open',open);
}
function pickEntPay(val,label,emoji,color){
    entPayVal=val;
    document.getElementById('hdPayMethod').value=val;
    var ic=document.getElementById('entPayIcon');
    ic.style.background=color;
    ic.innerHTML=emoji?emoji:(payIcons[val]||'');
    document.getElementById('entPayLabel').textContent=label;
    document.querySelectorAll('#entPayMenu .pay-opt').forEach(function(o){o.classList.remove('selected');});
    event.currentTarget.classList.add('selected');
    toggleEntPay();
}
document.addEventListener('click',function(e){
    if(!e.target.closest('#entPayWrap')){
        document.getElementById('entPayMenu').classList.remove('show');
        document.getElementById('entPayBtn').classList.remove('open');
        document.getElementById('entPayChev').style.transform='';
    }
});

var headerBg={'BANKING':'linear-gradient(135deg,#3b82f6,#1a6fde)','MOMO':'linear-gradient(135deg,#ae2070,#d63884)','ZALOPAY':'linear-gradient(135deg,#0068ff,#0050cc)'};
var headerIcons={'BANKING':'🏦','MOMO':'💜','ZALOPAY':'🔵'};
var headerLabels={'BANKING':'Chuyển khoản','MOMO':'MoMo','ZALOPAY':'ZaloPay'};

function openEntQr(){
    var date=document.getElementById('visitDatePicker').value;
    if(!date){alert('Vui lòng chọn ngày tham quan!');return;}

    var qty      = parseInt(document.getElementById('qtyInput').value)||1;
    var rawTotal = qty * unitPrice;
    // ✅ Áp discount theo rank EXP
    var total    = applyDiscount(rawTotal);
    var totalFmt = total.toLocaleString('vi-VN') + ' đ';
    if (discountRate > 0) {
        totalFmt += ' (giảm ' + (discountRate*100) + '%)';
    }

    // ✅ Cập nhật totalPrice hidden input để backend nhận đúng giá
    var hdTotal = document.getElementById('hdTotalPrice');
    if (hdTotal) hdTotal.value = total;

    // ✅ Tạo nội dung chuyển khoản
    var rawName  = '${entertainment.name}';
    var shortName= rawName.toUpperCase().replace(/\s+/g,'').substring(0,12);
    var userId   = '${sessionScope.user.userID}';
    var content  = 'KH' + userId + ' thanh toan VE' + qty + ' ' + shortName;

    // ✅ Set QR động VietQR — dùng giá SAU discount
    document.getElementById('entQrImage').src = buildVietQREnt(rawName, qty, total);

    // Cập nhật header & thông tin modal
    document.getElementById('entQrHeader').style.background = headerBg[entPayVal]||headerBg['BANKING'];
    document.getElementById('entQrIcon').textContent  = headerIcons[entPayVal]||'🏦';
    document.getElementById('entQrTitle').textContent = headerLabels[entPayVal]||'Chuyển khoản';
    document.getElementById('entQrAmt').textContent   = totalFmt;
    document.getElementById('entQrContent').textContent = content;

    updateExpReward();

    var modal=document.getElementById('entQrModal'),box=document.getElementById('entQrBox');
    modal.classList.add('show');
    setTimeout(function(){box.classList.add('open');},10);
}

function closeEntQr(){
    var box=document.getElementById('entQrBox');
    box.classList.remove('open');
    setTimeout(function(){document.getElementById('entQrModal').classList.remove('show');},320);
}

function confirmEntQr(){
    localStorage.setItem('pendingTicket_ts', Date.now().toString());
    localStorage.setItem('pendingTicket_label', '${entertainment.name}');
    closeEntQr();
    setTimeout(function(){document.getElementById('bookForm').submit();},350);
}

window.addEventListener('scroll',function(){document.getElementById('mainNavbar').classList.toggle('scrolled',window.scrollY>20);});
updateExpReward();
</script>
</body>
</html>
