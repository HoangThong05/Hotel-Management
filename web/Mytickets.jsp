<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<fmt:setLocale value="vi_VN"/>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Lịch sử mua vé – Au-Delà</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
:root{--primary:#1a6fde;--accent:#febb02;--text:#1a1a2e;--muted:#6b7280;--border:#e5e7eb;--danger:#e53935;}
*{box-sizing:border-box;}
body{font-family:'Nunito',sans-serif;background:#f0f4fa;color:var(--text);background-image:linear-gradient(135deg,#a0bde8 0%,#001e50 40%,#0d2b6b 70%,#1a3a7a 100%);background-attachment:fixed;min-height:100vh;}
.navbar-custom{background:rgba(0,30,80,0.35);backdrop-filter:blur(16px);border-bottom:1px solid rgba(255,255,255,0.12);position:fixed;top:0;width:100%;z-index:9999;transition:background 0.3s;padding:4px 0;overflow:visible;}
.navbar-custom.scrolled{background:rgba(0,30,80,0.85);}
.navbar-brand{padding:0;display:flex;align-items:center;overflow:visible;}
.navbar-logo{height:56px;width:auto;transition:transform .32s cubic-bezier(.34,1.56,.64,1);}
.navbar-brand:hover .navbar-logo{transform:scale(1.07);filter:brightness(1.2);}
.page-wrapper{max-width:860px;margin:0 auto;padding:88px 20px 48px;}
.page-title{font-size:22px;font-weight:900;margin-bottom:20px;display:flex;align-items:center;gap:10px;color:white;}
.page-title i{color:#8ee0ff;}
.alert-success-bar{background:rgba(46,204,113,0.2);color:#a8f0c6;border:1px solid rgba(46,204,113,0.3);padding:10px 16px;border-radius:10px;font-weight:700;font-size:13px;margin-bottom:18px;display:flex;align-items:center;gap:8px;}
.ticket-card{background:white;border-radius:14px;padding:16px 20px;box-shadow:0 2px 10px rgba(0,0,0,0.06);margin-bottom:12px;display:flex;align-items:center;gap:16px;transition:box-shadow 0.2s,transform 0.15s;}
.ticket-card:hover{box-shadow:0 6px 20px rgba(0,0,0,0.10);transform:translateY(-1px);}
.ticket-card.cancelled{opacity:0.6;}
.ticket-icon{width:52px;height:52px;border-radius:12px;display:flex;align-items:center;justify-content:center;font-size:26px;flex-shrink:0;}
.ticket-info{flex:1;min-width:0;}
.ticket-name{font-size:15px;font-weight:800;color:var(--text);margin-bottom:3px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;}
.ticket-address{font-size:12px;color:var(--muted);margin-bottom:6px;display:flex;align-items:center;gap:4px;}
.ticket-meta{display:flex;flex-wrap:wrap;gap:10px;}
.meta-item{font-size:12px;color:var(--muted);font-weight:600;display:flex;align-items:center;gap:4px;}
.meta-item i{color:var(--primary);font-size:11px;}
.ticket-right{display:flex;flex-direction:column;align-items:flex-end;gap:8px;flex-shrink:0;}
.ticket-price{font-size:17px;font-weight:900;color:#ff6b00;white-space:nowrap;}
.ticket-id{font-size:11px;color:#bbb;font-weight:600;}
.support-code{font-size:11px;font-weight:800;color:#1a6fde;background:#eef4ff;border:1px solid #bfdbfe;padding:2px 8px;border-radius:6px;letter-spacing:.5px;cursor:pointer;transition:background .2s;}
.support-code:hover{background:#dbeafe;}
.support-code-label{font-size:10px;color:#9ca3af;font-weight:600;margin-right:3px;}
.badge-pending{background:#fff3cd;color:#856404;font-size:11px;font-weight:700;padding:3px 10px;border-radius:20px;}
.badge-confirmed{background:#d1e7dd;color:#0a3622;font-size:11px;font-weight:700;padding:3px 10px;border-radius:20px;}
.badge-cancelled{background:#f8d7da;color:#842029;font-size:11px;font-weight:700;padding:3px 10px;border-radius:20px;}
.badge-completed{background:#cfe2ff;color:#084298;font-size:11px;font-weight:700;padding:3px 10px;border-radius:20px;}
.btn-action{padding:5px 14px;border-radius:7px;font-family:'Nunito',sans-serif;font-size:12px;font-weight:700;cursor:pointer;border:none;transition:all 0.2s;}
.btn-cancel{padding:5px 14px;background:transparent;color:var(--danger);border:1.5px solid #fecdd3;border-radius:7px;font-family:'Nunito',sans-serif;font-size:12px;font-weight:700;cursor:pointer;transition:all 0.2s;}
.btn-cancel:hover{background:#fff5f5;border-color:var(--danger);}
.btn-review-act{background:linear-gradient(135deg,#febb02,#f5a800);color:#1a1a2e;}
.btn-review-act:hover{transform:translateY(-1px);box-shadow:0 4px 10px rgba(254,187,2,0.4);}
/* Countdown */
.countdown-area{display:none;align-items:center;gap:8px;background:#fff8e1;border:1.5px solid #fde68a;border-radius:10px;padding:5px 12px;font-size:12px;font-weight:800;color:#92400e;}
.cd-timer{font-size:13px;font-weight:900;color:#d97706;font-variant-numeric:tabular-nums;}
.review-area{display:none;}
.empty-state{text-align:center;padding:50px 20px;background:white;border-radius:16px;box-shadow:0 2px 12px rgba(0,0,0,0.06);}
.empty-state i{font-size:48px;color:#ddd;margin-bottom:14px;display:block;}
.empty-state p{color:var(--muted);font-size:15px;font-weight:600;margin-bottom:18px;}
/* Modal */
.moverlay{display:none;position:fixed;inset:0;background:rgba(10,22,50,0.65);z-index:99999;align-items:center;justify-content:center;backdrop-filter:blur(6px);}
.moverlay.show{display:flex;}
.mbox{background:white;border-radius:24px;max-width:420px;width:92%;box-shadow:0 32px 80px rgba(0,0,0,0.28);transform:translateY(40px) scale(0.95);opacity:0;transition:transform 0.35s cubic-bezier(.34,1.56,.64,1),opacity 0.3s;overflow:hidden;}
.mbox.open{transform:translateY(0) scale(1);opacity:1;}
.star-btn{font-size:30px;cursor:pointer;color:#ddd;transition:color 0.12s,transform 0.12s;line-height:1;user-select:none;}
@keyframes slideUp{from{opacity:0;transform:translateX(-50%) translateY(20px)}to{opacity:1;transform:translateX(-50%) translateY(0)}}
</style>
</head>
<body>
<nav class="navbar-custom navbar navbar-dark navbar-expand-lg" id="mainNavbar">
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
        <a href="MainController?action=home" style="color:rgba(255,255,255,0.8);font-size:14px;font-weight:600;text-decoration:none;padding:6px 14px;border-radius:8px;border:1px solid rgba(255,255,255,0.25);margin-left:auto;" onmouseover="this.style.background='rgba(255,255,255,0.12)'" onmouseout="this.style.background='transparent'">
            <i class="fa-solid fa-house"></i> Trang chủ
        </a>
    </div>
</nav>

<div class="page-wrapper">
    <div class="page-title"><i class="fa-solid fa-ticket"></i> Lịch sử mua vé vui chơi</div>

    <c:if test="${not empty successMsg}">
        <div class="alert-success-bar"><i class="fa-solid fa-circle-check"></i> ${successMsg}</div>
    </c:if>

    <c:choose>
        <c:when test="${empty tickets}">
            <div class="empty-state">
                <i class="fa-solid fa-ticket"></i>
                <p>Bạn chưa có vé nào</p>
                <a href="MainController?action=entertainment" style="display:inline-flex;align-items:center;gap:8px;padding:10px 24px;background:var(--primary);color:white;border-radius:10px;font-weight:700;font-size:14px;text-decoration:none;"><i class="fa-solid fa-compass"></i> Khám phá ngay</a>
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach var="t" items="${tickets}">
                <c:set var="isCancelled" value="${t.status == 'CANCELLED'}"/>
                <div class="ticket-card ${isCancelled ? 'cancelled' : ''}"
                     id="ticket-${t.ticketBookingID}"
                     data-cancelled="${isCancelled}"
                     data-createdat="${t.createdAt}"
                     data-name="${fn:toLowerCase(t.entertainmentName)}"
                     data-entid="${t.entertainmentID}"
                     data-status="${t.status}"
                     data-paystatus="${t.paymentStatus}">

                    <div class="ticket-icon" id="icon-${t.ticketBookingID}"></div>

                    <div class="ticket-info">
                        <div class="ticket-name">${t.entertainmentName}</div>
                        <div class="ticket-address"><i class="fa-solid fa-location-dot"></i> ${t.entertainmentAddress}</div>
                        <div class="ticket-meta">
                            <span class="meta-item"><i class="fa-regular fa-calendar"></i>${t.visitDate}</span>
                            <span class="meta-item"><i class="fa-solid fa-users"></i>${t.quantity} vé</span>
                            <span class="meta-item"><i class="fa-solid fa-credit-card"></i>${t.paymentMethod}</span>
                            <span class="meta-item"><i class="fa-regular fa-clock"></i>${t.createdAt}</span>
                        </div>
                    </div>

                    <div class="ticket-right">
                        <div>
                            <div class="ticket-price"><fmt:formatNumber value="${t.totalPrice}" type="number" groupingUsed="true"/> đ</div>
                            <div class="ticket-id">#${t.ticketBookingID}</div>
                            <div style="margin-top:4px;">
                              <span class="support-code-label">Mã hỗ trợ:</span>
                              <span class="support-code" title="Click để copy" onclick="copyCode(this)">KH${sessionScope.user.userID}E${t.entertainmentID}T${t.ticketBookingID}</span>
                            </div>
                        </div>
                        <div style="display:flex;flex-direction:column;align-items:flex-end;gap:5px;">
                            <c:choose>
                                <c:when test="${t.status=='PENDING'}"><span class="badge-pending">⏳ Chờ xác nhận</span></c:when>
                                <c:when test="${t.status=='CONFIRMED'}"><span class="badge-confirmed">✅ Đã xác nhận</span></c:when>
                                <c:when test="${t.status=='CANCELLED'}"><span class="badge-cancelled">❌ Đã hủy</span></c:when>
                                <c:when test="${t.status=='COMPLETED'}"><span class="badge-completed">🎉 Hoàn thành</span></c:when>
                            </c:choose>
                            <c:choose>
                                <c:when test="${t.paymentStatus=='PAID'}"><span class="badge-confirmed" style="background:#d1e7dd;color:#0a3622;">💳 Đã thanh toán</span></c:when>
                                <c:when test="${t.paymentStatus=='UNPAID'}"><span class="badge-pending">💰 Chưa thanh toán</span></c:when>
                            </c:choose>

                            <div style="display:flex;flex-direction:column;align-items:flex-end;gap:5px;">
                                <%-- PENDING: countdown, sau đó đánh giá --%>
                                <c:if test="${t.status=='PENDING'}">
                                    <div class="countdown-area">
                                        <i class="fa-solid fa-clock-rotate-left"></i>
                                        <span>Đang xác nhận</span>
                                        <span class="cd-timer">10:00</span>
                                    </div>
                                    <div class="review-area" style="display:none;">
                                        <button type="button" class="btn-action btn-review-act"
                                            onclick="openReview(${t.entertainmentID},'${t.entertainmentName}',${t.ticketBookingID})">
                                            ⭐ Đánh giá
                                        </button>
                                    </div>
                                    <%-- ✅ ĐÃ SỬA: truyền ticketBookingID vào showTicketPaidWarning --%>
                                    <button class="btn-cancel"
                                        onclick="showTicketPaidWarning('${t.ticketBookingID}')">Hủy vé</button>
                                </c:if>
                                <%-- CONFIRMED: đánh giá + cảnh báo hủy --%>
                                <c:if test="${t.status=='CONFIRMED'}">
                                    <div class="review-area">
                                        <button type="button" class="btn-action btn-review-act"
                                            onclick="openReview(${t.entertainmentID},'${t.entertainmentName}',${t.ticketBookingID})">
                                            ⭐ Đánh giá
                                        </button>
                                    </div>
                                    <%-- ✅ ĐÃ SỬA: truyền ticketBookingID vào showTicketPaidWarning --%>
                                    <button class="btn-cancel"
                                        onclick="showTicketPaidWarning('${t.ticketBookingID}')">Hủy vé</button>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>

<!-- MODAL ĐÁNH GIÁ -->
<div class="moverlay" id="reviewModal" onclick="if(event.target===this)closeReview()">
    <div class="mbox" id="reviewBox">
        <div style="background:linear-gradient(135deg,#003580,#1a6fde);padding:18px 22px;display:flex;align-items:center;gap:12px;">
            <div style="width:38px;height:38px;background:rgba(255,255,255,0.15);border-radius:10px;display:flex;align-items:center;justify-content:center;"><i class="fa-solid fa-star" style="color:#febb02;font-size:17px;"></i></div>
            <div><div style="font-size:16px;font-weight:900;color:white;">Đánh giá hoạt động</div><div id="rvEntName" style="font-size:12px;color:rgba(255,255,255,0.7);"></div></div>
            <button onclick="closeReview()" style="margin-left:auto;background:rgba(255,255,255,0.15);border:none;cursor:pointer;width:28px;height:28px;border-radius:50%;color:white;font-size:16px;display:flex;align-items:center;justify-content:center;">&times;</button>
        </div>
        <div style="padding:22px 24px;">
            <div style="text-align:center;font-size:13px;font-weight:700;color:#6b7280;margin-bottom:10px;">Chọn số điểm (1 – 10)</div>
            <div style="display:flex;justify-content:center;gap:3px;margin-bottom:4px;">
                <span class="star-btn" data-v="1" onclick="pickStar(1)">★</span><span class="star-btn" data-v="2" onclick="pickStar(2)">★</span>
                <span class="star-btn" data-v="3" onclick="pickStar(3)">★</span><span class="star-btn" data-v="4" onclick="pickStar(4)">★</span>
                <span class="star-btn" data-v="5" onclick="pickStar(5)">★</span>
            </div>
            <div style="display:flex;justify-content:center;gap:3px;margin-bottom:12px;">
                <span class="star-btn" data-v="6" onclick="pickStar(6)">★</span><span class="star-btn" data-v="7" onclick="pickStar(7)">★</span>
                <span class="star-btn" data-v="8" onclick="pickStar(8)">★</span><span class="star-btn" data-v="9" onclick="pickStar(9)">★</span>
                <span class="star-btn" data-v="10" onclick="pickStar(10)">★</span>
            </div>
            <div id="rvLabel" style="text-align:center;font-size:13px;font-weight:800;color:#aaa;margin-bottom:16px;">Chưa chọn</div>
            <div style="display:flex;gap:10px;">
                <button onclick="closeReview()" style="flex:1;padding:12px;border:2px solid #e5e7eb;border-radius:12px;background:white;font-family:'Nunito',sans-serif;font-size:14px;font-weight:700;cursor:pointer;color:#6b7280;">Bỏ qua</button>
                <button id="rvSubmit" onclick="submitReview()" disabled style="flex:2;padding:12px;border:none;border-radius:12px;background:#e5e7eb;font-family:'Nunito',sans-serif;font-size:14px;font-weight:800;cursor:not-allowed;color:#aaa;transition:all 0.2s;display:flex;align-items:center;justify-content:center;gap:7px;">
                    <i class="fa-solid fa-paper-plane"></i> Gửi đánh giá
                </button>
            </div>
        </div>
    </div>
</div>

<form id="rvForm" action="MainController" method="post" style="display:none;">
    <input type="hidden" name="action" value="reviewEntertainment">
    <input type="hidden" id="rvEntId" name="hotelId" value="">
    <input type="hidden" id="rvTicketId" name="bookingId" value="">
    <input type="hidden" id="rvRating" name="rating" value="">
</form>

<!-- MODAL HỦY KHI ĐÃ XÁC NHẬN -->
<div class="moverlay" id="ticketPaidModal" onclick="if(event.target===this)closeTicketPaidWarning()">
    <div class="mbox" id="ticketPaidBox">
        <div style="background:linear-gradient(135deg,#e53935,#ff6b35);padding:18px 22px;display:flex;align-items:center;gap:12px;">
            <div style="width:38px;height:38px;background:rgba(255,255,255,0.15);border-radius:10px;display:flex;align-items:center;justify-content:center;"><i class="fa-solid fa-triangle-exclamation" style="color:white;font-size:17px;"></i></div>
            <div style="font-size:16px;font-weight:900;color:white;">Không thể hủy vé</div>
            <button onclick="closeTicketPaidWarning()" style="margin-left:auto;background:rgba(255,255,255,0.15);border:none;cursor:pointer;width:28px;height:28px;border-radius:50%;color:white;font-size:16px;display:flex;align-items:center;justify-content:center;">&times;</button>
        </div>
        <div style="padding:22px 24px;text-align:center;">
            <div style="font-size:40px;margin-bottom:12px;">💳</div>
            <div style="font-size:15px;font-weight:800;color:#1a1a2e;margin-bottom:8px;">Bạn đã thanh toán cho vé này</div>
            <div style="font-size:13px;color:#6b7280;line-height:1.6;margin-bottom:18px;">Nếu muốn hủy, vui lòng liên hệ bộ phận hỗ trợ để được hoàn tiền theo chính sách.</div>
            <div style="display:flex;gap:10px;">
                <button onclick="closeTicketPaidWarning()" style="flex:1;padding:12px;border:2px solid #e5e7eb;border-radius:12px;background:white;font-family:'Nunito',sans-serif;font-size:14px;font-weight:700;cursor:pointer;color:#6b7280;">Đóng</button>
                <%-- ✅ ĐÃ SỬA: dùng JS redirect thay vì href cứng, truyền ticketId động --%>
                <button type="button" onclick="goToTicketSupport()"
                    style="flex:2;padding:12px;border:none;border-radius:12px;background:linear-gradient(135deg,#e53935,#ff6b35);font-family:'Nunito',sans-serif;font-size:14px;font-weight:800;cursor:pointer;color:white;display:flex;align-items:center;justify-content:center;gap:7px;box-shadow:0 4px 14px rgba(229,57,53,0.35);">
                    <i class="fa-solid fa-headset"></i> Cần hỗ trợ
                </button>
            </div>
        </div>
    </div>
</div>

<script>
var CONFIRM_DELAY = 10 * 60 * 1000;

window.addEventListener('DOMContentLoaded', function() {
    // Icon mapping
    var iconMap=[
        {keys:['công viên','vinwonders','park','vui chơi','giải trí'],icon:'🎡',bg:'#e8f5e9',color:'#2e7d32'},
        {keys:['cáp treo','cable','gondola'],icon:'🚡',bg:'#e3f2fd',color:'#1565c0'},
        {keys:['biển','beach','đảo','island','vịnh','lặn'],icon:'🏖️',bg:'#fff8e1',color:'#f57f17'},
        {keys:['bảo tàng','museum','di tích','lịch sử'],icon:'🏛️',bg:'#f3e5f5',color:'#6a1b9a'},
        {keys:['thú','zoo','safari','động vật'],icon:'🦁',bg:'#fce4ec',color:'#c62828'},
        {keys:['núi','hill','mountain','đỉnh','langbiang','fansipan'],icon:'⛰️',bg:'#f1f8e9',color:'#558b2f'},
        {keys:['spa','suối','khoáng','nóng','i-resort'],icon:'💆',bg:'#e0f7fa',color:'#00695c'},
        {keys:['chùa','đền','tháp','temple'],icon:'🛕',bg:'#fdf3e7',color:'#a0522d'},
        {keys:['show','rối','ca nhạc','nghệ thuật'],icon:'🎭',bg:'#ede7f6',color:'#4527a0'},
        {keys:['chợ','nổi','market'],icon:'🛶',bg:'#e8f5e9',color:'#2e7d32'}
    ];
    function getIcon(name){var n=name.toLowerCase();for(var i=0;i<iconMap.length;i++)for(var j=0;j<iconMap[i].keys.length;j++)if(n.indexOf(iconMap[i].keys[j])!==-1)return iconMap[i];return{icon:'🎫',bg:'#f0f4f8',color:'#1a6fde'};}

    document.querySelectorAll('.ticket-card').forEach(function(card){
        var name=card.getAttribute('data-name')||'';
        var id=card.id.replace('ticket-','');
        var info=getIcon(name);
        var box=document.getElementById('icon-'+id);
        if(box){box.style.background=info.bg;box.style.color=info.color;box.textContent=info.icon;}
    });

    // Ẩn vé đã hủy quá 30 phút
    var HIDE_AFTER = 30*60*1000;
    document.querySelectorAll('.ticket-card').forEach(function(card){
        if(card.getAttribute('data-cancelled')!=='true') return;
        var str=card.getAttribute('data-createdat')||'';
        var t=new Date(str.replace(' ','T').replace(/\.\d+$/,'')).getTime();
        if(isNaN(t)){card.style.display='none';return;}
        var elapsed=Date.now()-t;
        if(elapsed>=HIDE_AFTER){card.style.display='none';}
        else{setTimeout(function(){card.style.opacity='0';card.style.transition='opacity 0.5s';setTimeout(function(){card.style.display='none';},500);},HIDE_AFTER-elapsed);}
    });

    // Countdown cho vé PENDING (giống my_bookings: check paymentStatus=PAID)
    document.querySelectorAll('.ticket-card').forEach(function(card){
        var payStatus    = card.getAttribute('data-paystatus') || '';
        var createdAtStr = card.getAttribute('data-createdat') || '';
        var cdArea       = card.querySelector('.countdown-area');
        var rvArea       = card.querySelector('.review-area');
        if(!cdArea || payStatus !== 'PAID') return;

        var normalized = createdAtStr.replace(' ','T').replace(/\.\d+$/,'');
        var createdMs  = new Date(normalized).getTime();
        if(isNaN(createdMs)){
            cdArea.style.display='none';
            if(rvArea){rvArea.style.display='flex';restoreReviewed(card);}
            return;
        }
        var elapsed = Date.now() - createdMs;
        if(elapsed >= CONFIRM_DELAY){
            cdArea.style.display='none';
            if(rvArea){rvArea.style.display='flex';restoreReviewed(card);}
            var sb=card.querySelector('.badge-pending');
            if(sb){sb.className='badge-confirmed';sb.textContent='✅ Đã xác nhận';}
            // ✅ Đã quá 10p khi load trang → gọi API confirm + cộng EXP
            var tid=card.id.replace('ticket-','');
            confirmTicketAndEXP(tid);
        } else {
            cdArea.style.display='flex';
            if(rvArea)rvArea.style.display='none';
            startCountdown(cdArea,rvArea,createdMs,card);
        }
    });

    // Khôi phục đã đánh giá
    document.querySelectorAll('.ticket-card').forEach(function(card){
        var tid=card.id.replace('ticket-','');
        if(localStorage.getItem('reviewed_ticket_'+tid)){
            markTicketReviewed(tid);
            var rvArea=card.querySelector('.review-area');
            if(rvArea)rvArea.style.display='flex';
            var cdArea=card.querySelector('.countdown-area');
            if(cdArea)cdArea.style.display='none';
        }
    });

    var pendingTs=localStorage.getItem('pendingTicket_ts');
    if(pendingTs&&(Date.now()-parseInt(pendingTs))<30000){
        showToast('<i class="fa-solid fa-clock-rotate-left me-2"></i> Đang xác nhận thanh toán — vui lòng chờ 10 phút');
    }
    localStorage.removeItem('pendingTicket_ts');
    localStorage.removeItem('pendingTicket_label');
});

function restoreReviewed(card){
    var tid=card.id.replace('ticket-','');
    if(localStorage.getItem('reviewed_ticket_'+tid))markTicketReviewed(tid);
}

function markTicketReviewed(tid){
    var card=document.getElementById('ticket-'+tid);
    if(!card)return;
    var rvArea=card.querySelector('.review-area');
    if(rvArea){
        var btn=rvArea.querySelector('button');
        if(btn){btn.disabled=true;btn.textContent='✅ Đã đánh giá';btn.style.background='#f0f5ff';btn.style.color='#1a6fde';btn.style.border='1.5px solid #c7d8fa';btn.style.cursor='default';btn.onclick=null;}
    }
}

function startCountdown(cdArea, rvArea, createdMs, card) {
    if(!cdArea) return;
    var timerEl=cdArea.querySelector('.cd-timer');
    var iv=setInterval(function(){
        var left=Math.max(0,CONFIRM_DELAY-(Date.now()-createdMs));
        var m=Math.floor(left/60000);
        var s=Math.floor((left%60000)/1000);
        if(timerEl)timerEl.textContent=m+':'+(s<10?'0':'')+s;
        if(left<=0){
            clearInterval(iv);
            cdArea.style.display='none';
            if(rvArea){rvArea.style.display='flex';restoreReviewed(card);}
            var sb=card.querySelector('.badge-pending');
            if(sb){sb.className='badge-confirmed';sb.textContent='✅ Đã xác nhận';}
            // ✅ Gọi API confirm + cộng EXP
            var tid=card.id.replace('ticket-','');
            confirmTicketAndEXP(tid);
        }
    },1000);
}

function confirmTicketAndEXP(ticketId) {
    fetch('MainController?action=updateTicketBooking', {
        method: 'POST',
        headers: {'Content-Type':'application/x-www-form-urlencoded'},
        body: 'ticketId=' + ticketId
    }).catch(function(e){ console.log('confirmTicket err:', e); });
}

function copyCode(el){
    navigator.clipboard.writeText(el.textContent).then(function(){
        var orig=el.textContent;
        el.textContent='✓ Đã copy!';
        el.style.background='#dcfce7';
        el.style.color='#16a34a';
        setTimeout(function(){el.textContent=orig;el.style.background='';el.style.color='';},1500);
    }).catch(function(){
        // Fallback nếu clipboard API không hỗ trợ
        var ta=document.createElement('textarea');
        ta.value=el.textContent;
        document.body.appendChild(ta);
        ta.select();
        document.execCommand('copy');
        document.body.removeChild(ta);
        var orig=el.textContent;
        el.textContent='✓ Đã copy!';
        setTimeout(function(){el.textContent=orig;},1500);
    });
}
function showToast(msg){
    var t=document.createElement('div');
    t.style.cssText='position:fixed;bottom:24px;left:50%;transform:translateX(-50%);background:linear-gradient(135deg,#1a6fde,#003580);color:white;padding:14px 22px;border-radius:14px;font-family:Nunito,sans-serif;font-size:14px;font-weight:700;z-index:999999;box-shadow:0 8px 24px rgba(0,0,0,0.25);display:flex;align-items:center;gap:10px;';
    t.innerHTML=msg;document.body.appendChild(t);
    setTimeout(function(){t.style.opacity='0';t.style.transition='opacity 0.5s';setTimeout(function(){t.remove();},500);},5000);
}

/* ✅ ĐÃ SỬA: lưu ticketId khi mở modal, dùng để redirect sang support */
var _currentPaidTicketId = '';

function showTicketPaidWarning(ticketId) {
    _currentPaidTicketId = ticketId;
    openM('ticketPaidModal','ticketPaidBox');
}

function goToTicketSupport() {
    window.location.href = 'customer_support.jsp?bookingId=' + _currentPaidTicketId;
}

function closeTicketPaidWarning(){closeM('ticketPaidModal','ticketPaidBox');}

/* Review */
var rvStar=0,rvEnt=0,rvTicket=0;
var rvLabels=['','😞 Rất tệ','😕 Tệ','😐 Trung bình','🙂 Khá','😊 Tốt','😄 Khá tốt','😁 Tốt lắm','🤩 Rất tốt','⭐ Xuất sắc','🏆 Hoàn hảo!'];
function openReview(eid,ename,tid){
    rvEnt=eid;rvTicket=tid;rvStar=0;
    document.getElementById('rvEntName').textContent=ename;
    pickStar(0);
    openM('reviewModal','reviewBox');
}
function closeReview(){closeM('reviewModal','reviewBox');}
function pickStar(v){
    rvStar=v;
    document.querySelectorAll('.star-btn').forEach(function(s){var sv=parseInt(s.getAttribute('data-v'));if(sv<=v){s.style.color='#febb02';s.style.transform='scale(1.2)';}else{s.style.color='#ddd';s.style.transform='';}});
    var lbl=document.getElementById('rvLabel'),btn=document.getElementById('rvSubmit');
    if(v>0){lbl.textContent=v+'/10 – '+(rvLabels[v]||'');lbl.style.color='#1a6fde';btn.disabled=false;btn.style.background='linear-gradient(135deg,#febb02,#f5a800)';btn.style.color='#1a1a2e';btn.style.cursor='pointer';}
    else{lbl.textContent='Chưa chọn';lbl.style.color='#aaa';btn.disabled=true;btn.style.background='#e5e7eb';btn.style.color='#aaa';btn.style.cursor='not-allowed';}
}
function submitReview(){
    if(!rvStar)return;
    document.getElementById('rvEntId').value=rvEnt;
    document.getElementById('rvTicketId').value=rvTicket;
    document.getElementById('rvRating').value=rvStar;
    localStorage.setItem('reviewed_ticket_'+rvTicket, '1');
    markTicketReviewed(rvTicket);
    closeReview();
    setTimeout(function(){document.getElementById('rvForm').submit();},350);
}

function openM(mid,bid){var m=document.getElementById(mid),b=document.getElementById(bid);m.classList.add('show');setTimeout(function(){b.classList.add('open');},10);}
function closeM(mid,bid){var b=document.getElementById(bid);b.classList.remove('open');setTimeout(function(){document.getElementById(mid).classList.remove('show');},320);}
window.addEventListener('scroll',function(){document.getElementById('mainNavbar').classList.toggle('scrolled',window.scrollY>20);});
</script>
</body>
</html>
