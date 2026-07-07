<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!doctype html>
<html>
<head>
<meta charset="UTF-8">
<title>Booking List – Au-Delà Staff</title>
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
/* STATS */
.stats-row{display:flex;gap:12px;margin-bottom:24px;flex-wrap:wrap;}
.stat-card{background:white;border-radius:12px;padding:14px 20px;flex:1;min-width:120px;box-shadow:0 2px 12px rgba(0,30,80,.06);border:1.5px solid #e8edf5;display:flex;align-items:center;gap:12px;animation:fadeInUp .4s ease both;}
.stat-icon{width:38px;height:38px;border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:17px;flex-shrink:0;}
.si-total{background:#f0f4ff;color:#3730a3;}
.si-booked{background:#dcfce7;color:#14532d;}
.si-pending{background:#fef3c7;color:#92400e;}
.si-cancelled{background:#fee2e2;color:#991b1b;}
.stat-num{font-size:20px;font-weight:900;color:#0a1a3e;line-height:1;}
.stat-label{font-size:12px;color:#9ca3af;font-weight:600;margin-top:2px;}
/* SEARCH */
.search-bar{background:white;border-radius:12px;padding:16px 20px;margin-bottom:20px;box-shadow:0 2px 12px rgba(0,30,80,.06);border:1.5px solid #e8edf5;display:flex;gap:10px;align-items:center;flex-wrap:wrap;}
.search-input{flex:1;min-width:200px;border:1.5px solid #e5e7eb;border-radius:8px;padding:9px 14px;font-size:14px;font-family:"Nunito",sans-serif;font-weight:600;outline:none;transition:border-color .2s;}
.search-input:focus{border-color:#1a6fde;box-shadow:0 0 0 3px rgba(26,111,222,.1);}
.filter-select{border:1.5px solid #e5e7eb;border-radius:8px;padding:9px 14px;font-size:13px;font-family:"Nunito",sans-serif;font-weight:700;outline:none;cursor:pointer;transition:border-color .2s;background:white;}
.filter-select:focus{border-color:#1a6fde;}
/* TABLE */
.table-wrap{background:white;border-radius:14px;box-shadow:0 2px 16px rgba(0,30,80,.07);border:1.5px solid #e8edf5;overflow:hidden;}
.table-header-bar{padding:16px 22px;border-bottom:1px solid #f0f0f0;display:flex;align-items:center;justify-content:space-between;}
.table-title{font-size:15px;font-weight:900;color:#0a1a3e;}
.table-count{font-size:13px;color:#9ca3af;font-weight:600;}
table{width:100%;border-collapse:collapse;}
thead tr{background:linear-gradient(135deg,#001e50,#003580);}
thead th{color:rgba(255,255,255,.9);font-size:11px;font-weight:800;text-transform:uppercase;letter-spacing:.6px;padding:13px 14px;white-space:nowrap;}
tbody tr{border-bottom:1px solid #f5f7fa;transition:background .15s,transform .15s;animation:fadeInUp .4s ease both;}
tbody tr:hover{background:#f8fbff;transform:translateX(2px);}
tbody tr:last-child{border-bottom:none;}
td{padding:13px 14px;font-size:13px;color:#374151;vertical-align:middle;}
.customer-name{font-weight:800;color:#0a1a3e;font-size:13px;}
.customer-email{font-size:11px;color:#9ca3af;}
.customer-meta{font-size:12px;color:#6b7280;font-weight:600;margin-top:2px;display:flex;gap:10px;flex-wrap:wrap;}
.customer-meta span{display:flex;align-items:center;gap:4px;}
.hotel-name{font-weight:700;color:#0a1a3e;}
.room-badge{background:#f0f4ff;color:#3730a3;font-size:11px;font-weight:800;padding:3px 9px;border-radius:6px;}
.type-badge{background:#f0fdf4;color:#14532d;font-size:11px;font-weight:700;padding:3px 9px;border-radius:6px;}
.date-cell{font-size:12px;font-weight:700;color:#374151;}
.amount-cell{font-weight:800;color:#0a1a3e;font-size:13px;}
/* STATUS BADGES */
.bs,.ps{padding:4px 10px;border-radius:100px;font-size:11px;font-weight:800;white-space:nowrap;}
.bs-booked{background:#dcfce7;color:#14532d;}
.bs-pending{background:#fef3c7;color:#92400e;}
.bs-cancelled,.bs-rejected{background:#fee2e2;color:#991b1b;}
.bs-completed{background:#dbeafe;color:#1e40af;}
.ps-paid{background:#dcfce7;color:#14532d;}
.ps-unpaid{background:#fef3c7;color:#92400e;}
.ps-cancelled{background:#f3f4f6;color:#6b7280;}
/* NOTE CARD */
.rank-badge{display:inline-flex;align-items:center;gap:4px;font-size:10px;font-weight:800;padding:2px 9px;border-radius:100px;margin-top:3px;}
.rank-member{background:linear-gradient(135deg,#e0eaff,#c7d8ff);color:#1e40af;}
.rank-bronze{background:linear-gradient(135deg,#cd7f32,#e8a96a);color:white;}
.rank-silver{background:linear-gradient(135deg,#757575,#bdbdbd);color:white;}
.rank-gold{background:linear-gradient(135deg,#f5a800,#ffc62e);color:#3d2000;}
.note-card{background:linear-gradient(135deg,#fffbeb,#fef3c7);border:1.5px solid #fde68a;border-radius:12px;padding:16px 20px;margin-top:20px;display:flex;gap:14px;align-items:flex-start;animation:fadeInUp .5s ease both;}
.note-icon{width:36px;height:36px;border-radius:50%;background:linear-gradient(135deg,#f59e0b,#d97706);display:flex;align-items:center;justify-content:center;flex-shrink:0;}
.note-icon i{color:white;font-size:15px;}
.note-title{font-size:14px;font-weight:800;color:#78350f;margin-bottom:6px;}
.note-list{margin:0;padding-left:16px;font-size:13px;color:#92400e;}
.note-list li{margin-bottom:4px;}
/* EMPTY */
.empty-state{text-align:center;padding:50px 20px;background:white;border-radius:14px;box-shadow:0 2px 12px rgba(0,30,80,.06);}
.empty-icon{width:64px;height:64px;border-radius:50%;background:#f0f4fa;display:flex;align-items:center;justify-content:center;margin:0 auto 14px;}
@keyframes fadeInUp{from{opacity:0;transform:translateY(16px)}to{opacity:1;transform:translateY(0)}}
</style>
</head>
<body>
<div class="topbar">
  <a class="topbar-brand" href="staff.jsp"><i class="fa-solid fa-headset"></i> Au-Delà Staff</a>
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
    <div class="hero-badge"><i class="fa-solid fa-calendar-check"></i> BOOKING MANAGEMENT</div>
    <h1 class="hero-title">Danh sách <span>đặt phòng</span></h1>
    <p class="hero-sub">Xem thông tin booking để hỗ trợ khách hàng</p>
  </div>
</section>

<div class="page-body">
  <div class="container">
    <c:if test="${not empty error}">
      <div class="alert alert-danger rounded-3 mb-4">${error}</div>
    </c:if>

    <%-- STATS --%>
    <div class="stats-row">
      <div class="stat-card" style="animation-delay:.05s">
        <div class="stat-icon si-total"><i class="fa-solid fa-list"></i></div>
        <div><div class="stat-num">${fn:length(bookings)}</div><div class="stat-label">Tổng booking</div></div>
      </div>
      <div class="stat-card" style="animation-delay:.1s">
        <div class="stat-icon si-booked"><i class="fa-solid fa-check-circle"></i></div>
        <div>
          <div class="stat-num"><c:set var="bc" value="0"/><c:forEach var="b" items="${bookings}"><c:if test="${b.status=='BOOKED'}"><c:set var="bc" value="${bc+1}"/></c:if></c:forEach>${bc}</div>
          <div class="stat-label">Đã xác nhận</div>
        </div>
      </div>
      <div class="stat-card" style="animation-delay:.15s">
        <div class="stat-icon si-pending"><i class="fa-solid fa-clock"></i></div>
        <div>
          <div class="stat-num"><c:set var="pc" value="0"/><c:forEach var="b" items="${bookings}"><c:if test="${b.status=='PENDING'}"><c:set var="pc" value="${pc+1}"/></c:if></c:forEach>${pc}</div>
          <div class="stat-label">Chờ duyệt</div>
        </div>
      </div>
      <div class="stat-card" style="animation-delay:.2s">
        <div class="stat-icon si-cancelled"><i class="fa-solid fa-xmark-circle"></i></div>
        <div>
          <div class="stat-num"><c:set var="cc" value="0"/><c:forEach var="b" items="${bookings}"><c:if test="${b.status=='CANCELLED'}"><c:set var="cc" value="${cc+1}"/></c:if></c:forEach>${cc}</div>
          <div class="stat-label">Đã hủy</div>
        </div>
      </div>
    </div>

    <%-- SEARCH --%>
    <div class="search-bar">
      <i class="fa-solid fa-magnifying-glass" style="color:#9ca3af"></i>
      <input class="search-input" type="text" id="searchInput" placeholder="Tìm theo tên, email, CCCD, khách sạn..." oninput="filterTable()">
      <select class="filter-select" id="filterStatus" onchange="filterTable()">
        <option value="">Tất cả trạng thái</option>
        <option value="BOOKED">✅ Đã xác nhận</option>
        <option value="PENDING">🕐 Chờ duyệt</option>
        <option value="CANCELLED">❌ Đã hủy</option>
        <option value="COMPLETED">🏁 Hoàn thành</option>
        <option value="REJECTED">🚫 Từ chối</option>
      </select>
      <select class="filter-select" id="filterPay" onchange="filterTable()">
        <option value="">Tất cả thanh toán</option>
        <option value="PAID">💚 Đã thanh toán</option>
        <option value="UNPAID">🟡 Chưa thanh toán</option>
      </select>
    </div>

    <%-- TABLE --%>
    <c:choose>
      <c:when test="${empty bookings}">
        <div class="empty-state">
          <div class="empty-icon"><i class="fa-solid fa-calendar-xmark" style="font-size:28px;color:#aab"></i></div>
          <h5 style="font-weight:800;color:#374151;">Chưa có booking nào</h5>
        </div>
      </c:when>
      <c:otherwise>
        <div class="table-wrap">
          <div class="table-header-bar">
            <span class="table-title"><i class="fa-solid fa-table-list" style="color:#1a6fde;margin-right:7px"></i>Danh sách booking</span>
            <span class="table-count" id="tableCount">${fn:length(bookings)} booking</span>
          </div>
          <div style="overflow-x:auto;">
            <table id="bookingTable">
              <thead>
                <tr>
                  <th>#</th><th>Khách hàng</th><th>Khách sạn</th>
                  <th>Phòng</th><th>Check-in</th><th>Check-out</th>
                  <th>Tổng tiền</th><th>Thanh toán</th><th>Trạng thái</th>
                </tr>
              </thead>
              <tbody>
                <c:forEach var="b" items="${bookings}" varStatus="vs">
                  <tr class="booking-row"
                      data-name="${fn:toLowerCase(b.customerName)}"
                      data-email="${fn:toLowerCase(b.customerEmail)}"
                      data-cccd="${b.customerCCCD}"
                      data-hotel="${fn:toLowerCase(b.hotelName)}"
                      data-status="${b.status}"
                      data-pay="${b.payment_status}"
                      style="animation-delay:${vs.index * 0.03}s">
                    <td><span style="font-weight:800;color:#6b7280;">#${b.BookingID}</span></td>
                    <td>
                      <div class="customer-name">${b.customerName}</div>
                      <div class="customer-email">${b.customerEmail}</div>
                      <div class="customer-meta">
                        <span><i class="fa-solid fa-phone"></i> <c:choose><c:when test="${not empty b.customerPhone}">${b.customerPhone}</c:when><c:otherwise>—</c:otherwise></c:choose></span>
                        <span><i class="fa-solid fa-id-card"></i> <c:choose><c:when test="${not empty b.customerCCCD}">${b.customerCCCD}</c:when><c:otherwise>—</c:otherwise></c:choose></span>
                      </div>
                      <c:choose>
                        <c:when test="${b.expPoints >= 4000}"><span class="rank-badge rank-gold"><i class="fa-solid fa-crown" style="font-size:9px"></i> Vương miện Vàng</span></c:when>
                        <c:when test="${b.expPoints >= 2500}"><span class="rank-badge rank-silver"><i class="fa-solid fa-crown" style="font-size:9px"></i> Vương miện Bạc</span></c:when>
                        <c:when test="${b.expPoints >= 1000}"><span class="rank-badge rank-bronze"><i class="fa-solid fa-crown" style="font-size:9px"></i> Vương miện Đồng</span></c:when>
                        <c:otherwise><span class="rank-badge rank-member"><i class="fa-solid fa-user" style="font-size:9px"></i> Thành viên</span></c:otherwise>
                      </c:choose>
                    </td>
                    <td><div class="hotel-name">${b.hotelName}</div></td>
                    <td>
                      <span class="room-badge">${b.room_number}</span><br>
                      <span class="type-badge" style="margin-top:4px;display:inline-block;">${b.roomTypeName}</span>
                    </td>
                    <td><div class="date-cell"><i class="fa-regular fa-calendar" style="color:#1a6fde;margin-right:4px"></i>${b.check_in}</div></td>
                    <td><div class="date-cell"><i class="fa-regular fa-calendar-check" style="color:#16a34a;margin-right:4px"></i>${b.check_out}</div></td>
                    <td><div class="amount-cell"><fmt:formatNumber value="${b.amount}" type="number" maxFractionDigits="0"/>₫</div></td>
                    <td>
                      <c:choose>
                        <c:when test="${b.payment_status == 'PAID'}">
                          <span class="ps ps-paid">✅ Đã thanh toán<c:if test="${not empty b.payment_method}"> (${b.payment_method})</c:if></span>
                        </c:when>
                        <c:when test="${b.payment_status == 'UNPAID'}">
                          <span class="ps ps-unpaid">⏳ Chưa thanh toán</span>
                        </c:when>
                        <c:when test="${empty b.payment_status}">
                          <span class="ps ps-cancelled">— Chưa có</span>
                        </c:when>
                        <c:otherwise>
                          <span class="ps ps-cancelled">${b.payment_status}</span>
                        </c:otherwise>
                      </c:choose>
                    </td>
                    <td>
                      <c:choose>
                        <c:when test="${b.status=='BOOKED'}"><span class="bs bs-booked">✅ BOOKED</span></c:when>
                        <c:when test="${b.status=='PENDING'}"><span class="bs bs-pending">🕐 PENDING</span></c:when>
                        <c:when test="${b.status=='CANCELLED'}"><span class="bs bs-cancelled">❌ CANCELLED</span></c:when>
                        <c:when test="${b.status=='REJECTED'}"><span class="bs bs-rejected">🚫 REJECTED</span></c:when>
                        <c:when test="${b.status=='COMPLETED'}"><span class="bs bs-completed">🏁 COMPLETED</span></c:when>
                        <c:otherwise><span class="bs" style="background:#f3f4f6;color:#374151;">${b.status}</span></c:otherwise>
                      </c:choose>
                    </td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </div>
      </c:otherwise>
    </c:choose>

    <%-- NOTE --%>
    <div class="note-card" style="animation-delay:.3s">
      <div class="note-icon"><i class="fa-solid fa-circle-info"></i></div>
      <div>
        <div class="note-title">Lưu ý dành cho Staff</div>
        <ul class="note-list">
          <li>Staff chỉ được <strong>xem</strong> thông tin booking để hỗ trợ khách hàng.</li>
          <li>Staff không có quyền approve hoặc reject booking.</li>
          <li>Việc duyệt booking thuộc quyền Manager hoặc Admin.</li>
        </ul>
      </div>
    </div>
  </div>
</div>

<script>
function filterTable(){
  var q=document.getElementById("searchInput").value.toLowerCase();
  var st=document.getElementById("filterStatus").value;
  var py=document.getElementById("filterPay").value;
  var rows=document.querySelectorAll(".booking-row");
  var count=0;
  rows.forEach(function(r){
    var text=r.dataset.name+" "+r.dataset.email+" "+r.dataset.cccd+" "+r.dataset.hotel;
    var matchQ=!q||text.includes(q);
    var matchSt=!st||r.dataset.status===st;
    var matchPy=!py||r.dataset.pay===py;
    var show=matchQ&&matchSt&&matchPy;
    r.style.display=show?"":"none";
    if(show) count++;
  });
  document.getElementById("tableCount").textContent=count+" booking";
}
</script>
</body>
</html>