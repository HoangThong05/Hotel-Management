<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!doctype html>
<html>
<head>
<meta charset="UTF-8">
<title>Phòng trống – Au-Delà Staff</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
*,*::before,*::after{box-sizing:border-box;}
body{font-family:"Nunito",sans-serif;margin:0;background:#f0f4fa;min-height:100vh;}
.topbar{background:linear-gradient(135deg,#001e50,#003580);padding:12px 28px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:999;box-shadow:0 2px 16px rgba(0,30,80,.25);}
.topbar-brand{font-size:20px;font-weight:900;color:#ffc62e;text-decoration:none;display:flex;align-items:center;gap:8px;}
.topbar-right{display:flex;align-items:center;gap:10px;}
.topbar-user{color:rgba(255,255,255,.8);font-size:14px;font-weight:700;}
.btn-tb{display:inline-flex;align-items:center;gap:6px;padding:7px 16px;border-radius:8px;font-size:13px;font-weight:700;text-decoration:none;transition:all .2s;border:none;cursor:pointer;}
.btn-tb-outline{background:rgba(255,255,255,.1);color:white;border:1.5px solid rgba(255,255,255,.3);}
.btn-tb-outline:hover{background:rgba(255,255,255,.2);color:white;transform:translateY(-1px);}
.btn-tb-gold{background:linear-gradient(135deg,#ffc62e,#ff8c00);color:#003580;font-weight:800;}
.btn-tb-gold:hover{box-shadow:0 4px 14px rgba(255,198,46,.4);transform:translateY(-1px);}
.hero{background:linear-gradient(135deg,#001e50 0%,#003580 50%,#0055b3 100%);padding:32px 0 36px;position:relative;overflow:hidden;}
.hero::before{content:"";position:absolute;inset:0;background:radial-gradient(ellipse 60% 80% at 80% 50%,rgba(255,198,46,.1) 0%,transparent 70%);}
.hero-inner{position:relative;z-index:1;}
.hero-badge{display:inline-flex;align-items:center;gap:8px;background:rgba(255,198,46,.18);border:1px solid rgba(255,198,46,.4);color:#ffc62e;font-size:11px;font-weight:800;padding:4px 12px;border-radius:100px;letter-spacing:1px;text-transform:uppercase;margin-bottom:12px;}
.hero-title{font-size:28px;font-weight:900;color:white;margin:0 0 5px;}
.hero-title span{color:#ffc62e;}
.hero-sub{color:rgba(255,255,255,.65);font-size:14px;margin:0;}
.page-body{padding:28px 0 60px;}
/* SEARCH FORM */
.search-card{background:white;border-radius:14px;box-shadow:0 4px 20px rgba(0,30,80,.08);border:1.5px solid #e8edf5;overflow:hidden;margin-bottom:24px;animation:fadeInUp .4s ease both;}
.search-card-header{background:linear-gradient(135deg,#f0f4ff,#e8eeff);padding:14px 22px;border-bottom:1px solid #e0eaff;display:flex;align-items:center;gap:8px;}
.search-card-title{font-size:14px;font-weight:800;color:#374151;}
.search-form{padding:20px 22px;display:grid;grid-template-columns:1fr 1fr 2fr auto;gap:14px;align-items:end;}
@media(max-width:768px){.search-form{grid-template-columns:1fr 1fr;}}
.field-label{font-size:12px;font-weight:800;color:#374151;margin-bottom:5px;}
.field-input{width:100%;border:1.5px solid #e5e7eb;border-radius:8px;padding:10px 13px;font-size:14px;font-family:"Nunito",sans-serif;font-weight:600;outline:none;transition:border-color .2s,box-shadow .2s;}
.field-input:focus{border-color:#1a6fde;box-shadow:0 0 0 3px rgba(26,111,222,.1);}
.btn-search{display:inline-flex;align-items:center;gap:8px;background:linear-gradient(135deg,#1a6fde,#0055b3);color:white;font-family:"Nunito",sans-serif;font-weight:800;font-size:14px;padding:10px 24px;border-radius:10px;border:none;cursor:pointer;transition:all .2s;box-shadow:0 4px 14px rgba(26,111,222,.3);white-space:nowrap;}
.btn-search:hover{transform:translateY(-1px);box-shadow:0 6px 20px rgba(26,111,222,.4);}
/* RESULT HEADER */
.result-header{display:flex;align-items:center;justify-content:space-between;margin-bottom:14px;flex-wrap:wrap;gap:8px;}
.result-title{font-size:16px;font-weight:900;color:#0a1a3e;}
.result-count{background:#dbeafe;color:#1e40af;font-size:12px;font-weight:800;padding:4px 12px;border-radius:100px;}
/* ROOM CARDS GRID */
.rooms-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(300px,1fr));gap:16px;}
.room-card{background:white;border-radius:14px;box-shadow:0 2px 16px rgba(0,30,80,.07);border:1.5px solid #e8edf5;overflow:hidden;transition:box-shadow .25s,transform .25s;animation:fadeInUp .4s ease both;}
.room-card:hover{box-shadow:0 8px 32px rgba(0,30,80,.14);transform:translateY(-3px);}
.room-card-header{background:linear-gradient(135deg,#001e50,#003580);padding:14px 18px;display:flex;align-items:center;justify-content:space-between;}
.room-hotel{color:white;font-size:13px;font-weight:800;}
.room-number-badge{background:rgba(255,198,46,.25);border:1px solid rgba(255,198,46,.5);color:#ffc62e;font-size:12px;font-weight:900;padding:3px 10px;border-radius:100px;}
.room-card-body{padding:16px 18px;}
.room-city{font-size:12px;color:#9ca3af;font-weight:600;margin-bottom:4px;display:flex;align-items:center;gap:5px;}
.room-address{font-size:12px;color:#6b7280;margin-bottom:10px;display:flex;align-items:center;gap:5px;}
.room-meta{display:flex;align-items:center;justify-content:space-between;margin-top:8px;}
.room-type{background:#f0f4ff;color:#3730a3;font-size:12px;font-weight:800;padding:5px 12px;border-radius:8px;display:flex;align-items:center;gap:5px;}
.room-price{font-size:16px;font-weight:900;color:#0a1a3e;}
.room-price span{font-size:11px;color:#9ca3af;font-weight:600;}
/* EMPTY */
.empty-state{text-align:center;padding:50px 20px;background:white;border-radius:14px;box-shadow:0 2px 12px rgba(0,30,80,.06);}
.empty-icon{width:64px;height:64px;border-radius:50%;background:#f0f4fa;display:flex;align-items:center;justify-content:center;margin:0 auto 14px;}
/* NOTE */
.hotel-group{background:white;border-radius:14px;box-shadow:0 2px 16px rgba(0,30,80,.07);border:1.5px solid #e8edf5;overflow:hidden;margin-bottom:20px;animation:fadeInUp .4s ease both;}
.hotel-group-header{background:linear-gradient(135deg,#001e50,#003580);padding:14px 20px;display:flex;align-items:center;justify-content:space-between;}
.hotel-group-name{color:white;font-size:15px;font-weight:800;display:flex;align-items:center;gap:8px;}
.hotel-group-meta{display:flex;align-items:center;gap:12px;}
.hotel-city-tag{background:rgba(255,198,46,.2);border:1px solid rgba(255,198,46,.4);color:#ffc62e;font-size:11px;font-weight:700;padding:3px 10px;border-radius:100px;}
.hotel-addr-tag{color:rgba(255,255,255,.6);font-size:12px;display:flex;align-items:center;gap:5px;}
.hotel-room-count{background:rgba(255,255,255,.15);color:white;font-size:11px;font-weight:800;padding:3px 10px;border-radius:100px;}
.rooms-list{display:grid;grid-template-columns:repeat(auto-fill,minmax(200px,1fr));gap:0;border-top:1px solid #f0f0f0;}
.room-item{padding:14px 18px;border-right:1px solid #f0f0f0;border-bottom:1px solid #f0f0f0;transition:background .15s;}
.room-item:hover{background:#f8fbff;}
.room-item-num{font-size:13px;font-weight:800;color:#0a1a3e;margin-bottom:6px;display:flex;align-items:center;gap:7px;}
.room-item-num .num-badge{background:linear-gradient(135deg,#001e50,#003580);color:#ffc62e;font-size:11px;font-weight:900;padding:3px 10px;border-radius:6px;}
.room-item-type{background:#f0f4ff;color:#3730a3;font-size:11px;font-weight:700;padding:3px 9px;border-radius:6px;display:inline-block;margin-bottom:6px;}
.room-item-price{font-size:14px;font-weight:900;color:#0a1a3e;}
.room-item-price span{font-size:11px;color:#9ca3af;font-weight:500;}
.note-card{background:linear-gradient(135deg,#fffbeb,#fef3c7);border:1.5px solid #fde68a;border-radius:12px;padding:16px 20px;margin-top:20px;display:flex;gap:14px;align-items:flex-start;animation:fadeInUp .5s ease both;}
.note-icon{width:36px;height:36px;border-radius:50%;background:linear-gradient(135deg,#f59e0b,#d97706);display:flex;align-items:center;justify-content:center;flex-shrink:0;}
.note-icon i{color:white;font-size:15px;}
.note-title{font-size:14px;font-weight:800;color:#78350f;margin-bottom:6px;}
.note-list{margin:0;padding-left:16px;font-size:13px;color:#92400e;}
.note-list li{margin-bottom:4px;}
@keyframes fadeInUp{from{opacity:0;transform:translateY(16px)}to{opacity:1;transform:translateY(0)}}
</style>
</head>
<body>

<div class="topbar">
  <a class="topbar-brand" href="staff.jsp"><i class="fa-solid fa-hotel"></i> Au-Delà Staff</a>
  <div class="topbar-right">
    <span class="topbar-user"><i class="fa-solid fa-user-tie" style="margin-right:5px"></i>${sessionScope.user.name}</span>
    <c:choose>
      <c:when test="${sessionScope.user.role == 'ADMIN'}">
        <a href="MainController?action=adminDashboard" class="btn-tb btn-tb-outline"><i class="fa-solid fa-gauge"></i> Admin</a>
      </c:when>
      <c:otherwise>
        <a href="staff.jsp" class="btn-tb btn-tb-outline"><i class="fa-solid fa-gauge"></i> Dashboard</a>
      </c:otherwise>
    </c:choose>
    <a href="MainController?action=logout" class="btn-tb btn-tb-gold"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
  </div>
</div>

<section class="hero">
  <div class="container hero-inner">
    <div class="hero-badge"><i class="fa-solid fa-bed"></i> TRA CỨU PHÒNG TRỐNG</div>
    <h1 class="hero-title">Tìm <span>phòng trống</span></h1>
    <p class="hero-sub">Tra cứu để tư vấn và hỗ trợ khách hàng đặt phòng</p>
  </div>
</section>

<div class="page-body">
  <div class="container">

    <%-- SEARCH FORM — submit qua MainController --%>
    <div class="search-card">
      <div class="search-card-header">
        <i class="fa-solid fa-magnifying-glass" style="color:#1a6fde"></i>
        <span class="search-card-title">Tìm kiếm phòng trống</span>
      </div>
      <form action="MainController" method="get" class="search-form">
        <input type="hidden" name="action" value="searchRoomsStaff">
        <div>
          <div class="field-label"><i class="fa-regular fa-calendar" style="color:#1a6fde;margin-right:4px"></i>Check-in</div>
          <input type="date" name="checkIn" class="field-input" value="${checkIn}" required>
        </div>
        <div>
          <div class="field-label"><i class="fa-regular fa-calendar-check" style="color:#16a34a;margin-right:4px"></i>Check-out</div>
          <input type="date" name="checkOut" class="field-input" value="${checkOut}" required>
        </div>
        <div>
          <div class="field-label"><i class="fa-solid fa-location-dot" style="color:#e53935;margin-right:4px"></i>Thành phố</div>
          <input type="text" name="city" class="field-input" placeholder="VD: Hồ Chí Minh, Đà Nẵng, Hà Nội..."
                 value="${city}" list="cityList" autocomplete="off">
          <datalist id="cityList">
            <option value="Hồ Chí Minh">
            <option value="Nha Trang">
            <option value="Đà Lạt">
            <option value="Đà Nẵng">
            <option value="Phú Quốc">
            <option value="Hà Nội">
            <option value="Hội An">
            <option value="Huế">
            <option value="Sapa">
            <option value="Hạ Long">
            <option value="Cần Thơ">
            <option value="Ninh Bình">
            <option value="Quy Nhơn">
            <option value="Vũng Tàu">
            <option value="Phan Thiết">
            <option value="Phú Yên">
            <option value="Hà Giang">
            <option value="Mộc Châu">
            <option value="Côn Đảo">
            <option value="Cao Bằng">
          </datalist>
        </div>
        <button type="submit" class="btn-search">
          <i class="fa-solid fa-magnifying-glass"></i> Tìm kiếm
        </button>
      </form>
    </div>

    <c:if test="${not empty error}">
      <div class="alert alert-danger rounded-3 mb-4">${error}</div>
    </c:if>

    <c:if test="${not empty param.checkIn and not empty param.checkOut and empty rooms and empty error}">
      <div class="empty-state">
        <div class="empty-icon"><i class="fa-solid fa-bed" style="font-size:26px;color:#aab"></i></div>
        <h5 style="font-weight:800;color:#374151;">Không tìm thấy phòng trống</h5>
        <p style="font-size:13px;color:#9ca3af;">Thử thay đổi ngày hoặc thành phố khác.</p>
      </div>
    </c:if>

    <c:if test="${not empty rooms}">
      <div class="result-header">
        <span class="result-title"><i class="fa-solid fa-door-open" style="color:#1a6fde;margin-right:7px"></i>Kết quả tìm kiếm</span>
        <span class="result-count">${fn:length(rooms)} phòng trống</span>
      </div>

      <%-- Group theo khách sạn --%>
      <c:set var="prevHotel" value=""/>
      <c:forEach var="r" items="${rooms}" varStatus="vs">
        <%-- Mở group mới khi khách sạn thay đổi --%>
        <c:if test="${r.hotelName != prevHotel}">
          <%-- Đóng group trước (nếu không phải lần đầu) --%>
          <c:if test="${prevHotel != ''}">
            </div><%-- end rooms-list --%>
            </div><%-- end hotel-group --%>
          </c:if>
          <c:set var="prevHotel" value="${r.hotelName}"/>
          <%-- Đếm số phòng của khách sạn này --%>
          <div class="hotel-group" style="animation-delay:${vs.index * 0.05}s">
            <div class="hotel-group-header">
              <div class="hotel-group-name">
                <i class="fa-solid fa-hotel"></i> ${r.hotelName}
              </div>
              <div class="hotel-group-meta">
                <span class="hotel-city-tag"><i class="fa-solid fa-location-dot" style="font-size:10px"></i> ${r.city}</span>
                <span class="hotel-addr-tag"><i class="fa-solid fa-map-pin" style="font-size:10px"></i>${r.address}</span>
              </div>
            </div>
            <div class="rooms-list">
        </c:if>

        <%-- Room item --%>
        <div class="room-item">
          <div class="room-item-num">
            <span class="num-badge">Phòng ${r.roomNumber}</span>
          </div>
          <div><span class="room-item-type"><i class="fa-solid fa-bed" style="font-size:10px;margin-right:3px"></i>${r.roomTypeName}</span></div>
          <div class="room-item-price">
            <fmt:formatNumber value="${r.basePrice}" type="number" maxFractionDigits="0"/>₫
            <span>/ đêm</span>
          </div>
        </div>

        <%-- Đóng group cuối cùng --%>
        <c:if test="${vs.last}">
            </div><%-- end rooms-list --%>
          </div><%-- end hotel-group --%>
        </c:if>
      </c:forEach>
    </c:if>

    <div class="note-card" style="animation-delay:.3s">
      <div class="note-icon"><i class="fa-solid fa-circle-info"></i></div>
      <div>
        <div class="note-title">Lưu ý dành cho Staff</div>
        <ul class="note-list">
          <li>Staff có thể tìm phòng trống để tư vấn khách hàng.</li>
          <li>Staff chỉ hỗ trợ tra cứu, không có quyền duyệt booking.</li>
          <li>Kết hợp với Booking List để hỗ trợ khách nhanh hơn.</li>
        </ul>
      </div>
    </div>
  </div>
</div>
</body>
</html>