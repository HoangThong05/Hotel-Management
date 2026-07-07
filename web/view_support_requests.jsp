<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!doctype html>
<html>
<head>
<meta charset="UTF-8">
<title>Support Requests – Au-Delà Staff</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
:root{--navy:#001e50;--blue:#1a6fde;--gold:#ffc62e;--red:#e53935;--green:#16a34a;--radius:16px;}
*,*::before,*::after{box-sizing:border-box;}
body{font-family:"Nunito",sans-serif;margin:0;background:#f0f4fa;min-height:100vh;}
/* TOPBAR */
.topbar{background:linear-gradient(135deg,#001e50,#003580);padding:12px 28px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:999;box-shadow:0 2px 16px rgba(0,30,80,.25);}
.topbar-brand{font-size:20px;font-weight:900;color:#ffc62e;text-decoration:none;display:flex;align-items:center;gap:8px;}
.topbar-brand i{font-size:18px;}
.topbar-right{display:flex;align-items:center;gap:10px;}
.topbar-user{color:rgba(255,255,255,.8);font-size:14px;font-weight:700;}
.btn-topbar{display:inline-flex;align-items:center;gap:6px;padding:7px 16px;border-radius:8px;font-size:13px;font-weight:700;text-decoration:none;transition:background .2s,transform .15s;border:none;cursor:pointer;}
.btn-topbar:hover{transform:translateY(-1px);}
.btn-topbar-outline{background:rgba(255,255,255,.1);color:white;border:1.5px solid rgba(255,255,255,.3);}
.btn-topbar-outline:hover{background:rgba(255,255,255,.2);color:white;}
.btn-topbar-gold{background:linear-gradient(135deg,#ffc62e,#ff8c00);color:#003580;}
.btn-topbar-gold:hover{box-shadow:0 4px 14px rgba(255,198,46,.4);}
/* HERO */
.support-hero{min-height:180px;background:linear-gradient(135deg,#001e50 0%,#003580 50%,#0055b3 100%);display:flex;align-items:center;position:relative;overflow:hidden;padding:0;}
.support-hero::before{content:"";position:absolute;inset:0;background:radial-gradient(ellipse 60% 80% at 80% 50%,rgba(255,198,46,.12) 0%,transparent 70%);}
.hero-inner{position:relative;z-index:1;padding:32px 0;}
.hero-badge{display:inline-flex;align-items:center;gap:8px;background:rgba(255,198,46,.18);border:1px solid rgba(255,198,46,.4);color:#ffc62e;font-size:12px;font-weight:800;padding:5px 14px;border-radius:100px;letter-spacing:1px;text-transform:uppercase;margin-bottom:12px;}
.hero-title{font-size:30px;font-weight:900;color:white;margin:0 0 6px;}
.hero-title span{color:#ffc62e;}
.hero-sub{color:rgba(255,255,255,.7);font-size:14px;}
/* BODY */
.page-body{padding:32px 0 80px;}
.page-header{display:flex;align-items:center;justify-content:space-between;margin-bottom:24px;flex-wrap:wrap;gap:12px;}
.page-header-title{font-size:20px;font-weight:900;color:#0a1a3e;margin:0;}
.page-header-sub{font-size:13px;color:#9ca3af;margin:3px 0 0;}
/* STATS ROW */
.stats-row{display:flex;gap:12px;margin-bottom:24px;flex-wrap:wrap;}
.stat-card{background:white;border-radius:12px;padding:16px 22px;flex:1;min-width:120px;box-shadow:0 2px 12px rgba(0,30,80,.06);border:1.5px solid #e8edf5;display:flex;align-items:center;gap:12px;}
.stat-icon{width:40px;height:40px;border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:18px;flex-shrink:0;}
.stat-icon.open{background:#fef3c7;color:#92400e;}
.stat-icon.progress{background:#dbeafe;color:#1e40af;}
.stat-icon.resolved{background:#dcfce7;color:#14532d;}
.stat-icon.total{background:#f0f4ff;color:#3730a3;}
.stat-num{font-size:22px;font-weight:900;color:#0a1a3e;line-height:1;}
.stat-label{font-size:12px;color:#9ca3af;font-weight:600;margin-top:2px;}
/* FILTER BAR */
.filter-bar{display:flex;gap:8px;margin-bottom:20px;flex-wrap:wrap;}
.filter-btn{padding:7px 16px;border-radius:100px;font-size:13px;font-weight:700;border:2px solid #e5e7eb;background:white;color:#555;cursor:pointer;transition:all .2s;}
.filter-btn:hover,.filter-btn.active{border-color:#1a6fde;color:#1a6fde;background:#eef4ff;}
.filter-btn.f-high.active{border-color:#e53935;color:#e53935;background:#fff5f5;}
.filter-btn.f-open.active{border-color:#d97706;color:#d97706;background:#fffbeb;}
.filter-btn.f-resolved.active{border-color:#16a34a;color:#16a34a;background:#f0fdf4;}
/* REQUEST CARDS */
.req-card{background:white;border-radius:var(--radius);box-shadow:0 2px 16px rgba(0,30,80,.06);border:1.5px solid #e8edf5;margin-bottom:14px;overflow:hidden;transition:box-shadow .25s;animation:fadeInUp .35s ease both;}
.req-card:hover{box-shadow:0 6px 28px rgba(0,30,80,.12);}
.req-card-header{padding:16px 22px;display:flex;align-items:center;gap:14px;cursor:pointer;user-select:none;transition:background .2s,box-shadow .2s;position:relative;overflow:hidden;}
.req-card-header:hover{background:#fafbff;}
.req-num{width:34px;height:34px;border-radius:50%;background:linear-gradient(135deg,#1a6fde,#0055b3);color:white;font-size:12px;font-weight:800;display:flex;align-items:center;justify-content:center;flex-shrink:0;}
.req-num.high{background:linear-gradient(135deg,#e53935,#b71c1c);}
.req-customer{flex:1;min-width:0;}
.req-customer-name{font-size:14px;font-weight:800;color:#0a1a3e;}
.req-customer-email{font-size:12px;color:#9ca3af;}
.req-subject{font-size:14px;font-weight:700;color:#374151;flex:2;min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;}
.req-badges{display:flex;align-items:center;gap:7px;flex-wrap:wrap;flex-shrink:0;}
.req-meta-time{font-size:11px;color:#9ca3af;white-space:nowrap;flex-shrink:0;}
.req-toggle-icon{color:#aaa;font-size:13px;transition:transform .35s cubic-bezier(.34,1.56,.64,1);margin-left:6px;flex-shrink:0;}
.req-card.open .req-toggle-icon{transform:rotate(180deg);}
/* BADGES */
.badge-status,.badge-prio{padding:3px 10px;border-radius:100px;font-size:11px;font-weight:800;}
.s-open{background:#fef3c7;color:#92400e;}.s-progress{background:#dbeafe;color:#1e40af;}.s-resolved{background:#dcfce7;color:#14532d;}.s-closed{background:#f3f4f6;color:#4b5563;}
.p-high{background:#fee2e2;color:#991b1b;}.p-medium{background:#fef3c7;color:#92400e;}.p-low{background:#f0fdf4;color:#166534;}
.badge-cat{padding:3px 10px;border-radius:100px;font-size:11px;font-weight:700;background:#f0f4ff;color:#3730a3;}
/* DETAIL PANEL */
.req-detail{max-height:0;overflow:hidden;transition:max-height .55s cubic-bezier(.4,0,.2,1),opacity .4s ease,transform .4s ease;opacity:0;transform:translateY(-8px);}
.req-card.open .req-detail{max-height:3000px;opacity:1;border-top:1px solid #f0f0f0;transform:translateY(0);}
/* INFO GRID */
.detail-info{padding:16px 22px;background:#fafbff;border-bottom:1px solid #f0f0f0;display:grid;grid-template-columns:repeat(auto-fit,minmax(150px,1fr));gap:12px;animation:fadeInUp .3s ease both;}
.detail-info-item label{font-size:11px;font-weight:800;color:#9ca3af;text-transform:uppercase;letter-spacing:.5px;display:block;margin-bottom:3px;}
.detail-info-item span{font-size:13px;font-weight:700;color:#111;}
/* MESSENGER */
.conv-section{padding:18px 22px;}
.conv-title{font-size:13px;font-weight:800;color:#374151;margin-bottom:14px;display:flex;align-items:center;gap:7px;}
.conv-title i{color:#1a6fde;}
.conv-box{max-height:300px;overflow-y:auto;padding-right:4px;scroll-behavior:smooth;}
.conv-box::-webkit-scrollbar{width:4px;}
.conv-box::-webkit-scrollbar-track{background:#f0f0f0;border-radius:4px;}
.conv-box::-webkit-scrollbar-thumb{background:#c5d9f5;border-radius:4px;}
.msg-row{display:flex;margin-bottom:12px;gap:9px;animation:msgIn .3s ease both;}
.msg-row.customer{flex-direction:row;}
.msg-row.staff{flex-direction:row-reverse;}
@keyframes msgIn{from{opacity:0;transform:translateY(8px)}to{opacity:1;transform:translateY(0)}}
.msg-avatar{width:32px;height:32px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;flex-shrink:0;margin-top:2px;}
.av-customer{background:linear-gradient(135deg,#febb02,#ff8c00);color:#003580;}
.av-staff{background:linear-gradient(135deg,#1a6fde,#0055b3);color:white;}
.av-manager{background:linear-gradient(135deg,#7c3aed,#5b21b6);color:white;}
.av-admin{background:linear-gradient(135deg,#e53935,#b71c1c);color:white;}
.msg-content{max-width:65%;}
.msg-row.staff .msg-content{align-items:flex-end;display:flex;flex-direction:column;}
.msg-name-row{display:flex;align-items:center;gap:6px;margin-bottom:3px;}
.msg-row.staff .msg-name-row{flex-direction:row-reverse;}
.msg-sender{font-size:11px;font-weight:800;color:#374151;}
.msg-role-badge{font-size:10px;font-weight:800;padding:2px 7px;border-radius:100px;}
.rb-customer{background:#dbeafe;color:#1e40af;}.rb-staff{background:#dcfce7;color:#14532d;}.rb-manager{background:#ede9fe;color:#5b21b6;}.rb-admin{background:#fee2e2;color:#991b1b;}
.msg-bubble{padding:9px 13px;border-radius:12px;font-size:13px;color:#1f2937;line-height:1.6;word-break:break-word;}
.msg-row.customer .msg-bubble{background:#f0f4ff;border-radius:4px 12px 12px 12px;}
.msg-row.staff .msg-bubble{background:#f0fdf4;border-radius:12px 4px 12px 12px;}
.msg-time{font-size:11px;color:#9ca3af;margin-top:3px;}
.msg-row.staff .msg-time{text-align:right;}
/* REPLY FORM STAFF */
.reply-wrap{padding:0 22px 22px;}
.reply-inner{background:#f8faff;border:1.5px solid #e0eaff;border-radius:12px;padding:16px;}
.reply-title{font-size:13px;font-weight:800;color:#374151;margin-bottom:12px;}
.reply-textarea{width:100%;border:1.5px solid #e5e7eb;border-radius:10px;padding:11px 13px;font-size:13px;font-family:"Nunito",sans-serif;font-weight:600;color:#111;background:white;outline:none;resize:vertical;min-height:80px;transition:border-color .2s,box-shadow .2s;}
.reply-textarea:focus{border-color:#1a6fde;box-shadow:0 0 0 3px rgba(26,111,222,.1);}
.status-row{display:grid;grid-template-columns:1fr 1fr;gap:12px;margin-top:12px;}
.field-label{font-size:12px;font-weight:800;color:#374151;margin-bottom:5px;}
.field-select{width:100%;border:1.5px solid #e5e7eb;border-radius:8px;padding:9px 12px;font-size:13px;font-family:"Nunito",sans-serif;font-weight:700;color:#111;background:white;outline:none;cursor:pointer;transition:border-color .2s;}
.field-select:focus{border-color:#1a6fde;box-shadow:0 0 0 3px rgba(26,111,222,.1);}
.btn-reply-staff{display:inline-flex;align-items:center;gap:7px;background:linear-gradient(135deg,#16a34a,#15803d);color:white;font-family:"Nunito",sans-serif;font-weight:800;font-size:13px;padding:10px 22px;border-radius:10px;border:none;cursor:pointer;transition:transform .2s,box-shadow .2s;box-shadow:0 4px 14px rgba(22,163,74,.3);}
.btn-reply-staff:hover{transform:translateY(-1px);box-shadow:0 6px 20px rgba(22,163,74,.4);}
/* EMPTY */
.empty-state{text-align:center;padding:60px 20px;background:white;border-radius:var(--radius);box-shadow:0 4px 24px rgba(0,30,80,.07);}
.empty-icon{width:64px;height:64px;border-radius:50%;background:#f0f4fa;display:flex;align-items:center;justify-content:center;margin:0 auto 16px;}
.empty-icon i{font-size:28px;color:#aab;}
/* TOAST */
.toast-success{background:linear-gradient(135deg,#f0fdf4,#dcfce7);border:1.5px solid #86efac;border-radius:12px;padding:16px 22px;margin-bottom:22px;display:flex;align-items:center;gap:14px;animation:fadeInDown .4s ease both;}
.toast-icon{width:38px;height:38px;border-radius:50%;background:linear-gradient(135deg,#16a34a,#22c55e);display:flex;align-items:center;justify-content:center;flex-shrink:0;}
.toast-icon i{color:white;font-size:16px;}
@keyframes fadeInUp{from{opacity:0;transform:translateY(20px)}to{opacity:1;transform:translateY(0)}}
@keyframes pageIn{from{opacity:0;transform:translateY(12px)}to{opacity:1;transform:translateY(0)}}
body{animation:pageIn .4s ease both;}
.page-transition{position:fixed;inset:0;background:linear-gradient(135deg,#001e50,#003580);z-index:99999;opacity:0;pointer-events:none;transition:opacity .35s ease;display:flex;align-items:center;justify-content:center;}
.page-transition.show{opacity:1;pointer-events:all;}
.pt-spinner{width:44px;height:44px;border:4px solid rgba(255,198,46,.3);border-top-color:#ffc62e;border-radius:50%;animation:spin .7s linear infinite;}
@keyframes spin{to{transform:rotate(360deg)}}
.resolved-section{margin-top:32px;}
.resolved-toggle{display:flex;align-items:center;gap:10px;cursor:pointer;padding:14px 20px;background:white;border-radius:12px;box-shadow:0 2px 12px rgba(0,30,80,.06);border:1.5px solid #e8edf5;user-select:none;transition:background .15s;}
.resolved-toggle:hover{background:#f8fffe;}
.resolved-toggle-title{font-size:15px;font-weight:800;color:#374151;flex:1;}
.resolved-toggle-icon{font-size:13px;color:#aaa;transition:transform .35s cubic-bezier(.34,1.56,.64,1);}
.resolved-section.open .resolved-toggle-icon{transform:rotate(180deg);}
.resolved-list{max-height:0;overflow:hidden;transition:max-height .5s cubic-bezier(.4,0,.2,1),opacity .4s;opacity:0;margin-top:0;}
.resolved-section.open .resolved-list{max-height:5000px;opacity:1;margin-top:12px;}
.req-card.closed-card{opacity:0.7;border-color:#d1d5db;}
@keyframes fadeInDown{from{opacity:0;transform:translateY(-16px)}to{opacity:1;transform:translateY(0)}}
iframe.reply-frame{display:none;width:0;height:0;border:none;}
.btn-close-req{display:inline-flex;align-items:center;gap:7px;background:linear-gradient(135deg,#e53935,#b71c1c);color:white;font-family:"Nunito",sans-serif;font-weight:800;font-size:13px;padding:10px 20px;border-radius:10px;border:none;cursor:pointer;transition:transform .2s,box-shadow .2s;box-shadow:0 4px 14px rgba(229,57,53,.3);}
.btn-close-req:hover{transform:translateY(-1px);box-shadow:0 6px 20px rgba(229,57,53,.4);}
.conv-closed-notice{text-align:center;padding:10px 16px;background:#f3f4f6;border-radius:8px;font-size:13px;color:#6b7280;font-weight:600;margin-top:8px;}
.btn-delete-req{display:inline-flex;align-items:center;gap:5px;padding:5px 12px;border-radius:7px;border:1.5px solid #fca5a5;background:#fff5f5;color:#e53935;font-size:12px;font-weight:800;cursor:pointer;transition:all .2s;font-family:"Nunito",sans-serif;}
.btn-delete-req:hover{background:#fee2e2;border-color:#e53935;}
.sending-indicator{display:none;align-items:center;gap:7px;font-size:12px;color:#16a34a;font-weight:700;margin-top:7px;}
.sending-indicator.show{display:flex;}
</style>
</head>
<body>

<!-- TOPBAR -->
<div class="topbar">
  <a class="topbar-brand" href="MainController?action=viewSupportRequests">
    <i class="fa-solid fa-headset"></i> Au-Delà Support
  </a>
  <div class="topbar-right">
    <span class="topbar-user"><i class="fa-solid fa-user-tie" style="margin-right:5px"></i>${sessionScope.user.name}</span>
    <a href="staff.jsp" class="btn-topbar btn-topbar-outline"><i class="fa-solid fa-gauge"></i> Dashboard</a>
    <a href="MainController?action=logout" class="btn-topbar btn-topbar-gold"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
  </div>
</div>

<!-- HERO -->
<section class="support-hero">
  <div class="container hero-inner">
    <div class="hero-badge"><i class="fa-solid fa-headset"></i> QUẢN LÝ HỖ TRỢ</div>
    <h1 class="hero-title">Yêu cầu hỗ trợ <span>khách hàng</span></h1>
    <p class="hero-sub">Xem và phản hồi các yêu cầu theo thời gian thực</p>
  </div>
</section>

<!-- BODY -->
<div class="page-body">
  <div class="container">

    <c:if test="${not empty sessionScope.message}">
      <div class="toast-success">
        <div class="toast-icon"><i class="fa-solid fa-check"></i></div>
        <div style="font-size:14px;font-weight:700;color:#14532d;">${sessionScope.message}</div>
      </div>
      <c:remove var="message" scope="session"/>
    </c:if>
    <c:if test="${not empty sessionScope.error}">
      <div class="alert alert-danger rounded-3 mb-4">${sessionScope.error}</div>
      <c:remove var="error" scope="session"/>
    </c:if>

    <!-- STATS -->
    <div class="stats-row">
      <div class="stat-card">
        <div class="stat-icon total"><i class="fa-solid fa-list-check"></i></div>
        <div><div class="stat-num">${fn:length(requests)}</div><div class="stat-label">Tổng yêu cầu</div></div>
      </div>
      <div class="stat-card">
        <div class="stat-icon open"><i class="fa-regular fa-circle-dot"></i></div>
        <div>
          <div class="stat-num">
            <c:set var="openCount" value="0"/>
            <c:forEach var="r" items="${requests}"><c:if test="${r.status == 'OPEN'}"><c:set var="openCount" value="${openCount + 1}"/></c:if></c:forEach>
            ${openCount}
          </div>
          <div class="stat-label">Đang mở</div>
        </div>
      </div>
      <div class="stat-card">
        <div class="stat-icon progress"><i class="fa-solid fa-spinner"></i></div>
        <div>
          <div class="stat-num">
            <c:set var="progCount" value="0"/>
            <c:forEach var="r" items="${requests}"><c:if test="${r.status == 'IN_PROGRESS'}"><c:set var="progCount" value="${progCount + 1}"/></c:if></c:forEach>
            ${progCount}
          </div>
          <div class="stat-label">Đang xử lý</div>
        </div>
      </div>
      <div class="stat-card">
        <div class="stat-icon resolved"><i class="fa-solid fa-check-circle"></i></div>
        <div>
          <div class="stat-num">
            <c:set var="resolvedCount" value="0"/>
            <c:forEach var="r" items="${requests}"><c:if test="${r.status == 'RESOLVED'}"><c:set var="resolvedCount" value="${resolvedCount + 1}"/></c:if></c:forEach>
            ${resolvedCount}
          </div>
          <div class="stat-label">Đã giải quyết</div>
        </div>
      </div>
    </div>

    <!-- HEADER -->
    <div class="page-header">
      <div>
        <h2 class="page-header-title">Danh sách yêu cầu</h2>
        <p class="page-header-sub">Nhấn vào từng yêu cầu để xem chi tiết và phản hồi</p>
      </div>
    </div>

    <!-- EMPTY -->
    <c:if test="${empty requests}">
      <div class="empty-state">
        <div class="empty-icon"><i class="fa-regular fa-folder-open"></i></div>
        <h4 style="font-size:16px;font-weight:800;color:#374151;">Chưa có yêu cầu hỗ trợ nào</h4>
        <p style="font-size:13px;color:#9ca3af;">Các yêu cầu từ khách hàng sẽ xuất hiện ở đây.</p>
      </div>
    </c:if>

    <!-- REQUEST CARDS - active only -->
    <c:forEach var="r" items="${requests}" varStatus="vs">
      <c:set var="curReplies" value="${repliesList[vs.index]}"/>
      <c:if test="${r.status != 'CLOSED' && r.status != 'RESOLVED'}">
      <div class="req-card" id="card-${r.requestID}">

        <div class="req-card-header" onclick="toggleCard(${r.requestID})">
          <div class="req-num ${r.priority == 'HIGH' ? 'high' : ''}">${r.requestID}</div>
          <div class="req-customer">
            <div class="req-customer-name">${r.customerName}</div>
            <div class="req-customer-email">${r.customerEmail}</div>
          </div>
          <div class="req-subject" title="${r.subject}">${r.subject}</div>
          <div class="req-badges">
            <c:choose>
              <c:when test="${r.priority == 'HIGH'}"><span class="badge-prio p-high">🔴 Khẩn cấp</span></c:when>
              <c:when test="${r.priority == 'MEDIUM'}"><span class="badge-prio p-medium">🟡 TB</span></c:when>
              <c:otherwise><span class="badge-prio p-low">🟢 Thấp</span></c:otherwise>
            </c:choose>
            <c:choose>
              <c:when test="${r.status == 'OPEN'}"><span class="badge-status s-open">📬 Mở</span></c:when>
              <c:when test="${r.status == 'IN_PROGRESS'}"><span class="badge-status s-progress">⚙️ Xử lý</span></c:when>
              <c:when test="${r.status == 'RESOLVED'}"><span class="badge-status s-resolved">✅ Xong</span></c:when>
              <c:otherwise><span class="badge-status s-closed">🔒 Đóng</span></c:otherwise>
            </c:choose>
            <span class="badge-cat">${r.category}</span>
          </div>
          <div class="req-meta-time">${r.createdAt}</div>
          <button class="btn-delete-req" onclick="deleteRequest(event,${r.requestID})">
            <i class="fa-solid fa-trash"></i> Xóa
          </button>
          <i class="fa-solid fa-chevron-down req-toggle-icon"></i>
        </div>

        <div class="req-detail">
          <!-- INFO -->
          <div class="detail-info">
  <div class="detail-info-item"><label>Khách hàng</label><span>${r.customerName}</span></div>
  <div class="detail-info-item"><label>Email</label><span>${r.customerEmail}</span></div>
  <div class="detail-info-item"><label>Booking ID</label><span>${not empty r.bookingID ? r.bookingID : '—'}</span></div>
  <div class="detail-info-item"><label>Loại vấn đề</label><span>${r.category}</span></div>
  <div class="detail-info-item"><label>Ngày gửi</label><span>${r.createdAt}</span></div>

  <c:if test="${not empty r.fileName}">
    <div class="detail-info-item">
      <label>File đính kèm</label>
      <span>
        <a href="MainController?action=downloadSupportFile&fileName=${r.fileName}"
           style="color:#1a6fde;font-weight:800;text-decoration:none;">
          <i class="fa-solid fa-download"></i> ${r.fileName}
        </a>
      </span>
    </div>
  </c:if>

  <c:if test="${empty r.fileName}">
    <div class="detail-info-item">
      <label>File đính kèm</label>
      <span>—</span>
    </div>
  </c:if>
</div>

          <!-- CONVERSATION -->
          <div class="conv-section">
            <div class="conv-title"><i class="fa-solid fa-comments"></i> Cuộc trò chuyện</div>
            <div class="conv-box" id="convBox-${r.requestID}">
              <%-- Tin nhắn gốc --%>
              <div class="msg-row customer">
                <div class="msg-avatar av-customer">${fn:substring(r.customerName,0,1)}</div>
                <div class="msg-content">
                  <div class="msg-name-row">
                    <span class="msg-sender">${r.customerName}</span>
                    <span class="msg-role-badge rb-customer">CUSTOMER</span>
                  </div>
                  <div class="msg-bubble">${r.message}</div>
                  <div class="msg-time">${r.createdAt}</div>
                </div>
              </div>
              <%-- Replies được load khi click Open --%>
              <div id="replies-${r.requestID}">
                <c:forEach var="rp" items="${curReplies}">
                  <c:choose>
                    <c:when test="${rp.senderRole == 'CUSTOMER'}">
                      <div class="msg-row customer">
                        <div class="msg-avatar av-customer">${fn:substring(rp.senderName,0,1)}</div>
                        <div class="msg-content">
                          <div class="msg-name-row"><span class="msg-sender">${rp.senderName}</span><span class="msg-role-badge rb-customer">CUSTOMER</span></div>
                          <div class="msg-bubble">${rp.replyMessage}</div>
                          <div class="msg-time">${rp.createdAt}</div>
                        </div>
                      </div>
                    </c:when>
                    <c:otherwise>
                      <div class="msg-row staff">
                        <div class="msg-avatar av-${fn:toLowerCase(rp.senderRole)}">${fn:substring(rp.senderName,0,1)}</div>
                        <div class="msg-content">
                          <div class="msg-name-row"><span class="msg-sender">${rp.senderName}</span><span class="msg-role-badge rb-${fn:toLowerCase(rp.senderRole)}">${rp.senderRole}</span></div>
                          <div class="msg-bubble">${rp.replyMessage}</div>
                          <div class="msg-time">${rp.createdAt}</div>
                        </div>
                      </div>
                    </c:otherwise>
                  </c:choose>
                </c:forEach>
                <c:if test="${empty curReplies}">
                  <div style="text-align:center;padding:10px;color:#9ca3af;font-size:12px;font-style:italic;">Chưa có phản hồi nào</div>
                </c:if>
              </div>
            </div>
          </div>

          <!-- REPLY FORM STAFF -->
          <div class="reply-wrap">
            <div class="reply-inner">
              <div class="reply-title"><i class="fa-solid fa-reply" style="color:#16a34a;margin-right:6px"></i>Phản hồi & Cập nhật</div>
              <form action="MainController" method="post"
                    target="staffReplyFrame-${r.requestID}"
                    id="staffForm-${r.requestID}"
                    onsubmit="onStaffReply(this,'${r.requestID}','${sessionScope.user.name}','${sessionScope.user.role}')">
                <input type="hidden" name="action" value="replySupport">
                <input type="hidden" name="requestID" value="${r.requestID}">
                <textarea class="reply-textarea" name="replyMessage"
                          placeholder="Nhập phản hồi cho khách hàng..."></textarea>
                <div class="status-row">
                  <div>
                    <div class="field-label">Cập nhật trạng thái</div>
                    <select name="status" class="field-select">
                      <option value="IN_PROGRESS" <c:if test="${r.status == 'IN_PROGRESS' || r.status == 'OPEN'}">selected</c:if>>⚙️ Đang xử lý</option>
                      <option value="RESOLVED" <c:if test="${r.status == 'RESOLVED'}">selected</c:if>>✅ Đã giải quyết</option>
                    </select>
                  </div>
                  <div>
                    <div class="field-label">Cập nhật ưu tiên</div>
                    <select name="priority" class="field-select">
                      <option value="LOW" <c:if test="${r.priority == 'LOW'}">selected</c:if>>🟢 LOW</option>
                      <option value="MEDIUM" <c:if test="${r.priority == 'MEDIUM'}">selected</c:if>>🟡 MEDIUM</option>
                      <option value="HIGH" <c:if test="${r.priority == 'HIGH'}">selected</c:if>>🔴 HIGH</option>
                    </select>
                  </div>
                </div>
                <div style="display:flex;gap:10px;align-items:center;flex-wrap:wrap;margin-top:16px;">
                  <button type="submit" class="btn-reply-staff" id="btnStaff-${r.requestID}">
                    <i class="fa-solid fa-paper-plane"></i> Gửi phản hồi
                  </button>
                  <button type="button" class="btn-close-req"
                          onclick="closeRequest(${r.requestID})"
                          id="btnClose-${r.requestID}"
                          <c:if test="${r.status == 'CLOSED'}">disabled style="opacity:.5;cursor:not-allowed;"</c:if>>
                    <i class="fa-solid fa-lock"></i> Đóng yêu cầu
                  </button>
                </div>
                <div class="sending-indicator" id="staffSending-${r.requestID}">
                  <i class="fa-solid fa-circle-notch fa-spin"></i> Đang gửi...
                </div>
              </form>
              <iframe name="staffReplyFrame-${r.requestID}" class="reply-frame" id="staffIframe-${r.requestID}"></iframe>
            </div>
          </div>

        </div>
      </div>
      </c:if>
    </c:forEach>

    <!-- RESOLVED / CLOSED SECTION (dropdown) -->
    <c:set var="doneCount" value="0"/>
    <c:forEach var="r" items="${requests}">
      <c:if test="${r.status == 'CLOSED' || r.status == 'RESOLVED'}">
        <c:set var="doneCount" value="${doneCount + 1}"/>
      </c:if>
    </c:forEach>
    <c:if test="${doneCount > 0}">
      <div class="resolved-section" id="resolvedSection">
        <div class="resolved-toggle" onclick="toggleResolved()">
          <div class="resolved-toggle-title">
            <i class="fa-solid fa-check-circle" style="color:#16a34a;margin-right:8px"></i>
            Đã giải quyết / Đã đóng
            <span style="background:#dcfce7;color:#14532d;font-size:12px;padding:2px 10px;border-radius:100px;margin-left:8px;">${doneCount}</span>
          </div>
          <i class="fa-solid fa-chevron-down resolved-toggle-icon"></i>
        </div>
        <div class="resolved-list">
          <c:forEach var="r" items="${requests}" varStatus="vs">
            <c:set var="curReplies" value="${repliesList[vs.index]}"/>
            <c:if test="${r.status == 'CLOSED' || r.status == 'RESOLVED'}">
              <div class="req-card closed-card" id="card-${r.requestID}">
                <div class="req-card-header" onclick="toggleCard(${r.requestID})">
                  <div class="req-num ${r.priority == 'HIGH' ? 'high' : ''}">${r.requestID}</div>
                  <div class="req-customer">
                    <div class="req-customer-name">${r.customerName}</div>
                    <div class="req-customer-email">${r.customerEmail}</div>
                  </div>
                  <div class="req-subject">${r.subject}</div>
                  <div class="req-badges">
                    <c:choose>
                      <c:when test="${r.status == 'RESOLVED'}"><span class="badge-status s-resolved">✅ Đã giải quyết</span></c:when>
                      <c:otherwise><span class="badge-status s-closed">🔒 Đã đóng</span></c:otherwise>
                    </c:choose>
                    <span class="badge-cat">${r.category}</span>
                  </div>
                  <div class="req-meta-time">${r.createdAt}</div>
                  <i class="fa-solid fa-chevron-down req-toggle-icon"></i>
                </div>
                <div class="req-detail">
                  <div class="detail-info">
  <div class="detail-info-item"><label>Khách hàng</label><span>${r.customerName}</span></div>
  <div class="detail-info-item"><label>Email</label><span>${r.customerEmail}</span></div>
  <div class="detail-info-item"><label>Loại vấn đề</label><span>${r.category}</span></div>
  <div class="detail-info-item"><label>Ngày gửi</label><span>${r.createdAt}</span></div>

  <c:if test="${not empty r.fileName}">
    <div class="detail-info-item">
      <label>File đính kèm</label>
      <span>
        <a href="MainController?action=downloadSupportFile&fileName=${r.fileName}"
           style="color:#1a6fde;font-weight:800;text-decoration:none;">
          <i class="fa-solid fa-download"></i> ${r.fileName}
        </a>
      </span>
    </div>
  </c:if>

  <c:if test="${empty r.fileName}">
    <div class="detail-info-item">
      <label>File đính kèm</label>
      <span>—</span>
    </div>
  </c:if>
</div>
                  <div class="conv-section">
                    <div class="conv-title"><i class="fa-solid fa-comments"></i> Cuộc trò chuyện</div>
                    <div class="conv-box" id="convBox-${r.requestID}">
                      <div class="msg-row customer">
                        <div class="msg-avatar av-customer">${fn:substring(r.customerName,0,1)}</div>
                        <div class="msg-content">
                          <div class="msg-name-row"><span class="msg-sender">${r.customerName}</span><span class="msg-role-badge rb-customer">CUSTOMER</span></div>
                          <div class="msg-bubble">${r.message}</div>
                          <div class="msg-time">${r.createdAt}</div>
                        </div>
                      </div>
                      <div id="replies-${r.requestID}">
                        <div style="text-align:center;padding:10px;color:#9ca3af;font-size:12px;">
                          <a href="MainController?action=downloadSupportConversation&requestID=${r.requestID}"
   style="color:#1a6fde;font-weight:700;text-decoration:none;">
    <i class="fa-solid fa-arrow-down-to-line"></i> Tải cuộc trò chuyện
</a>
                        </div>
                      </div>
                    </div>
                    <div class="conv-closed-notice" style="margin-top:10px;">🔒 Yêu cầu này đã được đóng.</div>
                  </div>
                </div>
              </div>
            </c:if>
          </c:forEach>
        </div>
      </div>
    </c:if>

  </div>
</div>
<iframe name="deleteFrame" id="deleteFrame" style="display:none;width:0;height:0;border:none;"></iframe>
<form id="deleteForm" action="MainController" method="post" target="deleteFrame" style="display:none;">
  <input type="hidden" name="action" value="deleteSupportRequest">
  <input type="hidden" name="requestID" id="deleteRequestID" value="">
</form>

<script>
function toggleCard(id){
  var card=document.getElementById("card-"+id);
  card.classList.toggle("open");
  if(card.classList.contains("open")){
    setTimeout(function(){
      var box=document.getElementById("convBox-"+id);
      if(box) box.scrollTop=box.scrollHeight;
    },500);
  }
}

function onStaffReply(form, requestID, senderName, senderRole){
  var textarea=form.querySelector("textarea[name=replyMessage]");
  var msg=textarea.value.trim();
  var btn=document.getElementById("btnStaff-"+requestID);
  var sending=document.getElementById("staffSending-"+requestID);
  btn.style.opacity="0.6";btn.style.pointerEvents="none";
  sending.classList.add("show");

  var iframe=document.getElementById("staffIframe-"+requestID);
  iframe.onload=function(){
    btn.style.opacity="";btn.style.pointerEvents="";
    sending.classList.remove("show");
    if(msg){
      var box=document.getElementById("convBox-"+requestID);
      var role=(senderRole||"STAFF").toUpperCase();
      var avClass="av-"+(role=="MANAGER"?"manager":role=="ADMIN"?"admin":"staff");
      var rbClass="rb-"+(role=="MANAGER"?"manager":role=="ADMIN"?"admin":"staff");
      var bubble=document.createElement("div");
      bubble.className="msg-row staff";
      bubble.innerHTML=
        "<div class=\"msg-avatar "+avClass+"\">"+esc(senderName.charAt(0))+"</div>"+
        "<div class=\"msg-content\">"+
          "<div class=\"msg-name-row\"><span class=\"msg-sender\">"+esc(senderName)+"</span><span class=\"msg-role-badge "+rbClass+"\">"+role+"</span></div>"+
          "<div class=\"msg-bubble\">"+esc(msg).replace(/\n/g,"<br>")+"</div>"+
          "<div class=\"msg-time\">"+new Date().toLocaleString("vi-VN")+"</div>"+
        "</div>";
      // Remove the "load replies" link if present
      var repliesDiv=document.getElementById("replies-"+requestID);
      if(repliesDiv && repliesDiv.innerHTML.includes("Tải cuộc trò chuyện")){
        repliesDiv.innerHTML="";
      }
      box.appendChild(bubble);
      textarea.value="";
      box.scrollTop=box.scrollHeight;
    }
    iframe.onload=null;
  };
  return true;
}

function deleteRequest(e, requestID){
  e.stopPropagation(); // không toggle card
  if(!confirm("Bạn có chắc muốn xóa yêu cầu này không? Hành động này không thể hoàn tác!")) return;

  document.getElementById("deleteRequestID").value = requestID;
  var iframe = document.getElementById("deleteFrame");
  iframe.onload = function(){
    // Xóa card khỏi DOM
    var card = document.getElementById("card-"+requestID);
    if(card) {
      card.style.transition="opacity .3s,transform .3s";
      card.style.opacity="0";
      card.style.transform="translateX(20px)";
      setTimeout(function(){ card.remove(); }, 300);
    }
    iframe.onload = null;
  };
  document.getElementById("deleteForm").submit();
}

function toggleResolved(){
  document.getElementById("resolvedSection").classList.toggle("open");
}
function esc(t){
  return String(t).replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;").replace(/"/g,"&quot;");
}

function closeRequest(requestID){
  if(!confirm("Bạn có chắc muốn đóng yêu cầu này không?")) return;
  var form=document.getElementById("staffForm-"+requestID);
  // Set status = CLOSED
  form.querySelector("select[name=status]").value="CLOSED";
  var textarea=form.querySelector("textarea[name=replyMessage]");
  var oldMsg=textarea.value;
  if(!oldMsg.trim()) textarea.value="[Yêu cầu đã được đóng bởi nhân viên hỗ trợ]";

  var btn=document.getElementById("btnClose-"+requestID);
  var sending=document.getElementById("staffSending-"+requestID);
  btn.style.opacity="0.6"; btn.style.pointerEvents="none";
  sending.classList.add("show");

  var iframe=document.getElementById("staffIframe-"+requestID);
  iframe.onload=function(){
    btn.style.opacity=""; btn.style.pointerEvents="";
    btn.disabled=true; btn.style.opacity="0.5"; btn.style.cursor="not-allowed";
    sending.classList.remove("show");

    // Append tin nhắn đóng request
    var box=document.getElementById("convBox-"+requestID);
    var bubble=document.createElement("div");
    bubble.className="msg-row staff";
    bubble.innerHTML=
      "<div class=\"msg-avatar av-staff\">"+esc(document.querySelector(".topbar-user").textContent.trim().charAt(0))+"</div>"+
      "<div class=\"msg-content\">"+
        "<div class=\"msg-name-row\"><span class=\"msg-sender\">"+esc(document.querySelector(".topbar-user").textContent.trim())+"</span><span class=\"msg-role-badge rb-staff\">STAFF</span></div>"+
        "<div class=\"msg-bubble\">"+(textarea.value||"[Đã đóng]")+"</div>"+
        "<div class=\"msg-time\">"+new Date().toLocaleString("vi-VN")+"</div>"+
      "</div>";
    box.appendChild(bubble);

    // Hiện thông báo đã đóng
    var notice=document.createElement("div");
    notice.className="conv-closed-notice";
    notice.innerHTML="🔒 Yêu cầu đã được đóng. Khách hàng không thể phản hồi thêm.";
    box.appendChild(notice);

    // Cập nhật badge status trên header card
    var card=document.getElementById("card-"+requestID);
    var statusBadge=card.querySelector(".badge-status");
    if(statusBadge) statusBadge.outerHTML="<span class=\"badge-status s-closed\">🔒 Đã đóng</span>";
    // Đổi màu viền card sang xám
    card.style.borderColor="#d1d5db";
    card.style.opacity="0.85";

    textarea.value=oldMsg;
    box.scrollTop=box.scrollHeight;
    iframe.onload=null;
  };

  // Submit form
  form.submit();
}

// Auto-open từ URL param
var urlParams=new URLSearchParams(window.location.search);
var openCard=urlParams.get("openCard") || "${openCard}";
if(openCard){
  var card=document.getElementById("card-"+openCard);
  if(card){
    card.classList.add("open");
    setTimeout(function(){card.scrollIntoView({behavior:"smooth",block:"center"});},300);
  }
}
// Page transition
document.querySelectorAll('.btn-tb, .topbar-brand').forEach(function(link){
  link.addEventListener('click',function(e){
    var href=this.getAttribute('href');
    if(!href||href.startsWith('#')||href.startsWith('javascript')) return;
    e.preventDefault();
    document.getElementById('pageTransition').classList.add('show');
    setTimeout(function(){window.location.href=href;},350);
  });
});
</script>
<div class="page-transition" id="pageTransition"><div class="pt-spinner"></div></div>
</body>
</html>