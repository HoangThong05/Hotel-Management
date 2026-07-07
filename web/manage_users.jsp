<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!doctype html><html><head>
<meta charset="UTF-8">
<title>Quản lý Users – Au-Delà Admin</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
*,*::before,*::after{box-sizing:border-box;}
body{font-family:"Nunito",sans-serif;margin:0;background:#f0f4fa;animation:pageIn .4s ease both;}
@keyframes pageIn{from{opacity:0;transform:translateY(10px)}to{opacity:1;transform:translateY(0)}}
@keyframes fadeInUp{from{opacity:0;transform:translateY(14px)}to{opacity:1;transform:translateY(0)}}
@keyframes spin{to{transform:rotate(360deg)}}
.topbar{background:linear-gradient(135deg,#1f2933,#2d3748);padding:12px 28px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:999;box-shadow:0 2px 16px rgba(0,0,0,.25);}
.topbar-brand{font-size:20px;font-weight:900;color:#ffc62e;text-decoration:none;display:flex;align-items:center;gap:8px;}
.topbar-right{display:flex;align-items:center;gap:10px;}
.btn-tb{display:inline-flex;align-items:center;gap:6px;padding:7px 16px;border-radius:8px;font-size:13px;font-weight:700;text-decoration:none;transition:all .2s;border:none;cursor:pointer;font-family:"Nunito",sans-serif;}
.btn-tb-outline{background:rgba(255,255,255,.1);color:white;border:1.5px solid rgba(255,255,255,.3);}
.btn-tb-outline:hover{background:rgba(255,255,255,.2);color:white;}
.btn-tb-gold{background:linear-gradient(135deg,#ffc62e,#ff8c00);color:#1f2933;font-weight:800;}
.hero{background:linear-gradient(135deg,#1f2933,#2d3748);padding:28px 0 32px;position:relative;overflow:hidden;}
.hero::before{content:"";position:absolute;inset:0;background:radial-gradient(ellipse 60% 80% at 80% 50%,rgba(255,198,46,.1),transparent 70%);}
.hero-inner{position:relative;z-index:1;}
.hero-badge{display:inline-flex;align-items:center;gap:7px;background:rgba(229,57,53,.2);border:1px solid rgba(229,57,53,.4);color:#fc8181;font-size:11px;font-weight:800;padding:4px 12px;border-radius:100px;letter-spacing:1px;text-transform:uppercase;margin-bottom:10px;}
.hero-title{font-size:26px;font-weight:900;color:white;margin:0 0 4px;}
.hero-title span{color:#ffc62e;}
.hero-sub{color:rgba(255,255,255,.6);font-size:13px;}
.page-body{padding:24px 0 60px;}
.search-bar{background:white;border-radius:12px;padding:14px 18px;margin-bottom:18px;box-shadow:0 2px 12px rgba(0,30,80,.06);border:1.5px solid #e8edf5;display:flex;gap:10px;align-items:center;flex-wrap:wrap;}
.search-input{flex:1;min-width:200px;border:1.5px solid #e5e7eb;border-radius:8px;padding:9px 14px;font-size:14px;font-family:"Nunito",sans-serif;font-weight:600;outline:none;transition:border-color .2s;}
.search-input:focus{border-color:#1f2933;box-shadow:0 0 0 3px rgba(31,41,51,.1);}
.filter-select{border:1.5px solid #e5e7eb;border-radius:8px;padding:9px 14px;font-size:13px;font-family:"Nunito",sans-serif;font-weight:700;outline:none;background:white;}
.table-wrap{background:white;border-radius:14px;box-shadow:0 2px 16px rgba(0,30,80,.07);border:1.5px solid #e8edf5;overflow:hidden;}
.table-header-bar{padding:14px 20px;border-bottom:1px solid #f0f0f0;display:flex;align-items:center;justify-content:space-between;}
.table-title{font-size:15px;font-weight:900;color:#0a1a3e;}
.table-count{font-size:13px;color:#9ca3af;font-weight:600;}
table{width:100%;border-collapse:collapse;}
thead tr{background:linear-gradient(135deg,#1f2933,#2d3748);}
thead th{color:rgba(255,255,255,.9);font-size:11px;font-weight:800;text-transform:uppercase;letter-spacing:.6px;padding:12px 14px;white-space:nowrap;}
tbody tr{border-bottom:1px solid #f5f7fa;transition:background .15s;animation:fadeInUp .35s ease both;}
tbody tr:hover{background:#f8f9fc;}
tbody tr:last-child{border-bottom:none;}
td{padding:11px 14px;font-size:13px;color:#374151;vertical-align:middle;}
.user-name{font-weight:800;color:#0a1a3e;}
.user-email{font-size:11px;color:#9ca3af;margin-top:1px;}
.user-avatar{width:34px;height:34px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:13px;font-weight:900;color:white;flex-shrink:0;}
.ua-admin{background:linear-gradient(135deg,#e53935,#b71c1c);}
.ua-manager{background:linear-gradient(135deg,#7c3aed,#5b21b6);}
.ua-staff{background:linear-gradient(135deg,#16a34a,#15803d);}
.ua-customer{background:linear-gradient(135deg,#d97706,#b45309);}
.role-badge{padding:3px 10px;border-radius:100px;font-size:11px;font-weight:800;}
.rb-admin{background:#fee2e2;color:#991b1b;}
.rb-manager{background:#ede9fe;color:#5b21b6;}
.rb-staff{background:#dcfce7;color:#14532d;}
.rb-customer{background:#fef3c7;color:#78350f;}
.status-badge{padding:3px 10px;border-radius:100px;font-size:11px;font-weight:800;}
.sb-active{background:#dcfce7;color:#14532d;}
.sb-locked{background:#fee2e2;color:#991b1b;}
.meta-text{font-size:12px;color:#6b7280;font-weight:600;}
.btn-action{display:inline-flex;align-items:center;gap:4px;padding:5px 12px;border-radius:7px;font-size:12px;font-weight:700;border:none;cursor:pointer;transition:all .2s;font-family:"Nunito",sans-serif;}
.btn-lock{background:#fef3c7;color:#92400e;}
.btn-lock:hover{background:#fde68a;}
.btn-unlock{background:#dcfce7;color:#14532d;}
.btn-unlock:hover{background:#bbf7d0;}
.btn-delete{background:#fee2e2;color:#991b1b;}
.btn-delete:hover{background:#fecaca;}
.page-transition{position:fixed;inset:0;background:linear-gradient(135deg,#1f2933,#2d3748);z-index:99999;opacity:0;pointer-events:none;transition:opacity .35s ease;display:flex;align-items:center;justify-content:center;}
.page-transition.show{opacity:1;pointer-events:all;}
.pt-spinner{width:40px;height:40px;border:4px solid rgba(255,198,46,.3);border-top-color:#ffc62e;border-radius:50%;animation:spin .7s linear infinite;}
</style>
</head><body>
<div class="topbar">
  <a class="topbar-brand" href="MainController?action=adminDashboard"><i class="fa-solid fa-shield-halved"></i> Au-Delà Admin</a>
  <div class="topbar-right">
    <a href="MainController?action=adminDashboard" class="btn-tb btn-tb-outline"><i class="fa-solid fa-gauge"></i> Dashboard</a>
    <a href="MainController?action=logout" class="btn-tb btn-tb-gold"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
  </div>
</div>
<section class="hero">
  <div class="container hero-inner">
    <div class="hero-badge"><i class="fa-solid fa-users-gear"></i> USER MANAGEMENT</div>
    <h1 class="hero-title">Quản lý <span>Users</span></h1>
    <p class="hero-sub">Quản lý tất cả tài khoản trong hệ thống</p>
  </div>
</section>
<div class="page-body">
  <div class="container">
    <c:if test="${not empty sessionScope.message}">
      <div class="alert alert-success rounded-3 mb-3 fw-bold">${sessionScope.message}</div>
      <c:remove var="message" scope="session"/>
    </c:if>
    <c:if test="${not empty sessionScope.error}">
      <div class="alert alert-danger rounded-3 mb-3">${sessionScope.error}</div>
      <c:remove var="error" scope="session"/>
    </c:if>
    <div class="search-bar">
      <i class="fa-solid fa-magnifying-glass" style="color:#9ca3af"></i>
      <input class="search-input" type="text" id="searchInput" placeholder="Tìm theo ID, tên, email, SĐT, CCCD..." oninput="filterTable()">
      <select class="filter-select" id="filterRole" onchange="filterTable()">
        <option value="">Tất cả vai trò</option>
        <option value="ADMIN">🛡️ Admin</option>
        <option value="MANAGER">👑 Manager</option>
        <option value="STAFF">🎧 Staff</option>
        <option value="CUSTOMER">🏨 Customer</option>
      </select>
      <select class="filter-select" id="filterStatus" onchange="filterTable()">
        <option value="">Tất cả trạng thái</option>
        <option value="1">✅ Hoạt động</option>
        <option value="0">🔒 Bị khóa</option>
      </select>
    </div>
    <div class="table-wrap">
      <div class="table-header-bar">
        <span class="table-title"><i class="fa-solid fa-users" style="color:#1f2933;margin-right:7px"></i>Danh sách Users</span>
        <span class="table-count" id="tableCount">${fn:length(users)} users</span>
      </div>
      <div style="overflow-x:auto;">
        <table id="userTable">
          <thead>
            <tr>
              <th>ID</th><th>Người dùng</th><th>SĐT</th><th>CCCD</th>
              <th>Vai trò</th><th>EXP</th><th>Ngày tạo</th><th>Trạng thái</th><th>Thao tác</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="u" items="${users}" varStatus="vs">
              <tr class="user-row"
                  data-id="${u.userID}"
                  data-name="${fn:toLowerCase(u.name)}"
                  data-email="${fn:toLowerCase(u.email)}"
                  data-phone="${u.phone}"
                  data-cccd="${u.cccd}"
                  data-role="${u.role}"
                  data-status="${u.status ? '1' : '0'}"
                  style="animation-delay:${vs.index * 0.02}s">
                <td><span style="font-weight:800;color:#6b7280;">#${u.userID}</span></td>
                <td>
                  <div style="display:flex;align-items:center;gap:10px;">
                    <div class="user-avatar ua-${fn:toLowerCase(u.role)}">${fn:substring(u.name,0,1)}</div>
                    <div>
                      <div class="user-name">${u.name}</div>
                      <div class="user-email">${u.email}</div>
                    </div>
                  </div>
                </td>
                <td><span class="meta-text"><c:choose><c:when test="${not empty u.phone}">${u.phone}</c:when><c:otherwise>—</c:otherwise></c:choose></span></td>
                <td><span class="meta-text"><c:choose><c:when test="${not empty u.cccd}">${u.cccd}</c:when><c:otherwise>—</c:otherwise></c:choose></span></td>
                <td>
                  <span class="role-badge rb-${fn:toLowerCase(u.role)}">${u.role}</span>
                </td>
                <td><span style="font-weight:700;color:#d97706;">${u.expPoints} EXP</span></td>
                <td><span class="meta-text">${u.createdAt}</span></td>
                <td>
                  <c:choose>
                    <c:when test="${u.status}"><span class="status-badge sb-active">✅ Hoạt động</span></c:when>
                    <c:otherwise><span class="status-badge sb-locked">🔒 Bị khóa</span></c:otherwise>
                  </c:choose>
                </td>
                <td>
  <div style="display:flex;gap:6px;flex-wrap:wrap;">
    <c:choose>
      <c:when test="${sessionScope.user.userID == u.userID}">
        <span class="status-badge" style="background:#e5e7eb;color:#374151;">
          <i class="fa-solid fa-user-shield"></i> Tài khoản hiện tại
        </span>
      </c:when>

      <c:when test="${u.role == 'ADMIN'}">
        <span class="status-badge" style="background:#fee2e2;color:#991b1b;">
          <i class="fa-solid fa-shield-halved"></i> ADMIN
        </span>
      </c:when>

      <c:otherwise>
        <c:choose>
          <c:when test="${u.status}">
            <form action="MainController" method="post" style="margin:0">
              <input type="hidden" name="action" value="lockUser">
              <input type="hidden" name="userID" value="${u.userID}">
              <button class="btn-action btn-lock" type="submit">
                <i class="fa-solid fa-lock"></i> Khóa
              </button>
            </form>
          </c:when>
          <c:otherwise>
            <form action="MainController" method="post" style="margin:0">
              <input type="hidden" name="action" value="unlockUser">
              <input type="hidden" name="userID" value="${u.userID}">
              <button class="btn-action btn-unlock" type="submit">
                <i class="fa-solid fa-lock-open"></i> Mở
              </button>
            </form>
          </c:otherwise>
        </c:choose>

        <form action="MainController" method="post" style="margin:0"
              onsubmit="return confirm('Xóa user ${u.name}? Không thể hoàn tác!')">
          <input type="hidden" name="action" value="deleteUser">
          <input type="hidden" name="userID" value="${u.userID}">
          <button class="btn-action btn-delete" type="submit">
            <i class="fa-solid fa-trash"></i> Xóa
          </button>
        </form>
      </c:otherwise>
    </c:choose>
  </div>
</td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>
<div class="page-transition" id="pageTransition"><div class="pt-spinner"></div></div>
<script>
function filterTable(){
  var q=document.getElementById("searchInput").value.toLowerCase();
  var role=document.getElementById("filterRole").value;
  var status=document.getElementById("filterStatus").value;
  var rows=document.querySelectorAll(".user-row");
  var count=0;
  rows.forEach(function(r){
    var text=r.dataset.id+" "+r.dataset.name+" "+r.dataset.email+" "+(r.dataset.phone||"")+" "+(r.dataset.cccd||"");
    var show=(!q||text.includes(q))&&(!role||r.dataset.role===role)&&(!status||r.dataset.status===status);
    r.style.display=show?"":"none";
    if(show) count++;
  });
  document.getElementById("tableCount").textContent=count+" users";
}
document.querySelectorAll('.btn-tb').forEach(function(link){
  link.addEventListener('click',function(e){
    var href=this.getAttribute('href');
    if(!href||href.startsWith('#')) return;
    e.preventDefault();
    document.getElementById('pageTransition').classList.add('show');
    setTimeout(function(){window.location.href=href;},350);
  });
});
</script>
</body></html>