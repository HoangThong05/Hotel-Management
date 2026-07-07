<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@page import="utils.DbUtils,java.sql.*"%>
<%
    int totalUsers=0, totalBookings=0, totalCustomers=0, totalManagers=0, totalStaff=0;
    try (Connection _con = DbUtils.getConnection()) {
        ResultSet _rs;
        _rs = _con.createStatement().executeQuery("SELECT COUNT(*) FROM Users");
        if(_rs.next()) totalUsers = _rs.getInt(1);
        _rs = _con.createStatement().executeQuery("SELECT COUNT(*) FROM Bookings");
        if(_rs.next()) totalBookings = _rs.getInt(1);
        _rs = _con.createStatement().executeQuery("SELECT COUNT(*) FROM Users WHERE role='CUSTOMER'");
        if(_rs.next()) totalCustomers = _rs.getInt(1);
        _rs = _con.createStatement().executeQuery("SELECT COUNT(*) FROM Users WHERE role='MANAGER'");
        if(_rs.next()) totalManagers = _rs.getInt(1);
        _rs = _con.createStatement().executeQuery("SELECT COUNT(*) FROM Users WHERE role='STAFF'");
        if(_rs.next()) totalStaff = _rs.getInt(1);
    } catch(Exception _e) {}
    request.setAttribute("totalUsers", totalUsers);
    request.setAttribute("totalBookings", totalBookings);
    request.setAttribute("totalCustomers", totalCustomers);
    request.setAttribute("totalManagers", totalManagers);
    request.setAttribute("totalStaff", totalStaff);
