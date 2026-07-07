<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!doctype html>
<html>
<head>
<meta charset="UTF-8">
<title>Vé đã đặt – Au-Delà Staff</title>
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
.hero{background:linear-gradient(135deg,#78350f 0%,#b45309 50%,#d97706 100%);padding:32px 0 36px;position:relative;overflow:hidden;}
.hero::before{content:"";position:absolute;inset:0;background:radial-gradient(ellipse 60% 80% at 80% 50%,rgba(255,255,255,.08) 0%,transparent 70%);}
.hero-inner{position:relative;z-index:1;}
.hero-badge{display:inline-flex;align-items:center;gap:8px;background:rgba(255,255,255,.2);border:1px solid rgba(255,255,255,.3);color:white;font-size:11px;font-weight:800;padding:4px 12px;border-radius:100px;letter-spacing:1px;text-transform:uppercase;margin-bottom:12px;}
.hero-title{font-size:28px;font-weight:900;color:white;margin:0 0 5px;}
.hero-title span{color:#fef3c7;}
.hero-sub{color:rgba(255,255,255,.7);font-size:14px;margin:0;}
.page-body{padding:28px 0 60px;}
.stats-row{display:flex;gap:12px;margin-bottom:24px;flex-wrap:wrap;}
.stat-card{background:white;border-radius:12px;padding:14px 20px;flex:1;min-width:120px;box-shadow:0 2px 12px rgba(0,30,80,.06);border:1.5px solid #e8edf5;display:flex;align-items:center;gap:12px;animation:fadeInUp .4s ease both;}
.stat-icon{width:38px;height:38px;border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:17px;flex-shrink:0;}
.si-total{background:#fef3c7;color:#78350f;}
.si-confirmed{background:#dcfce7;color:#14532d;}
.si-pending{background:#dbeafe;color:#1e40af;}
.si-cancelled{background:#fee2e2;color:#991b1b;}
.stat-num{font-size:20px;font-weight:900;color:#0a1a3e;line-height:1;}
.stat-label{font-size:12px;color:#9ca3af;font-weight:600;margin-top:2px;}
.search-bar{background:white;border-radius:12px;padding:16px 20px;margin-bottom:20px;box-shadow:0 2px 12px rgba(0,30,80,.06);border:1.5px solid #e8edf5;display:flex;gap:10px;align-items:center;flex-wrap:wrap;}
.search-input{flex:1;min-width:200px;border:1.5px solid #e5e7eb;border-radius:8px;padding:9px 14px;font-size:14px;font-family:"Nunito",sans-serif;font-weight:600;outline:none;transition:border-color .2s;}
.search-input:focus{border-color:#d97706;box-shadow:0 0 0 3px rgba(217,119,6,.1);}
.filter-select{border:1.5px solid #e5e7eb;border-radius:8px;padding:9px 14px;font-size:13px;font-family:"Nunito",sans-serif;font-weight:700;outline:none;cursor:pointer;background:white;}
.filter-select:focus{border-color:#d97706;}
.table-wrap{background:white;border-radius:14px;box-shadow:0 2px 16px rgba(0,30,80,.07);border:1.5px solid #e8edf5;overflow:hidden;}
.table-header-bar{padding:16px 22px;border-bottom:1px solid #f0f0f0;display:flex;align-items:center;justify-content:space-between;}
.table-title{font-size:15px;font-weight:900;color:#0a1a3e;}
.table-count{font-size:13px;color:#9ca3af;font-weight:600;}
table{width:100%;border-collapse:collapse;}
thead tr{background:linear-gradient(135deg,#78350f,#b45309);}
thead th{color:rgba(255,255,255,.9);font-size:11px;font-weight:800;text-transform:uppercase;letter-spacing:.6px;padding:13px 14px;white-space:nowrap;}
tbody tr{border-bottom:1px solid #f5f7fa;transition:background .15s,transform .15s;animation:fadeInUp .4s ease both;}
tbody tr:hover{background:#fffbeb;transform:translateX(2px);}
tbody tr:last-child{border-bottom:none;}
td{padding:13px 14px;font-size:13px;color:#374151;vertical-align:middle;}
.customer-name{font-weight:800;color:#0a1a3e;}
.customer-email{font-size:11px;color:#9ca3af;}
.customer-meta{font-size:12px;color:#6b7280;font-weight:600;margin-top:3px;display:flex;gap:10px;flex-wrap:wrap;}
.entertainment-name{font-weight:800;color:#0a1a3e;}
.entertainment-addr{font-size:11px;color:#9ca3af;margin-top:2px;}
.qty-badge{background:linear-gradient(135deg,#fef3c7,#fde68a);color:#78350f;font-size:12px;font-weight:800;padding:4px 10px;border-radius:8px;display:inline-block;}
.date-cell{font-size:12px;font-weight:700;color:#374151;}
.amount-cell{font-weight:800;color:#0a1a3e;}
.bs,.ps{padding:4px 10px;border-radius:100px;font-size:11px;font-weight:800;white-space:nowrap;}
.bs-confirmed{background:#dcfce7;color:#14532d;}
.bs-pending{background:#dbeafe;color:#1e40af;}
.bs-cancelled{background:#fee2e2;color:#991b1b;}
.ps-paid{background:#dcfce7;color:#14532d;}
.ps-unpaid{background:#fef3c7;color:#92400e;}
.rank-badge{display:inline-flex;align-items:center;gap:4px;font-size:10px;font-weight:800;padding:2px 9px;border-radius:100px;margin-top:3px;}
.rank-member{background:linear-gradient(135deg,#e0eaff,#c7d8ff);color:#1e40af;}
.rank-bronze{background:linear-gradient(135deg,#cd7f32,#e8a96a);color:white;}
.rank-silver{background:linear-gradient(135deg,#757575,#bdbdbd);color:white;}
.rank-gold{background:linear-gradient(135deg,#f5a800,#ffc62e);color:#3d2000;}
.empty-state{text-align:center;padding:50px 20px;background:white;border-radius:14px;}
.note-card{background:linear-gradient(135deg,#fffbeb,#fef3c7);border:1.5px solid #fde68a;border-radius:12px;padding:16px 20px;margin-top:20px;display:flex;gap:14px;align-items:flex-start;}
.note-icon{width:36px;height:36px;border-radius:50%;background:linear-gradient(135deg,#f59e0b,#d97706);display:flex;align-items:center;justify-content:center;flex-shrink:0;}
.note-icon i{color:white;font-size:15px;}
.note-title{font-size:14px;font-weight:800;color:#78350f;margin-bottom:5px;}
.note-list{margin:0;padding-left:16px;font-size:13px;color:#92400e;}
@keyframes fadeInUp{from{opacity:0;transform:translateY(16px)}to{opacity:1;transform:translateY(0)}}
</style>
</head>
<body>

<div class="topbar">
  <a class="topbar-brand" href="staff.jsp"><i class="fa-solid fa-headset"></i> Au-Delà Staff</a>
  <div class="topbar-right">
    <span class="topbar-user"><i class="fa-solid fa-user-tie" style="margin-right:5px"></i>${sessionScope.user.name}</span>
    <a href="staff.jsp" class="btn-tb btn-tb-outline"><i class="fa-solid fa-gauge"></i> Dashboard</a>
    <a href="MainController?action=logout" class="btn-tb btn-tb-gold"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
  </div>
</div>

<section class="hero">
  <div class="container hero-inner">
    <div class="hero-badge"><i class="fa-solid fa-ticket"></i> TICKET MANAGEMENT</div>
    <h1 class="hero-title">Danh sách <span>đặt vé</span></h1>
    <p class="hero-sub">Xem toàn bộ vé vui chơi đã đặt để hỗ trợ khách hàng</p>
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
        <div class="stat-icon si-total"><i class="fa-solid fa-ticket"></i></div>
        <div><div class="stat-num">${fn:length(tickets)}</div><div class="stat-label">Tổng vé</div></div>
      </div>
      <div class="stat-card" style="animation-delay:.1s">
        <div class="stat-icon si-confirmed"><i class="fa-solid fa-check-circle"></i></div>
        <div>
          <div class="stat-num"><c:set var="cc" value="0"/><c:forEach var="t" items="${tickets}"><c:if test="${t.status=='CONFIRMED'}"><c:set var="cc" value="${cc+1}"/></c:if></c:forEach>${cc}</div>
          <div class="stat-label">Đã xác nhận</div>
        </div>
      </div>
      <div class="stat-card" style="animation-delay:.15s">
        <div class="stat-icon si-pending"><i class="fa-solid fa-clock"></i></div>
        <div>
          <div class="stat-num"><c:set var="pc" value="0"/><c:forEach var="t" items="${tickets}"><c:if test="${t.status=='PENDING'}"><c:set var="pc" value="${pc+1}"/></c:if></c:forEach>${pc}</div>
          <div class="stat-label">Chờ xác nhận</div>
        </div>
      </div>
      <div class="stat-card" style="animation-delay:.2s">
        <div class="stat-icon si-cancelled"><i class="fa-solid fa-xmark-circle"></i></div>
        <div>
          <div class="stat-num"><c:set var="xc" value="0"/><c:forEach var="t" items="${tickets}"><c:if test="${t.status=='CANCELLED'}"><c:set var="xc" value="${xc+1}"/></c:if></c:forEach>${xc}</div>
          <div class="stat-label">Đã hủy</div>
        </div>
      </div>
    </div>

    <%-- SEARCH --%>
    <div class="search-bar">
      <i class="fa-solid fa-magnifying-glass" style="color:#9ca3af"></i>
      <input class="search-input" type="text" id="searchInput" placeholder="Tìm theo tên khách, email, CCCD, khu vui chơi..." oninput="filterTable()">
      <select class="filter-select" id="filterStatus" onchange="filterTable()">
        <option value="">Tất cả trạng thái</option>
        <option value="CONFIRMED">✅ Đã xác nhận</option>
        <option value="PENDING">🕐 Chờ xác nhận</option>
        <option value="CANCELLED">❌ Đã hủy</option>
      </select>
      <select class="filter-select" id="filterPay" onchange="filterTable()">
        <option value="">Tất cả thanh toán</option>
        <option value="PAID">💚 Đã thanh toán</option>
        <option value="UNPAID">🟡 Chưa thanh toán</option>
      </select>
    </div>

    <%-- TABLE --%>
    <c:choose>
      <c:when test="${empty tickets}">
        <div class="empty-state">
          <i class="fa-solid fa-ticket" style="font-size:40px;color:#fde68a;margin-bottom:14px;display:block"></i>
          <h5 style="font-weight:800;color:#374151;">Chưa có vé nào được đặt</h5>
        </div>
      </c:when>
      <c:otherwise>
        <div class="table-wrap">
          <div class="table-header-bar">
            <span class="table-title"><i class="fa-solid fa-ticket" style="color:#d97706;margin-right:7px"></i>Danh sách vé đã đặt</span>
            <span class="table-count" id="tableCount">${fn:length(tickets)} vé</span>
          </div>
          <div style="overflow-x:auto;">
            <table id="ticketTable">
              <thead>
                <tr>
                  <th>#</th><th>Khách hàng</th><th>Khu vui chơi</th>
                  <th>Ngày tham quan</th><th>Số lượng</th>
                  <th>Tổng tiền</th><th>Thanh toán</th><th>Trạng thái</th>
                </tr>
              </thead>
              <tbody>
                <c:forEach var="t" items="${tickets}" varStatus="vs">
                  <tr class="ticket-row"
                      data-name="${fn:toLowerCase(t.customerName)}"
                      data-email="${fn:toLowerCase(t.customerEmail)}"
                      data-cccd="${t.customerCCCD}"
                      data-ent="${fn:toLowerCase(t.entertainmentName)}"
                      data-status="${t.status}"
                      data-pay="${t.payment_status}"
                      style="animation-delay:${vs.index * 0.03}s">
                    <td><span style="font-weight:800;color:#6b7280;">#${t.ticketBookingID}</span></td>
                    <td>
                      <div class="customer-name">${t.customerName}</div>
                      <div class="customer-email">${t.customerEmail}</div>
                      <div class="customer-meta">
                        <span><i class="fa-solid fa-phone"></i> <c:choose><c:when test="${not empty t.customerPhone}">${t.customerPhone}</c:when><c:otherwise>—</c:otherwise></c:choose></span>
                        <span><i class="fa-solid fa-id-card"></i> <c:choose><c:when test="${not empty t.customerCCCD}">${t.customerCCCD}</c:when><c:otherwise>—</c:otherwise></c:choose></span>
                      </div>
                      <c:choose>
                        <c:when test="${t.expPoints >= 4000}"><span class="rank-badge rank-gold"><i class="fa-solid fa-crown" style="font-size:9px"></i> Vương miện Vàng</span></c:when>
                        <c:when test="${t.expPoints >= 2500}"><span class="rank-badge rank-silver"><i class="fa-solid fa-crown" style="font-size:9px"></i> Vương miện Bạc</span></c:when>
                        <c:when test="${t.expPoints >= 1000}"><span class="rank-badge rank-bronze"><i class="fa-solid fa-crown" style="font-size:9px"></i> Vương miện Đồng</span></c:when>
                        <c:otherwise><span class="rank-badge rank-member"><i class="fa-solid fa-user" style="font-size:9px"></i> Thành viên</span></c:otherwise>
                      </c:choose>
                    </td>
                    <td>
                      <div class="entertainment-name">${t.entertainmentName}</div>
                      <div class="entertainment-addr"><i class="fa-solid fa-location-dot" style="color:#e53935;margin-right:3px"></i>${t.entertainmentAddress}</div>
                    </td>
                    <td><div class="date-cell"><i class="fa-regular fa-calendar" style="color:#d97706;margin-right:4px"></i>${t.visitDate}</div></td>
                    <td><span class="qty-badge"><i class="fa-solid fa-users" style="font-size:10px;margin-right:3px"></i>${t.quantity} vé</span></td>
                    <td><div class="amount-cell"><fmt:formatNumber value="${t.totalPrice}" type="number" maxFractionDigits="0"/>₫</div></td>
                    <td>
                      <c:choose>
                        <c:when test="${t.payment_status == 'PAID'}"><span class="ps ps-paid">✅ Đã thanh toán<c:if test="${not empty t.paymentMethod}"> (${t.paymentMethod})</c:if></span></c:when>
                        <c:when test="${t.payment_status == 'UNPAID'}"><span class="ps ps-unpaid">⏳ Chưa thanh toán</span></c:when>
                        <c:otherwise><span class="ps ps-unpaid">—</span></c:otherwise>
                      </c:choose>
                    </td>
                    <td>
                      <c:choose>
                        <c:when test="${t.status == 'CONFIRMED'}"><span class="bs bs-confirmed">✅ Đã xác nhận</span></c:when>
                        <c:when test="${t.status == 'PENDING'}"><span class="bs bs-pending">🕐 Chờ xác nhận</span></c:when>
                        <c:when test="${t.status == 'CANCELLED'}"><span class="bs bs-cancelled">❌ Đã hủy</span></c:when>
                        <c:otherwise><span class="bs" style="background:#f3f4f6;color:#374151;">${t.status}</span></c:otherwise>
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

    <div class="note-card" style="margin-top:20px;">
      <div class="note-icon"><i class="fa-solid fa-circle-info"></i></div>
      <div>
        <div class="note-title">Lưu ý</div>
        <ul class="note-list">
          <li>Staff chỉ được xem thông tin vé để hỗ trợ khách hàng.</li>
          <li>Không có quyền thay đổi trạng thái vé.</li>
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
  var rows=document.querySelectorAll(".ticket-row");
  var count=0;
  rows.forEach(function(r){
    var text=r.dataset.name+" "+r.dataset.email+" "+(r.dataset.cccd||"")+" "+r.dataset.ent;
    var show=(!q||text.includes(q))&&(!st||r.dataset.status===st)&&(!py||r.dataset.pay===py);
    r.style.display=show?"":"none";
    if(show) count++;
  });
  document.getElementById("tableCount").textContent=count+" vé";
}
</script>
</body>
</html>