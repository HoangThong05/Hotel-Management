<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!doctype html>
<html>
<head>
<meta charset="UTF-8">
<title>Quản lý đặt vé – Au-Delà Manager</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
*,*::before,*::after{box-sizing:border-box;}
body{font-family:"Nunito",sans-serif;margin:0;background:#f0f4fa;min-height:100vh;animation:pageIn .4s ease both;}
@keyframes pageIn{from{opacity:0;transform:translateY(12px)}to{opacity:1;transform:translateY(0)}}
@keyframes fadeInUp{from{opacity:0;transform:translateY(16px)}to{opacity:1;transform:translateY(0)}}
@keyframes spin{to{transform:rotate(360deg)}}
.topbar{background:linear-gradient(135deg,#1e3a5f,#1a6fde);padding:12px 28px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:999;box-shadow:0 2px 16px rgba(0,30,80,.25);}
.topbar-brand{font-size:20px;font-weight:900;color:#ffc62e;text-decoration:none;display:flex;align-items:center;gap:8px;}
.topbar-right{display:flex;align-items:center;gap:10px;}
.topbar-user{color:rgba(255,255,255,.8);font-size:14px;font-weight:700;}
.btn-tb{display:inline-flex;align-items:center;gap:6px;padding:7px 16px;border-radius:8px;font-size:13px;font-weight:700;text-decoration:none;transition:all .2s;border:none;cursor:pointer;}
.btn-tb-outline{background:rgba(255,255,255,.1);color:white;border:1.5px solid rgba(255,255,255,.3);}
.btn-tb-outline:hover{background:rgba(255,255,255,.2);color:white;transform:translateY(-1px);}
.btn-tb-gold{background:linear-gradient(135deg,#ffc62e,#ff8c00);color:#003580;font-weight:800;}
.btn-tb-gold:hover{box-shadow:0 4px 14px rgba(255,198,46,.4);transform:translateY(-1px);}
.hero{background:linear-gradient(135deg,#1e3a5f,#1a6fde);padding:32px 0 36px;position:relative;overflow:hidden;}
.hero::before{content:"";position:absolute;inset:0;background:radial-gradient(ellipse 60% 80% at 80% 50%,rgba(255,198,46,.1) 0%,transparent 70%);}
.hero-inner{position:relative;z-index:1;}
.hero-badge{display:inline-flex;align-items:center;gap:8px;background:rgba(255,198,46,.18);border:1px solid rgba(255,198,46,.4);color:#ffc62e;font-size:11px;font-weight:800;padding:4px 12px;border-radius:100px;letter-spacing:1px;text-transform:uppercase;margin-bottom:12px;}
.hero-title{font-size:28px;font-weight:900;color:white;margin:0 0 5px;}
.hero-title span{color:#ffc62e;}
.hero-sub{color:rgba(255,255,255,.65);font-size:14px;}
.page-body{padding:28px 0 60px;}
.stats-row{display:flex;gap:12px;margin-bottom:24px;flex-wrap:wrap;}
.stat-card{background:white;border-radius:12px;padding:14px 20px;flex:1;min-width:120px;box-shadow:0 2px 12px rgba(0,30,80,.06);border:1.5px solid #e8edf5;display:flex;align-items:center;gap:12px;animation:fadeInUp .4s ease both;}
.stat-icon{width:38px;height:38px;border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:17px;flex-shrink:0;}
.si-total{background:#fef3c7;color:#78350f;}
.si-pending{background:#dbeafe;color:#1e40af;}
.si-confirmed{background:#dcfce7;color:#14532d;}
.si-cancelled{background:#fee2e2;color:#991b1b;}
.stat-num{font-size:20px;font-weight:900;color:#0a1a3e;line-height:1;}
.stat-label{font-size:12px;color:#9ca3af;font-weight:600;margin-top:2px;}
.search-bar{background:white;border-radius:12px;padding:16px 20px;margin-bottom:20px;box-shadow:0 2px 12px rgba(0,30,80,.06);border:1.5px solid #e8edf5;display:flex;gap:10px;align-items:center;flex-wrap:wrap;}
.search-input{flex:1;min-width:200px;border:1.5px solid #e5e7eb;border-radius:8px;padding:9px 14px;font-size:14px;font-family:"Nunito",sans-serif;font-weight:600;outline:none;transition:border-color .2s;}
.search-input:focus{border-color:#1a6fde;box-shadow:0 0 0 3px rgba(26,111,222,.1);}
.filter-select{border:1.5px solid #e5e7eb;border-radius:8px;padding:9px 14px;font-size:13px;font-family:"Nunito",sans-serif;font-weight:700;outline:none;cursor:pointer;background:white;}
.table-wrap{background:white;border-radius:14px;box-shadow:0 2px 16px rgba(0,30,80,.07);border:1.5px solid #e8edf5;overflow:hidden;}
.table-header-bar{padding:16px 22px;border-bottom:1px solid #f0f0f0;display:flex;align-items:center;justify-content:space-between;}
.table-title{font-size:15px;font-weight:900;color:#0a1a3e;}
.table-count{font-size:13px;color:#9ca3af;font-weight:600;}
table{width:100%;border-collapse:collapse;}
thead tr{background:linear-gradient(135deg,#1e3a5f,#1a6fde);}
thead th{color:rgba(255,255,255,.9);font-size:11px;font-weight:800;text-transform:uppercase;letter-spacing:.6px;padding:13px 14px;white-space:nowrap;}
tbody tr{border-bottom:1px solid #f5f7fa;transition:background .15s;animation:fadeInUp .4s ease both;}
tbody tr:hover{background:#f8fbff;}
tbody tr:last-child{border-bottom:none;}
td{padding:12px 14px;font-size:13px;color:#374151;vertical-align:middle;}
.customer-name{font-weight:800;color:#0a1a3e;}
.customer-email{font-size:11px;color:#9ca3af;}
.customer-meta{font-size:12px;color:#6b7280;font-weight:600;margin-top:3px;display:flex;gap:10px;flex-wrap:wrap;}
.ent-name{font-weight:800;color:#0a1a3e;}
.ent-addr{font-size:11px;color:#9ca3af;}
.qty-badge{background:#fef3c7;color:#78350f;font-size:11px;font-weight:800;padding:3px 9px;border-radius:6px;}
.amount-cell{font-weight:800;color:#0a1a3e;}
.bs,.ps{padding:4px 10px;border-radius:100px;font-size:11px;font-weight:800;white-space:nowrap;}
.bs-pending{background:#dbeafe;color:#1e40af;}
.bs-confirmed{background:#dcfce7;color:#14532d;}
.bs-cancelled{background:#fee2e2;color:#991b1b;}
.ps-paid{background:#dcfce7;color:#14532d;}
.ps-unpaid{background:#fef3c7;color:#92400e;}
.rank-badge{display:inline-flex;align-items:center;gap:4px;font-size:10px;font-weight:800;padding:2px 8px;border-radius:100px;margin-top:3px;}
.rank-member{background:linear-gradient(135deg,#e0eaff,#c7d8ff);color:#1e40af;}
.rank-bronze{background:linear-gradient(135deg,#cd7f32,#e8a96a);color:white;}
.rank-silver{background:linear-gradient(135deg,#757575,#bdbdbd);color:white;}
.rank-gold{background:linear-gradient(135deg,#f5a800,#ffc62e);color:#3d2000;}
/* ACTION BUTTONS */
.btn-approve{display:inline-flex;align-items:center;gap:5px;padding:7px 14px;border-radius:8px;font-size:12px;font-weight:800;border:none;cursor:pointer;font-family:"Nunito",sans-serif;background:linear-gradient(135deg,#16a34a,#15803d);color:white;transition:all .2s;box-shadow:0 3px 10px rgba(22,163,74,.3);}
.btn-approve:hover{transform:translateY(-1px);box-shadow:0 5px 14px rgba(22,163,74,.4);}
.btn-reject{display:inline-flex;align-items:center;gap:5px;padding:7px 14px;border-radius:8px;font-size:12px;font-weight:800;border:none;cursor:pointer;font-family:"Nunito",sans-serif;background:linear-gradient(135deg,#e53935,#b71c1c);color:white;transition:all .2s;box-shadow:0 3px 10px rgba(229,57,53,.3);}
.btn-reject:hover{transform:translateY(-1px);box-shadow:0 5px 14px rgba(229,57,53,.4);}
.btn-wait{display:inline-flex;align-items:center;gap:5px;padding:7px 14px;border-radius:8px;font-size:12px;font-weight:700;border:1.5px dashed #d1d5db;background:#f3f4f6;color:#9ca3af;cursor:not-allowed;}
.empty-state{text-align:center;padding:50px 20px;background:white;border-radius:14px;}
.rule-note{background:linear-gradient(135deg,#fffbeb,#fef3c7);border:1.5px solid #fde68a;border-radius:12px;padding:16px 20px;margin-top:20px;display:flex;gap:14px;align-items:flex-start;animation:fadeInUp .5s ease both;}
.rule-icon{width:36px;height:36px;border-radius:50%;background:linear-gradient(135deg,#f59e0b,#d97706);display:flex;align-items:center;justify-content:center;flex-shrink:0;}
.rule-icon i{color:white;font-size:15px;}
.done-section{margin-top:28px;}
.done-toggle{display:flex;align-items:center;gap:10px;cursor:pointer;padding:14px 20px;background:white;border-radius:12px;box-shadow:0 2px 12px rgba(0,30,80,.06);border:1.5px solid #e8edf5;user-select:none;transition:background .15s;}
.done-toggle:hover{background:#fffbeb;}
.done-toggle-title{font-size:15px;font-weight:800;color:#374151;flex:1;}
.done-toggle-icon{font-size:13px;color:#aaa;transition:transform .35s cubic-bezier(.34,1.56,.64,1);}
.done-section.open .done-toggle-icon{transform:rotate(180deg);}
.done-list{max-height:0;overflow:hidden;transition:max-height .5s cubic-bezier(.4,0,.2,1),opacity .4s;opacity:0;margin-top:0;}
.done-section.open .done-list{max-height:5000px;opacity:1;margin-top:12px;}
.page-transition{position:fixed;inset:0;background:linear-gradient(135deg,#1e3a5f,#1a6fde);z-index:99999;opacity:0;pointer-events:none;transition:opacity .35s ease;display:flex;align-items:center;justify-content:center;}
.page-transition.show{opacity:1;pointer-events:all;}
.pt-spinner{width:44px;height:44px;border:4px solid rgba(255,198,46,.3);border-top-color:#ffc62e;border-radius:50%;animation:spin .7s linear infinite;}
</style>
</head>
<body>

<div class="topbar">
  <a class="topbar-brand" href="manager.jsp"><i class="fa-solid fa-chart-line"></i> Au-Delà Manager</a>
  <div class="topbar-right">
    <span class="topbar-user"><i class="fa-solid fa-user-tie" style="margin-right:5px"></i>${sessionScope.user.name}</span>
    <a href="manager.jsp" class="btn-tb btn-tb-outline"><i class="fa-solid fa-gauge"></i> Dashboard</a>
    <a href="MainController?action=logout" class="btn-tb btn-tb-gold"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
  </div>
</div>

<section class="hero">
  <div class="container hero-inner">
    <div class="hero-badge"><i class="fa-solid fa-ticket"></i> TICKET MANAGEMENT</div>
    <h1 class="hero-title">Quản lý <span>đặt vé</span></h1>
    <p class="hero-sub">Duyệt và kiểm soát vé vui chơi của khách hàng</p>
  </div>
</section>

<div class="page-body">
  <div class="container">

    <c:if test="${not empty sessionScope.message}">
      <div class="alert alert-success rounded-3 mb-4 fw-700">${sessionScope.message}</div>
      <c:remove var="message" scope="session"/>
    </c:if>
    <c:if test="${not empty sessionScope.error}">
      <div class="alert alert-danger rounded-3 mb-4">${sessionScope.error}</div>
      <c:remove var="error" scope="session"/>
    </c:if>

    <%-- STATS --%>
    <div class="stats-row">
      <div class="stat-card" style="animation-delay:.05s">
        <div class="stat-icon si-total"><i class="fa-solid fa-ticket"></i></div>
        <div><div class="stat-num">${fn:length(tickets)}</div><div class="stat-label">Tổng vé</div></div>
      </div>
      <div class="stat-card" style="animation-delay:.1s">
        <div class="stat-icon si-pending"><i class="fa-solid fa-clock"></i></div>
        <div>
          <div class="stat-num"><c:set var="pc" value="0"/><c:forEach var="t" items="${tickets}"><c:if test="${t.status=='PENDING'}"><c:set var="pc" value="${pc+1}"/></c:if></c:forEach>${pc}</div>
          <div class="stat-label">Chờ duyệt</div>
        </div>
      </div>
      <div class="stat-card" style="animation-delay:.15s">
        <div class="stat-icon si-confirmed"><i class="fa-solid fa-check-circle"></i></div>
        <div>
          <div class="stat-num"><c:set var="cc" value="0"/><c:forEach var="t" items="${tickets}"><c:if test="${t.status=='CONFIRMED'}"><c:set var="cc" value="${cc+1}"/></c:if></c:forEach>${cc}</div>
          <div class="stat-label">Đã duyệt</div>
        </div>
      </div>
      <div class="stat-card" style="animation-delay:.2s">
        <div class="stat-icon si-cancelled"><i class="fa-solid fa-xmark-circle"></i></div>
        <div>
          <div class="stat-num"><c:set var="xc" value="0"/><c:forEach var="t" items="${tickets}"><c:if test="${t.status=='CANCELLED'}"><c:set var="xc" value="${xc+1}"/></c:if></c:forEach>${xc}</div>
          <div class="stat-label">Đã từ chối</div>
        </div>
      </div>
    </div>

    <%-- SEARCH --%>
    <div class="search-bar">
      <i class="fa-solid fa-magnifying-glass" style="color:#9ca3af"></i>
      <input class="search-input" type="text" id="searchInput" placeholder="Tìm theo tên, email, khu vui chơi..." oninput="filterTable()">
      <select class="filter-select" id="filterStatus" onchange="filterTable()">
        <option value="">Tất cả trạng thái</option>
        <option value="PENDING">🕐 Chờ duyệt</option>
        <option value="CONFIRMED">✅ Đã duyệt</option>
        <option value="CANCELLED">❌ Đã từ chối</option>
      </select>
    </div>

    <%-- TABLE --%>
    <c:choose>
      <c:when test="${empty tickets}">
        <div class="empty-state">
          <i class="fa-solid fa-ticket" style="font-size:40px;color:#fde68a;margin-bottom:14px;display:block"></i>
          <h5 style="font-weight:800;color:#374151;">Chưa có vé nào</h5>
        </div>
      </c:when>
      <c:otherwise>
        <div class="table-wrap">
          <div class="table-header-bar">
            <span class="table-title"><i class="fa-solid fa-ticket" style="color:#d97706;margin-right:7px"></i>Danh sách vé đặt</span>
            <span class="table-count" id="tableCount">${fn:length(tickets)} vé</span>
          </div>
          <div style="overflow-x:auto;">
            <table id="ticketTable">
              <thead>
                <tr>
                  <th>#</th><th>Khách hàng</th><th>Khu vui chơi</th>
                  <th>Ngày tham quan</th><th>Số lượng</th>
                  <th>Tổng tiền</th><th>Thanh toán</th><th>Trạng thái</th><th>Thao tác</th>
                </tr>
              </thead>
              <tbody>
                <c:forEach var="t" items="${tickets}" varStatus="vs">
                  <c:if test="${t.status == 'PENDING'}">
                  <tr class="ticket-row"
                      data-name="${fn:toLowerCase(t.customerName)}"
                      data-email="${fn:toLowerCase(t.customerEmail)}"
                      data-ent="${fn:toLowerCase(t.entertainmentName)}"
                      data-status="${t.status}"
                      style="animation-delay:${vs.index * 0.03}s">
                    <td><span style="font-weight:800;color:#6b7280;">#${t.ticketBookingID}</span></td>
                    <td>
                      <div class="customer-name">${t.customerName}</div>
                      <div class="customer-email">${t.customerEmail}</div>
                      <div class="customer-meta">
                        <span><i class="fa-solid fa-phone"></i> <c:choose><c:when test="${not empty t.customerPhone}">${t.customerPhone}</c:when><c:otherwise>—</c:otherwise></c:choose></span>
                      </div>
                      <c:choose>
                        <c:when test="${t.expPoints >= 4000}"><span class="rank-badge rank-gold"><i class="fa-solid fa-crown" style="font-size:9px"></i> Vàng</span></c:when>
                        <c:when test="${t.expPoints >= 2500}"><span class="rank-badge rank-silver"><i class="fa-solid fa-crown" style="font-size:9px"></i> Bạc</span></c:when>
                        <c:when test="${t.expPoints >= 1000}"><span class="rank-badge rank-bronze"><i class="fa-solid fa-crown" style="font-size:9px"></i> Đồng</span></c:when>
                        <c:otherwise><span class="rank-badge rank-member"><i class="fa-solid fa-user" style="font-size:9px"></i> Thành viên</span></c:otherwise>
                      </c:choose>
                    </td>
                    <td>
                      <div class="ent-name">${t.entertainmentName}</div>
                      <div class="ent-addr"><i class="fa-solid fa-location-dot" style="color:#e53935;font-size:10px;margin-right:3px"></i>${t.entertainmentAddress}</div>
                    </td>
                    <td><i class="fa-regular fa-calendar" style="color:#d97706;margin-right:4px"></i>${t.visitDate}</td>
                    <td><span class="qty-badge"><i class="fa-solid fa-users" style="font-size:10px;margin-right:3px"></i>${t.quantity} vé</span></td>
                    <td><div class="amount-cell"><fmt:formatNumber value="${t.totalPrice}" type="number" maxFractionDigits="0"/>₫</div></td>
                    <td>
                      <c:choose>
                        <c:when test="${t.payment_status == 'PAID'}"><span class="ps ps-paid">✅ Đã thanh toán<c:if test="${not empty t.paymentMethod}"> (${t.paymentMethod})</c:if></span></c:when>
                        <c:otherwise><span class="ps ps-unpaid">⏳ Chưa TT</span></c:otherwise>
                      </c:choose>
                    </td>
                    <td>
                      <c:choose>
                        <c:when test="${t.status == 'PENDING'}"><span class="bs bs-pending">🕐 Chờ duyệt</span></c:when>
                        <c:when test="${t.status == 'CONFIRMED'}"><span class="bs bs-confirmed">✅ Đã duyệt</span></c:when>
                        <c:otherwise><span class="bs bs-cancelled">❌ Từ chối</span></c:otherwise>
                      </c:choose>
                    </td>
                    <td>
                      <c:choose>
                        <c:when test="${t.status == 'PENDING'}">
                          <div style="display:flex;gap:6px;flex-wrap:wrap;">
                            <form action="MainController" method="post" style="margin:0">
                              <input type="hidden" name="action" value="manageTickets">
                              <input type="hidden" name="ticketID" value="${t.ticketBookingID}">
                              <input type="hidden" name="actionType" value="APPROVE">
                              <button type="submit" class="btn-approve"><i class="fa-solid fa-check"></i> Duyệt</button>
                            </form>
                            <form action="MainController" method="post" style="margin:0">
                              <input type="hidden" name="action" value="manageTickets">
                              <input type="hidden" name="ticketID" value="${t.ticketBookingID}">
                              <input type="hidden" name="actionType" value="REJECT">
                              <button type="submit" class="btn-reject"><i class="fa-solid fa-xmark"></i> Từ chối</button>
                            </form>
                          </div>
                        </c:when>
                        <c:when test="${t.status == 'CONFIRMED'}">
                          <span class="btn-wait"><i class="fa-solid fa-check-double"></i> Đã duyệt</span>
                        </c:when>
                        <c:otherwise>
                          <span class="btn-wait"><i class="fa-solid fa-ban"></i> Đã từ chối</span>
                        </c:otherwise>
                      </c:choose>
                    </td>
                  </tr>
                  </c:if>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </div>
      </c:otherwise>
    </c:choose>

    <%-- SECTION ĐÃ XỬ LÝ --%>
    <c:set var="doneCount" value="0"/>
    <c:forEach var="t" items="${tickets}">
      <c:if test="${t.status == 'CONFIRMED' || t.status == 'CANCELLED'}">
        <c:set var="doneCount" value="${doneCount + 1}"/>
      </c:if>
    </c:forEach>
    <c:if test="${doneCount > 0}">
      <div class="done-section" id="doneSection">
        <div class="done-toggle" onclick="toggleDone()">
          <div class="done-toggle-title">
            <i class="fa-solid fa-clock-rotate-left" style="color:#6b7280;margin-right:8px"></i>
            Đã xử lý
            <span style="background:#f3f4f6;color:#4b5563;font-size:12px;padding:2px 10px;border-radius:100px;margin-left:8px;">${doneCount}</span>
          </div>
          <i class="fa-solid fa-chevron-down done-toggle-icon"></i>
        </div>
        <div class="done-list">
          <div class="table-wrap">
            <div style="overflow-x:auto;">
              <table>
                <thead>
                  <tr>
                    <th>#</th><th>Khách hàng</th><th>Khu vui chơi</th>
                    <th>Ngày tham quan</th><th>Số lượng</th>
                    <th>Tổng tiền</th><th>Thanh toán</th><th>Trạng thái</th>
                  </tr>
                </thead>
                <tbody>
                  <c:forEach var="t" items="${tickets}" varStatus="vs">
                    <c:if test="${t.status == 'CONFIRMED' || t.status == 'CANCELLED'}">
                      <tr style="animation-delay:${vs.index * 0.02}s">
                        <td><span style="font-weight:800;color:#6b7280;">#${t.ticketBookingID}</span></td>
                        <td>
                          <div class="customer-name">${t.customerName}</div>
                          <div class="customer-email">${t.customerEmail}</div>
                        </td>
                        <td>
                          <div class="ent-name">${t.entertainmentName}</div>
                          <div class="ent-addr"><i class="fa-solid fa-location-dot" style="color:#e53935;font-size:10px;margin-right:3px"></i>${t.entertainmentAddress}</div>
                        </td>
                        <td><i class="fa-regular fa-calendar" style="color:#d97706;margin-right:4px"></i>${t.visitDate}</td>
                        <td><span class="qty-badge"><i class="fa-solid fa-users" style="font-size:10px;margin-right:3px"></i>${t.quantity} vé</span></td>
                        <td><div class="amount-cell"><fmt:formatNumber value="${t.totalPrice}" type="number" maxFractionDigits="0"/>₫</div></td>
                        <td>
                          <c:choose>
                            <c:when test="${t.payment_status == 'PAID'}"><span class="ps ps-paid">✅ Đã TT<c:if test="${not empty t.paymentMethod}"> (${t.paymentMethod})</c:if></span></c:when>
                            <c:otherwise><span class="ps ps-unpaid">⏳ Chưa TT</span></c:otherwise>
                          </c:choose>
                        </td>
                        <td>
                          <c:choose>
                            <c:when test="${t.status == 'CONFIRMED'}"><span class="bs bs-confirmed">✅ Đã duyệt</span></c:when>
                            <c:otherwise><span class="bs bs-cancelled">❌ Từ chối</span></c:otherwise>
                          </c:choose>
                        </td>
                      </tr>
                    </c:if>
                  </c:forEach>
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </div>
    </c:if>

    <div class="rule-note" style="margin-top:20px;">
      <div class="rule-icon"><i class="fa-solid fa-scale-balanced"></i></div>
      <div>
        <div style="font-size:14px;font-weight:800;color:#78350f;margin-bottom:6px;">Quy tắc duyệt vé</div>
        <ul style="margin:0;padding-left:16px;font-size:13px;color:#92400e;">
          <li>Vé mới sẽ ở trạng thái <strong>PENDING</strong> chờ duyệt.</li>
          <li>Duyệt vé → trạng thái chuyển thành <strong>CONFIRMED</strong> và khách được cộng EXP.</li>
          <li>Từ chối → trạng thái chuyển thành <strong>CANCELLED</strong>.</li>
        </ul>
      </div>
    </div>

  </div>
</div>

<div class="page-transition" id="pageTransition"><div class="pt-spinner"></div></div>

<script>
function toggleDone(){
  document.getElementById("doneSection").classList.toggle("open");
}
function filterTable(){
  var q=document.getElementById("searchInput").value.toLowerCase();
  var st=document.getElementById("filterStatus").value;
  var rows=document.querySelectorAll(".ticket-row");
  var count=0;
  rows.forEach(function(r){
    var text=r.dataset.name+" "+r.dataset.email+" "+r.dataset.ent;
    var show=(!q||text.includes(q))&&(!st||r.dataset.status===st);
    r.style.display=show?"":"none";
    if(show) count++;
  });
  document.getElementById("tableCount").textContent=count+" vé";
}
document.querySelectorAll('.btn-tb, .topbar-brand').forEach(function(link){
  link.addEventListener('click',function(e){
    var href=this.getAttribute('href');
    if(!href||href.startsWith('#')) return;
    e.preventDefault();
    document.getElementById('pageTransition').classList.add('show');
    setTimeout(function(){window.location.href=href;},350);
  });
});
</script>
</body>
</html>