%>
<!doctype html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard – Au-Delà</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
*,*::before,*::after{box-sizing:border-box;}
body{font-family:"Nunito",sans-serif;margin:0;background:#f0f4fa;min-height:100vh;animation:pageIn .4s ease both;}
@keyframes pageIn{from{opacity:0;transform:translateY(12px)}to{opacity:1;transform:translateY(0)}}
@keyframes fadeInUp{from{opacity:0;transform:translateY(20px)}to{opacity:1;transform:translateY(0)}}
@keyframes spin{to{transform:rotate(360deg)}}
/* TOPBAR */
.topbar{background:linear-gradient(135deg,#1f2933,#2d3748);padding:14px 32px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:999;box-shadow:0 2px 20px rgba(0,0,0,.3);}
.topbar-brand{font-size:21px;font-weight:900;color:#ffc62e;text-decoration:none;display:flex;align-items:center;gap:9px;}
.topbar-right{display:flex;align-items:center;gap:10px;}
.topbar-user{color:rgba(255,255,255,.85);font-size:14px;font-weight:700;display:flex;align-items:center;gap:7px;}
.topbar-avatar{width:32px;height:32px;border-radius:50%;background:linear-gradient(135deg,#e53935,#b71c1c);display:flex;align-items:center;justify-content:center;font-size:13px;font-weight:900;color:white;}
.btn-tb{display:inline-flex;align-items:center;gap:6px;padding:8px 18px;border-radius:9px;font-size:13px;font-weight:800;text-decoration:none;transition:all .2s;border:none;font-family:"Nunito",sans-serif;}
.btn-tb-outline{background:rgba(255,255,255,.1);color:white;border:1.5px solid rgba(255,255,255,.3);}
.btn-tb-outline:hover{background:rgba(255,255,255,.2);color:white;transform:translateY(-1px);}
.btn-tb-gold{background:linear-gradient(135deg,#ffc62e,#ff8c00);color:#1f2933;font-weight:900;}
.btn-tb-gold:hover{box-shadow:0 4px 16px rgba(255,198,46,.45);transform:translateY(-1px);}
/* HERO */
.hero{background:linear-gradient(135deg,#1f2933 0%,#2d3748 50%,#4a5568 100%);padding:40px 0 48px;position:relative;overflow:hidden;}
.hero::before{content:"";position:absolute;inset:0;background:radial-gradient(ellipse 70% 90% at 80% 50%,rgba(255,198,46,.12) 0%,transparent 70%);}
.hero::after{content:"";position:absolute;bottom:-1px;left:0;right:0;height:40px;background:#f0f4fa;clip-path:ellipse(55% 100% at 50% 100%);}
.hero-inner{position:relative;z-index:1;}
.hero-badge{display:inline-flex;align-items:center;gap:8px;background:rgba(229,57,53,.2);border:1px solid rgba(229,57,53,.4);color:#fc8181;font-size:11px;font-weight:800;padding:5px 14px;border-radius:100px;letter-spacing:1.2px;text-transform:uppercase;margin-bottom:14px;}
.hero-title{font-size:32px;font-weight:900;color:white;margin:0 0 8px;}
.hero-title span{color:#ffc62e;}
.hero-sub{color:rgba(255,255,255,.6);font-size:15px;margin:0;}
.hero-user{margin-top:16px;display:flex;align-items:center;gap:10px;}
.hero-user-avatar{width:44px;height:44px;border-radius:50%;background:linear-gradient(135deg,#e53935,#b71c1c);display:flex;align-items:center;justify-content:center;font-size:18px;font-weight:900;color:white;border:3px solid rgba(255,255,255,.3);}
.hero-user-name{color:white;font-size:16px;font-weight:800;}
.hero-user-role{color:rgba(255,255,255,.6);font-size:12px;font-weight:600;}
/* BODY */
.page-body{padding:36px 0 60px;}
/* STATS */
.stats-grid{display:grid;grid-template-columns:repeat(5,1fr);gap:16px;margin-bottom:28px;}
@media(max-width:1100px){.stats-grid{grid-template-columns:repeat(3,1fr);}}
@media(max-width:600px){.stats-grid{grid-template-columns:1fr 1fr;}}
.stat-card{background:white;border-radius:16px;padding:18px 22px;box-shadow:0 4px 20px rgba(0,0,0,.07);border:1.5px solid #e8edf5;animation:fadeInUp .4s ease both;display:flex;align-items:center;gap:14px;}

.stat-icon{width:44px;height:44px;border-radius:12px;display:flex;align-items:center;justify-content:center;font-size:19px;margin-bottom:12px;}
.si-users{background:linear-gradient(135deg,#dbeafe,#bfdbfe);color:#1e40af;}
.si-bookings{background:linear-gradient(135deg,#dcfce7,#bbf7d0);color:#14532d;}
.si-customers{background:linear-gradient(135deg,#fef3c7,#fde68a);color:#78350f;}
.si-managers{background:linear-gradient(135deg,#ede9fe,#ddd6fe);color:#5b21b6;}
.si-staff{background:linear-gradient(135deg,#fce7f3,#fbcfe8);color:#831843;}
.stat-num{font-size:32px;font-weight:900;color:#0a1a3e;line-height:1;margin-bottom:6px;letter-spacing:-1px;}
.stat-label{font-size:11px;color:#9ca3af;font-weight:700;text-transform:uppercase;letter-spacing:.8px;margin-top:2px;}
/* MODULE GRID */
.module-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:20px;margin-bottom:28px;}
@media(max-width:1100px){.module-grid{grid-template-columns:1fr 1fr;}}
@media(max-width:600px){.module-grid{grid-template-columns:1fr;}}
.module-card{background:white;border-radius:18px;box-shadow:0 4px 24px rgba(0,0,0,.08);border:1.5px solid #e8edf5;overflow:hidden;transition:box-shadow .3s,transform .3s;animation:fadeInUp .4s ease both;}
.module-card:hover{box-shadow:0 12px 40px rgba(0,0,0,.14);transform:translateY(-4px);}
.module-card-top{height:6px;}
.mc-dark .module-card-top{background:linear-gradient(90deg,#1f2933,#4a5568);}
.mc-blue .module-card-top{background:linear-gradient(90deg,#1a6fde,#0055b3);}
.mc-red .module-card-top{background:linear-gradient(90deg,#e53935,#b71c1c);}
.mc-green .module-card-top{background:linear-gradient(90deg,#16a34a,#15803d);}
.mc-amber .module-card-top{background:linear-gradient(90deg,#d97706,#b45309);}
.mc-purple .module-card-top{background:linear-gradient(90deg,#7c3aed,#5b21b6);}
.module-card-body{padding:22px 24px 24px;display:flex;flex-direction:column;height:calc(100% - 6px);}
.module-icon{width:48px;height:48px;border-radius:13px;display:flex;align-items:center;justify-content:center;font-size:20px;margin-bottom:14px;}
.mi-dark{background:linear-gradient(135deg,#e2e8f0,#cbd5e1);color:#1f2933;}
.mi-blue{background:linear-gradient(135deg,#dbeafe,#bfdbfe);color:#1e40af;}
.mi-red{background:linear-gradient(135deg,#fee2e2,#fecaca);color:#991b1b;}
.mi-green{background:linear-gradient(135deg,#dcfce7,#bbf7d0);color:#14532d;}
.mi-amber{background:linear-gradient(135deg,#fef3c7,#fde68a);color:#78350f;}
.mi-purple{background:linear-gradient(135deg,#ede9fe,#ddd6fe);color:#5b21b6;}
.module-title{font-size:17px;font-weight:900;color:#0a1a3e;margin-bottom:6px;}
.module-desc{font-size:13px;color:#6b7280;line-height:1.6;margin-bottom:16px;flex:1;}
.module-note{font-size:11px;color:#9ca3af;margin-top:8px;display:flex;align-items:center;gap:5px;}
.btn-module{display:flex;align-items:center;justify-content:center;gap:8px;width:100%;padding:11px;border-radius:10px;font-size:14px;font-weight:800;text-decoration:none;transition:all .2s;border:none;font-family:"Nunito",sans-serif;}
.btn-module-dark{background:linear-gradient(135deg,#1f2933,#2d3748);color:white;box-shadow:0 4px 14px rgba(31,41,51,.3);}
.btn-module-dark:hover{box-shadow:0 6px 20px rgba(31,41,51,.45);color:white;transform:translateY(-1px);}
.btn-module-blue{background:linear-gradient(135deg,#1a6fde,#0055b3);color:white;box-shadow:0 4px 14px rgba(26,111,222,.3);}
.btn-module-blue:hover{box-shadow:0 6px 20px rgba(26,111,222,.45);color:white;transform:translateY(-1px);}
.btn-module-red{background:linear-gradient(135deg,#e53935,#b71c1c);color:white;box-shadow:0 4px 14px rgba(229,57,53,.3);}
.btn-module-red:hover{box-shadow:0 6px 20px rgba(229,57,53,.45);color:white;transform:translateY(-1px);}
.btn-module-green{background:linear-gradient(135deg,#16a34a,#15803d);color:white;box-shadow:0 4px 14px rgba(22,163,74,.3);}
.btn-module-green:hover{box-shadow:0 6px 20px rgba(22,163,74,.45);color:white;transform:translateY(-1px);}
.btn-module-amber{background:linear-gradient(135deg,#d97706,#b45309);color:white;box-shadow:0 4px 14px rgba(217,119,6,.3);}
.btn-module-amber:hover{box-shadow:0 6px 20px rgba(217,119,6,.45);color:white;transform:translateY(-1px);}
.btn-module-purple{background:linear-gradient(135deg,#7c3aed,#5b21b6);color:white;box-shadow:0 4px 14px rgba(124,58,237,.3);}
.btn-module-purple:hover{box-shadow:0 6px 20px rgba(124,58,237,.45);color:white;transform:translateY(-1px);}
/* ROLES CARD */
.roles-card{background:white;border-radius:16px;box-shadow:0 4px 20px rgba(0,0,0,.07);border:1.5px solid #e8edf5;padding:24px;animation:fadeInUp .5s ease both;}
.roles-title{font-size:16px;font-weight:900;color:#0a1a3e;margin-bottom:18px;display:flex;align-items:center;gap:8px;}
.roles-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:12px;}
@media(max-width:700px){.roles-grid{grid-template-columns:1fr 1fr;}}
.role-item{border-radius:12px;padding:14px 16px;border:1.5px solid;}
.role-admin{background:#fff1f2;border-color:#fecdd3;}.role-admin .role-name{color:#9f1239;font-size:14px;font-weight:900;}.role-admin .role-desc{color:#be123c;font-size:12px;}
.role-manager{background:#eff6ff;border-color:#bfdbfe;}.role-manager .role-name{color:#1e3a8a;font-size:14px;font-weight:900;}.role-manager .role-desc{color:#1d4ed8;font-size:12px;}
.role-staff{background:#f0fdf4;border-color:#bbf7d0;}.role-staff .role-name{color:#14532d;font-size:14px;font-weight:900;}.role-staff .role-desc{color:#15803d;font-size:12px;}
.role-customer{background:#fffbeb;border-color:#fde68a;}.role-customer .role-name{color:#78350f;font-size:14px;font-weight:900;}.role-customer .role-desc{color:#92400e;font-size:12px;}
.role-badge-icon{font-size:20px;margin-bottom:8px;}
/* PAGE TRANSITION */
.page-transition{position:fixed;inset:0;background:linear-gradient(135deg,#1f2933,#2d3748);z-index:99999;opacity:0;pointer-events:none;transition:opacity .35s ease;display:flex;align-items:center;justify-content:center;}
.page-transition.show{opacity:1;pointer-events:all;}
.pt-spinner{width:44px;height:44px;border:4px solid rgba(255,198,46,.3);border-top-color:#ffc62e;border-radius:50%;animation:spin .7s linear infinite;}
</style>
</head>
<body>


<div class="topbar">
  <a class="topbar-brand" href="MainController?action=adminDashboard">
    <i class="fa-solid fa-shield-halved"></i> Au-Delà Admin
  </a>
  <div class="topbar-right">
    <div class="topbar-user">
      <div class="topbar-avatar"><i class="fa-solid fa-user-shield" style="font-size:14px"></i></div>
      Administrator
    </div>
    <a href="MainController?action=logout" class="btn-tb btn-tb-gold"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
  </div>
</div>

<section class="hero">
  <div class="container hero-inner">
    <div class="hero-badge"><i class="fa-solid fa-shield-halved"></i> ADMIN PORTAL</div>
    <h1 class="hero-title">Admin <span>Dashboard</span></h1>
    <p class="hero-sub">Quản trị toàn bộ hệ thống đặt phòng khách sạn Au-Delà</p>
    <div class="hero-user">
      <div class="hero-user-avatar"><i class="fa-solid fa-user-shield" style="font-size:18px"></i></div>
      <div>
        <div class="hero-user-name">Administrator</div>
        <div class="hero-user-role"><i class="fa-solid fa-circle" style="font-size:7px;color:#fc8181;margin-right:5px"></i>Quản trị viên hệ thống</div>
      </div>
    </div>
  </div>
</section>

<div class="page-body">
  <div class="container">

    <%-- STATS --%>
    <div class="stats-grid">
      <div class="stat-card" style="animation-delay:.05s">
        <div class="stat-icon si-users"><i class="fa-solid fa-users"></i></div>
        <div><div class="stat-num"><c:out value="${not empty totalUsers ? totalUsers : 0}"/></div><div class="stat-label">Tổng Users</div></div>
      </div>
      <div class="stat-card" style="animation-delay:.1s">
        <div class="stat-icon si-bookings"><i class="fa-solid fa-calendar-check"></i></div>
        <div><div class="stat-num"><c:out value="${not empty totalBookings ? totalBookings : 0}"/></div><div class="stat-label">Tổng Bookings</div></div>
      </div>
      <div class="stat-card" style="animation-delay:.15s">
        <div class="stat-icon si-customers"><i class="fa-solid fa-user-group"></i></div>
        <div><div class="stat-num"><c:out value="${not empty totalCustomers ? totalCustomers : 0}"/></div><div class="stat-label">Khách hàng</div></div>
      </div>
      <div class="stat-card" style="animation-delay:.2s">
        <div class="stat-icon si-managers"><i class="fa-solid fa-user-tie"></i></div>
        <div><div class="stat-num"><c:out value="${not empty totalManagers ? totalManagers : 0}"/></div><div class="stat-label">Managers</div></div>
      </div>
      <div class="stat-card" style="animation-delay:.25s">
        <div class="stat-icon si-staff"><i class="fa-solid fa-id-badge"></i></div>
        <div><div class="stat-num"><c:out value="${not empty totalStaff ? totalStaff : 0}"/></div><div class="stat-label">Staff</div></div>
      </div>
    </div>

    <%-- MODULE CARDS --%>
    <div class="module-grid">

      <div class="module-card mc-dark" style="animation-delay:.05s">
        <div class="module-card-top"></div>
        <div class="module-card-body">
          <div class="module-icon mi-dark"><i class="fa-solid fa-users-gear"></i></div>
          <div class="module-title">Quản lý Users</div>
          <div class="module-desc">Quản lý tài khoản Admin, Manager, Staff và Customer. Kích hoạt/khóa tài khoản.</div>
          <a href="MainController?action=manageUsers" class="btn-module btn-module-dark">
            <i class="fa-solid fa-users"></i> Manage Users
          </a>
          <div class="module-note"><i class="fa-solid fa-crown"></i> Admin only</div>
        </div>
      </div>

      <div class="module-card mc-blue" style="animation-delay:.1s">
        <div class="module-card-top"></div>
        <div class="module-card-body">
          <div class="module-icon mi-blue"><i class="fa-solid fa-hotel"></i></div>
          <div class="module-title">Quản lý Hotels</div>
          <div class="module-desc">Thêm, sửa, xóa khách sạn. Quản lý phòng và loại phòng trong hệ thống.</div>
          <a href="MainController?action=manageHotels" class="btn-module btn-module-blue">
            <i class="fa-solid fa-hotel"></i> Manage Hotels
          </a>
          <div class="module-note"><i class="fa-solid fa-circle-info"></i> CRUD toàn quyền</div>
        </div>
      </div>
      <div class="module-card mc-amber" style="animation-delay:.2s">
        <div class="module-card-top"></div>
        <div class="module-card-body">
          <div class="module-icon mi-amber"><i class="fa-solid fa-masks-theater"></i></div>
          <div class="module-title">Quản lý Khu vui chơi</div>
          <div class="module-desc">Thêm, sửa, xóa khu vui chơi & giải trí. Quản lý giá vé và thông tin.</div>
          <a href="MainController?action=manageEntertainment" class="btn-module btn-module-amber">
            <i class="fa-solid fa-masks-theater"></i> Manage Entertainment
          </a>
          <div class="module-note"><i class="fa-solid fa-circle-info"></i> CRUD toàn quyền</div>
        </div>
      </div>

      <div class="module-card mc-dark" style="animation-delay:.3s">
        <div class="module-card-top"></div>
        <div class="module-card-body">
          <div class="module-icon mi-dark"><i class="fa-solid fa-bolt"></i></div>
          <div class="module-title">Truy cập nhanh</div>
          <div class="module-desc">Truy cập nhanh giao diện Manager và Staff để giám sát vận hành.</div>
          <div style="display:flex;flex-direction:column;gap:8px;margin-top:auto;">
            <a href="manager.jsp" class="btn-module btn-module-blue" style="font-size:13px;padding:9px;">
              <i class="fa-solid fa-crown"></i> Manager UI
            </a>
            <a href="staff.jsp" class="btn-module btn-module-green" style="font-size:13px;padding:9px;">
              <i class="fa-solid fa-user-tie"></i> Staff UI
            </a>
          </div>
        </div>
      </div>

    </div>

    <%-- ROLES CARD --%>
    <div class="roles-card">
      <div class="roles-title"><i class="fa-solid fa-shield-halved" style="color:#e53935"></i> Phân quyền hệ thống</div>
      <div class="roles-grid">
        <div class="role-item role-admin">
          <div class="role-badge-icon">🛡️</div>
          <div class="role-name">Admin</div>
          <div class="role-desc">Toàn quyền hệ thống</div>
        </div>
        <div class="role-item role-manager">
          <div class="role-badge-icon">👑</div>
          <div class="role-name">Manager</div>
          <div class="role-desc">Duyệt booking & vé</div>
        </div>
        <div class="role-item role-staff">
          <div class="role-badge-icon">🎧</div>
          <div class="role-name">Staff</div>
          <div class="role-desc">Hỗ trợ vận hành</div>
        </div>
        <div class="role-item role-customer">
          <div class="role-badge-icon">🏨</div>
          <div class="role-name">Customer</div>
          <div class="role-desc">Đặt phòng & vé</div>
        </div>
      </div>
    </div>

  </div>
</div>

<div class="page-transition" id="pageTransition"><div class="pt-spinner"></div></div>

<script>
document.querySelectorAll('a.btn-module, a.stat-card, .topbar-brand').forEach(function(link){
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