<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!doctype html>
<html>
<head>
<meta charset="UTF-8">
<title>Staff Dashboard – Au-Delà</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
*,*::before,*::after{box-sizing:border-box;}
body{font-family:"Nunito",sans-serif;margin:0;background:#f0f4fa;min-height:100vh;}
.topbar{background:linear-gradient(135deg,#001e50,#003580);padding:14px 32px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:999;box-shadow:0 2px 20px rgba(0,30,80,.3);}
.topbar-brand{font-size:21px;font-weight:900;color:#ffc62e;text-decoration:none;display:flex;align-items:center;gap:9px;}
.topbar-right{display:flex;align-items:center;gap:10px;}
.topbar-user{color:rgba(255,255,255,.85);font-size:14px;font-weight:700;display:flex;align-items:center;gap:7px;}
.topbar-avatar{width:32px;height:32px;border-radius:50%;background:linear-gradient(135deg,#febb02,#ff8c00);display:flex;align-items:center;justify-content:center;font-size:13px;font-weight:900;color:#003580;}
.btn-tb{display:inline-flex;align-items:center;gap:6px;padding:8px 18px;border-radius:9px;font-size:13px;font-weight:800;text-decoration:none;transition:all .2s;border:none;cursor:pointer;font-family:"Nunito",sans-serif;}
.btn-tb-outline{background:rgba(255,255,255,.1);color:white;border:1.5px solid rgba(255,255,255,.3);}
.btn-tb-outline:hover{background:rgba(255,255,255,.2);color:white;transform:translateY(-1px);}
.btn-tb-gold{background:linear-gradient(135deg,#ffc62e,#ff8c00);color:#003580;font-weight:900;}
.btn-tb-gold:hover{box-shadow:0 4px 16px rgba(255,198,46,.45);transform:translateY(-1px);}
/* HERO */
.hero{background:linear-gradient(135deg,#001e50 0%,#003580 50%,#0055b3 100%);padding:40px 0 48px;position:relative;overflow:hidden;}
.hero::before{content:"";position:absolute;inset:0;background:radial-gradient(ellipse 70% 90% at 80% 50%,rgba(255,198,46,.13) 0%,transparent 70%);}
.hero::after{content:"";position:absolute;bottom:-1px;left:0;right:0;height:40px;background:#f0f4fa;clip-path:ellipse(55% 100% at 50% 100%);}
.hero-inner{position:relative;z-index:1;}
.hero-badge{display:inline-flex;align-items:center;gap:8px;background:rgba(255,198,46,.18);border:1px solid rgba(255,198,46,.4);color:#ffc62e;font-size:11px;font-weight:800;padding:5px 14px;border-radius:100px;letter-spacing:1.2px;text-transform:uppercase;margin-bottom:14px;}
.hero-title{font-size:32px;font-weight:900;color:white;margin:0 0 8px;}
.hero-title span{color:#ffc62e;}
.hero-sub{color:rgba(255,255,255,.65);font-size:15px;margin:0;}
.hero-user{margin-top:16px;display:flex;align-items:center;gap:10px;}
.hero-user-avatar{width:44px;height:44px;border-radius:50%;background:linear-gradient(135deg,#febb02,#ff8c00);display:flex;align-items:center;justify-content:center;font-size:18px;font-weight:900;color:#003580;border:3px solid rgba(255,255,255,.3);}
.hero-user-name{color:white;font-size:16px;font-weight:800;}
.hero-user-role{color:rgba(255,255,255,.6);font-size:12px;font-weight:600;}
/* BODY */
.page-body{padding:36px 0 60px;}
/* MODULE CARDS */
.module-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:20px;margin-bottom:28px;}@media(max-width:1100px){.module-grid{grid-template-columns:repeat(2,1fr);}}@media(max-width:600px){.module-grid{grid-template-columns:1fr;}}
.module-card{background:white;border-radius:18px;box-shadow:0 4px 24px rgba(0,30,80,.08);border:1.5px solid #e8edf5;overflow:hidden;transition:box-shadow .3s,transform .3s;animation:fadeInUp .4s ease both;}
.module-card:hover{box-shadow:0 12px 40px rgba(0,30,80,.15);transform:translateY(-4px);}
.module-card-top{height:6px;}
.mc-blue .module-card-top{background:linear-gradient(90deg,#1a6fde,#0055b3);}
.mc-green .module-card-top{background:linear-gradient(90deg,#16a34a,#15803d);}
.mc-purple .module-card-top{background:linear-gradient(90deg,#7c3aed,#5b21b6);}
.mc-amber .module-card-top{background:linear-gradient(90deg,#d97706,#b45309);}
.module-card-body{padding:22px 24px 24px;display:flex;flex-direction:column;height:calc(100% - 6px);}
.module-icon{width:48px;height:48px;border-radius:13px;display:flex;align-items:center;justify-content:center;font-size:20px;margin-bottom:14px;}
.mi-blue{background:linear-gradient(135deg,#dbeafe,#bfdbfe);color:#1e40af;}
.mi-green{background:linear-gradient(135deg,#dcfce7,#bbf7d0);color:#14532d;}
.mi-purple{background:linear-gradient(135deg,#ede9fe,#ddd6fe);color:#5b21b6;}
.mi-amber{background:linear-gradient(135deg,#fef3c7,#fde68a);color:#78350f;}
.module-title{font-size:17px;font-weight:900;color:#0a1a3e;margin-bottom:6px;}
.module-desc{font-size:13px;color:#6b7280;line-height:1.6;margin-bottom:16px;flex:1;}
.module-note{font-size:11px;color:#9ca3af;margin-top:8px;display:flex;align-items:center;gap:5px;}
.btn-module{display:flex;align-items:center;justify-content:center;gap:8px;width:100%;padding:11px;border-radius:10px;font-size:14px;font-weight:800;text-decoration:none;transition:all .2s;border:none;cursor:pointer;font-family:"Nunito",sans-serif;}
.btn-module-blue{background:linear-gradient(135deg,#1a6fde,#0055b3);color:white;box-shadow:0 4px 14px rgba(26,111,222,.3);}
.btn-module-blue:hover{box-shadow:0 6px 20px rgba(26,111,222,.45);color:white;transform:translateY(-1px);}
.btn-module-green{background:linear-gradient(135deg,#16a34a,#15803d);color:white;box-shadow:0 4px 14px rgba(22,163,74,.3);}
.btn-module-green:hover{box-shadow:0 6px 20px rgba(22,163,74,.45);color:white;transform:translateY(-1px);}
.btn-module-purple{background:linear-gradient(135deg,#7c3aed,#5b21b6);color:white;box-shadow:0 4px 14px rgba(124,58,237,.3);}
.btn-module-purple:hover{box-shadow:0 6px 20px rgba(124,58,237,.45);color:white;transform:translateY(-1px);}
.btn-module-amber{background:linear-gradient(135deg,#d97706,#b45309);color:white;box-shadow:0 4px 14px rgba(217,119,6,.3);}
.btn-module-amber:hover{box-shadow:0 6px 20px rgba(217,119,6,.45);color:white;transform:translateY(-1px);}
/* BOTTOM ROW */
.bottom-grid{display:grid;grid-template-columns:1fr 1fr;gap:20px;}
@media(max-width:768px){.bottom-grid{grid-template-columns:1fr;}}
/* QUICK ACTIONS */
.quick-card{background:white;border-radius:16px;box-shadow:0 4px 20px rgba(0,30,80,.07);border:1.5px solid #e8edf5;padding:24px;animation:fadeInUp .5s ease both;}
.quick-title{font-size:16px;font-weight:900;color:#0a1a3e;margin-bottom:4px;}
.quick-sub{font-size:13px;color:#9ca3af;margin-bottom:18px;}
.quick-btn{display:flex;align-items:center;gap:10px;padding:11px 16px;border-radius:10px;border:1.5px solid #e5e7eb;background:white;color:#374151;font-size:13px;font-weight:700;text-decoration:none;transition:all .2s;margin-bottom:8px;cursor:pointer;width:100%;}
.quick-btn:hover{border-color:#1a6fde;color:#1a6fde;background:#eef4ff;transform:translateX(4px);}
.quick-btn i{width:20px;text-align:center;}
.quick-btn.danger{color:#e53935;}
.quick-btn.danger:hover{border-color:#e53935;background:#fff5f5;}
/* RESPONSIBILITIES */
.resp-card{background:white;border-radius:16px;box-shadow:0 4px 20px rgba(0,30,80,.07);border:1.5px solid #e8edf5;padding:24px;animation:fadeInUp .55s ease both;}
.resp-title{font-size:16px;font-weight:900;color:#0a1a3e;margin-bottom:16px;display:flex;align-items:center;gap:8px;}
.resp-item{display:flex;align-items:flex-start;gap:10px;margin-bottom:10px;font-size:13px;color:#374151;}
.resp-item i{color:#1a6fde;margin-top:2px;flex-shrink:0;}
.resp-item.warn i{color:#e53935;}
@keyframes fadeInUp{from{opacity:0;transform:translateY(20px)}to{opacity:1;transform:translateY(0)}}
</style>
</head>
<body>

<div class="topbar">
  <a class="topbar-brand" href="staff.jsp">
    <i class="fa-solid fa-briefcase-clock"></i> Au-Delà Staff
  </a>
  <div class="topbar-right">
    <div class="topbar-user">
      <div class="topbar-avatar">${fn:substring(sessionScope.user.name,0,1)}</div>
      ${sessionScope.user.name}
    </div>
    <c:if test="${sessionScope.user.role == 'ADMIN'}">
        <a href="MainController?action=adminDashboard" class="btn-tb btn-tb-outline"><i class="fa-solid fa-shield-halved"></i> Admin</a>
    </c:if>
    <a href="MainController?action=logout" class="btn-tb btn-tb-gold"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
  </div>
</div>

<section class="hero">
  <div class="container hero-inner">
    <div class="hero-badge"><i class="fa-solid fa-user-tie"></i> STAFF PORTAL</div>
    <h1 class="hero-title">Staff <span>Dashboard</span></h1>
    <p class="hero-sub">Hỗ trợ vận hành, theo dõi booking và chăm sóc khách hàng</p>
    <div class="hero-user">
      <div class="hero-user-avatar">${fn:substring(sessionScope.user.name,0,1)}</div>
      <div>
        <div class="hero-user-name">${sessionScope.user.name}</div>
        <div class="hero-user-role"><i class="fa-solid fa-circle" style="font-size:7px;color:#4ade80;margin-right:5px"></i>Nhân viên đang hoạt động</div>
      </div>
    </div>
  </div>
</section>

<div class="page-body">
  <div class="container">

    <div class="module-grid">

      <%-- VIEW BOOKINGS --%>
      <div class="module-card mc-blue" style="animation-delay:.05s">
        <div class="module-card-top"></div>
        <div class="module-card-body">
          <div class="module-icon mi-blue"><i class="fa-solid fa-clipboard-list"></i></div>
          <div class="module-title">Danh sách đặt phòng</div>
          <div class="module-desc">Xem toàn bộ booking của khách hàng: thông tin check-in, CCCD, SĐT, trạng thái thanh toán.</div>
          <a href="MainController?action=viewBookingsStaff" class="btn-module btn-module-blue">
            <i class="fa-solid fa-list-check"></i> Xem Booking
          </a>
          <div class="module-note"><i class="fa-solid fa-circle-info"></i> Chỉ xem, không có quyền duyệt / từ chối</div>
        </div>
      </div>

      <%-- VIEW TICKETS --%>
      <div class="module-card mc-amber" style="animation-delay:.1s">
        <div class="module-card-top"></div>
        <div class="module-card-body">
          <div class="module-icon mi-amber"><i class="fa-solid fa-ticket"></i></div>
          <div class="module-title">Danh sách đặt vé</div>
          <div class="module-desc">Xem toàn bộ vé vui chơi đã đặt: tên khu giải trí, ngày tham quan, số lượng, trạng thái.</div>
          <a href="MainController?action=viewTicketsStaff" class="btn-module btn-module-amber">
            <i class="fa-solid fa-ticket"></i> Xem Vé đã đặt
          </a>
          <div class="module-note"><i class="fa-solid fa-circle-info"></i> Chỉ xem để hỗ trợ khách hàng</div>
        </div>
      </div>

      <%-- SEARCH ROOMS --%>
      <div class="module-card mc-green" style="animation-delay:.15s">
        <div class="module-card-top"></div>
        <div class="module-card-body">
          <div class="module-icon mi-green"><i class="fa-solid fa-magnifying-glass-location"></i></div>
          <div class="module-title">Tìm phòng trống</div>
          <div class="module-desc">Tra cứu khách sạn và phòng còn trống theo ngày để tư vấn khách hàng đặt phòng nhanh hơn.</div>
          <a href="MainController?action=searchAvailableRoomsStaff" class="btn-module btn-module-green">
            <i class="fa-solid fa-magnifying-glass"></i> Tìm phòng trống
          </a>
          <div class="module-note"><i class="fa-solid fa-circle-info"></i> Lọc theo ngày ở và thành phố</div>
        </div>
      </div>

      <%-- SUPPORT --%>
      <div class="module-card mc-purple" style="animation-delay:.2s">
        <div class="module-card-top"></div>
        <div class="module-card-body">
          <div class="module-icon mi-purple"><i class="fa-solid fa-headset"></i></div>
          <div class="module-title">Yêu cầu hỗ trợ</div>
          <div class="module-desc">Xem và phản hồi yêu cầu hỗ trợ từ khách hàng. Xử lý các vấn đề phát sinh nhanh chóng.</div>
          <a href="MainController?action=viewSupportRequests" class="btn-module btn-module-purple">
            <i class="fa-solid fa-comments"></i> Mở Support Requests
          </a>
          <div class="module-note"><i class="fa-solid fa-phone"></i> Hotline: 1900 1234</div>
        </div>
      </div>

    </div>

    <div class="bottom-grid">
      <%-- QUICK ACTIONS --%>
      <div class="quick-card">
        <div class="quick-title"><i class="fa-solid fa-bolt" style="color:#ffc62e;margin-right:7px"></i>Truy cập nhanh</div>
        <div class="quick-sub">Chức năng thường dùng</div>
        <a href="MainController?action=viewBookingsStaff" class="quick-btn"><i class="fa-solid fa-calendar-check" style="color:#1a6fde"></i> Danh sách đặt phòng</a>
        <a href="MainController?action=viewTicketsStaff" class="quick-btn"><i class="fa-solid fa-ticket" style="color:#d97706"></i> Danh sách đặt vé</a>
        <a href="MainController?action=searchAvailableRoomsStaff" class="quick-btn"><i class="fa-solid fa-bed" style="color:#16a34a"></i> Tìm phòng trống</a>
        <a href="MainController?action=viewSupportRequests" class="quick-btn"><i class="fa-solid fa-headset" style="color:#7c3aed"></i> Yêu cầu hỗ trợ</a>
        <a href="MainController?action=logout" class="quick-btn danger"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
      </div>

      <%-- RESPONSIBILITIES --%>
      <div class="resp-card">
        <div class="resp-title"><i class="fa-solid fa-clipboard-list" style="color:#1a6fde"></i> Trách nhiệm Staff</div>
        <div class="resp-item"><i class="fa-solid fa-check-circle"></i> Hỗ trợ khách xem thông tin booking & vé</div>
        <div class="resp-item"><i class="fa-solid fa-check-circle"></i> Kiểm tra SĐT, CCCD, trạng thái thanh toán</div>
        <div class="resp-item"><i class="fa-solid fa-check-circle"></i> Tra cứu phòng trống để tư vấn khách đặt</div>
        <div class="resp-item"><i class="fa-solid fa-check-circle"></i> Tiếp nhận & phản hồi yêu cầu hỗ trợ</div>
        <div class="resp-item"><i class="fa-solid fa-check-circle"></i> Hỗ trợ hotline / chăm sóc khách hàng</div>
        <div class="resp-item warn"><i class="fa-solid fa-xmark-circle"></i> Không có quyền duyệt hoặc từ chối booking</div>
      </div>
    </div>

  </div>
</div>
</body>
</html>