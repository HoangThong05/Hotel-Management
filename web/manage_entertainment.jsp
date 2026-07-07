<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!doctype html><html><head>
<meta charset="UTF-8"><title>Quản lý Khu vui chơi – Admin</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
*{box-sizing:border-box;}body{font-family:"Nunito",sans-serif;margin:0;background:#f0f4fa;animation:pageIn .4s ease both;}
@keyframes pageIn{from{opacity:0;transform:translateY(10px)}to{opacity:1;transform:translateY(0)}}
@keyframes fadeInUp{from{opacity:0;transform:translateY(14px)}to{opacity:1;transform:translateY(0)}}
@keyframes spin{to{transform:rotate(360deg)}}
.topbar{background:linear-gradient(135deg,#1f2933,#2d3748);padding:12px 28px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:999;box-shadow:0 2px 16px rgba(0,0,0,.25);}
.topbar-brand{font-size:20px;font-weight:900;color:#ffc62e;text-decoration:none;display:flex;align-items:center;gap:8px;}
.btn-tb{display:inline-flex;align-items:center;gap:6px;padding:7px 16px;border-radius:8px;font-size:13px;font-weight:700;text-decoration:none;transition:all .2s;border:none;cursor:pointer;font-family:"Nunito",sans-serif;}
.btn-tb-outline{background:rgba(255,255,255,.1);color:white;border:1.5px solid rgba(255,255,255,.3);}
.btn-tb-outline:hover{background:rgba(255,255,255,.2);color:white;}
.btn-tb-gold{background:linear-gradient(135deg,#ffc62e,#ff8c00);color:#1f2933;font-weight:800;}
.hero{background:linear-gradient(135deg,#1f2933,#2d3748);padding:28px 0 32px;position:relative;overflow:hidden;}
.hero::before{content:"";position:absolute;inset:0;background:radial-gradient(ellipse 60% 80% at 80% 50%,rgba(255,198,46,.1),transparent 70%);}
.hero-inner{position:relative;z-index:1;}
.hero-badge{display:inline-flex;align-items:center;gap:7px;background:rgba(217,119,6,.2);border:1px solid rgba(217,119,6,.4);color:#fde68a;font-size:11px;font-weight:800;padding:4px 12px;border-radius:100px;letter-spacing:1px;text-transform:uppercase;margin-bottom:10px;}
.hero-title{font-size:26px;font-weight:900;color:white;margin:0 0 4px;}
.hero-title span{color:#ffc62e;}
.hero-sub{color:rgba(255,255,255,.6);font-size:13px;}
.page-body{padding:24px 0 60px;}
.search-bar{background:white;border-radius:12px;padding:14px 18px;margin-bottom:18px;box-shadow:0 2px 12px rgba(0,30,80,.06);border:1.5px solid #e8edf5;display:flex;gap:10px;align-items:center;flex-wrap:wrap;}
.search-input{flex:1;min-width:200px;border:1.5px solid #e5e7eb;border-radius:8px;padding:9px 14px;font-size:14px;font-family:"Nunito",sans-serif;font-weight:600;outline:none;transition:border-color .2s;}
.search-input:focus{border-color:#d97706;}

/* TABLE WRAP — thead on top, header-bar below thead, tbody scrollable */
.table-wrap{background:white;border-radius:14px;box-shadow:0 2px 16px rgba(0,30,80,.07);border:1.5px solid #e8edf5;overflow:hidden;}

/* Sticky column header strip (thead rendered FIRST via layout trick) */
.table-col-header{background:linear-gradient(135deg,#78350f,#d97706);border-radius:14px 14px 0 0;}
.table-col-header table{width:100%;border-collapse:collapse;}
.table-col-header th{color:rgba(255,255,255,.95);font-size:11px;font-weight:800;text-transform:uppercase;letter-spacing:.6px;padding:12px 14px;white-space:nowrap;}

/* Title / action bar sits below the column headers */
.table-header-bar{padding:12px 20px;border-bottom:1px solid #f0f0f0;display:flex;align-items:center;justify-content:space-between;background:white;}
.table-title{font-size:15px;font-weight:900;color:#0a1a3e;}
.table-count{font-size:13px;color:#9ca3af;font-weight:600;}

/* Body table */
.table-body-wrap{overflow-x:auto;max-height:55vh;overflow-y:auto;}
table.body-table{width:100%;border-collapse:collapse;}
table.body-table tbody tr{border-bottom:1px solid #f5f7fa;transition:background .15s;animation:fadeInUp .35s ease both;}
table.body-table tbody tr:hover{background:#fffbeb;}
table.body-table tbody tr:last-child{border-bottom:none;}
table.body-table td{padding:11px 14px;font-size:13px;color:#374151;vertical-align:middle;}

/* Sync column widths — must match between header and body tables */
.col-id   { width:60px;  }
.col-name { width:280px; }
.col-price{ width:110px; }
.col-rat  { width:90px;  }
.col-disc { width:140px; }
.col-book { width:90px;  }
.col-act  { width:140px; }

.ent-name{font-weight:800;color:#0a1a3e;}
.ent-addr{font-size:11px;color:#9ca3af;}
.price-cell{font-weight:800;color:#0a1a3e;}
.rating-badge{background:#fef3c7;color:#78350f;font-size:11px;font-weight:800;padding:3px 9px;border-radius:6px;}
.discount-badge{font-size:11px;font-weight:800;padding:3px 9px;border-radius:6px;}
.db-sale{background:#fee2e2;color:#991b1b;}
.db-combo{background:#dbeafe;color:#1e40af;}
.db-free{background:#dcfce7;color:#14532d;}
.btn-action{display:inline-flex;align-items:center;gap:4px;padding:5px 12px;border-radius:7px;font-size:12px;font-weight:700;border:none;cursor:pointer;transition:all .2s;font-family:"Nunito",sans-serif;}
.btn-edit{background:#dbeafe;color:#1e40af;}.btn-edit:hover{background:#bfdbfe;color:#1e40af;}
.btn-delete{background:#fee2e2;color:#991b1b;}.btn-delete:hover{background:#fecaca;}

/* MODAL */
.modal-overlay{position:fixed;inset:0;background:rgba(0,0,0,.5);z-index:10000;display:flex;align-items:center;justify-content:center;padding:20px;opacity:0;pointer-events:none;transition:opacity .25s ease;}
.modal-overlay.show{opacity:1;pointer-events:all;}
.modal-overlay.show .modal-box{transform:translateY(0) scale(1);opacity:1;}
.modal-box{background:white;border-radius:16px;width:100%;max-width:540px;max-height:88vh;display:flex;flex-direction:column;box-shadow:0 20px 60px rgba(0,0,0,.3);transform:translateY(30px) scale(.97);transition:transform .3s cubic-bezier(.34,1.56,.64,1),opacity .25s ease;opacity:0;}
.modal-body{padding:14px 18px;overflow-y:auto;flex:1;}
.modal-footer{padding:10px 18px;border-top:1px solid #e5e7eb;background:white;border-radius:0 0 16px 16px;}
.modal-header{background:linear-gradient(135deg,#78350f,#d97706);padding:12px 18px;display:flex;align-items:center;justify-content:space-between;border-radius:16px 16px 0 0;}
.modal-title{color:white;font-size:16px;font-weight:900;}
.modal-close{color:white;background:none;border:none;font-size:20px;cursor:pointer;opacity:.7;}.modal-close:hover{opacity:1;}
.modal-body{padding:22px;}
.form-group{margin-bottom:9px;}
.form-label{font-size:12px;font-weight:800;color:#374151;margin-bottom:3px;display:block;}
.form-control{width:100%;border:1.5px solid #e5e7eb;border-radius:8px;padding:6px 11px;font-size:13px;font-family:"Nunito",sans-serif;font-weight:600;outline:none;transition:border-color .2s;}
.form-control:focus{border-color:#d97706;}
.form-row{display:grid;grid-template-columns:1fr 1fr;gap:8px;}
.btn-submit{width:100%;padding:9px;border-radius:10px;background:linear-gradient(135deg,#d97706,#b45309);color:white;font-size:13px;font-weight:800;border:none;cursor:pointer;font-family:"Nunito",sans-serif;}
.page-transition{position:fixed;inset:0;background:linear-gradient(135deg,#1f2933,#2d3748);z-index:99999;opacity:0;pointer-events:none;transition:opacity .35s ease;display:flex;align-items:center;justify-content:center;}
.page-transition.show{opacity:1;pointer-events:all;}
.pt-spinner{width:40px;height:40px;border:4px solid rgba(255,198,46,.3);border-top-color:#ffc62e;border-radius:50%;animation:spin .7s linear infinite;}
</style>
</head><body>
<div class="topbar">
  <a class="topbar-brand" href="MainController?action=adminDashboard"><i class="fa-solid fa-shield-halved"></i> Au-Delà Admin</a>
  <div style="display:flex;gap:10px;">
    <a href="MainController?action=adminDashboard" class="btn-tb btn-tb-outline"><i class="fa-solid fa-gauge"></i> Dashboard</a>
    <a href="MainController?action=logout" class="btn-tb btn-tb-gold"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
  </div>
</div>
<section class="hero">
  <div class="container hero-inner">
    <div class="hero-badge"><i class="fa-solid fa-masks-theater"></i> ENTERTAINMENT MANAGEMENT</div>
    <h1 class="hero-title">Quản lý <span>Khu vui chơi</span></h1>
    <p class="hero-sub">Thêm, sửa, xóa khu vui chơi &amp; giải trí trong hệ thống</p>
  </div>
</section>
<div class="page-body">
  <div class="container">
    <c:if test="${not empty sessionScope.message}"><div class="alert alert-success rounded-3 mb-3 fw-bold">${sessionScope.message}</div><c:remove var="message" scope="session"/></c:if>
    <c:if test="${not empty sessionScope.error}"><div class="alert alert-danger rounded-3 mb-3">${sessionScope.error}</div><c:remove var="error" scope="session"/></c:if>
    <div class="search-bar">
      <i class="fa-solid fa-magnifying-glass" style="color:#9ca3af"></i>
      <input class="search-input" type="text" id="searchInput" placeholder="Tìm theo ID, tên, địa chỉ, mô tả..." oninput="filterTable()">
      <select style="border:1.5px solid #e5e7eb;border-radius:8px;padding:9px 14px;font-size:13px;font-family:'Nunito',sans-serif;font-weight:700;outline:none;background:white;" id="filterDiscount" onchange="filterTable()">
        <option value="">Tất cả loại</option>
        <option value="SALE">🔴 SALE</option>
        <option value="COMBO">🔵 COMBO</option>
        <option value="FREE">🟢 FREE</option>
        <option value="none">Không KM</option>
      </select>
    </div>

    <div class="table-wrap">
      <%-- ① Column headers row — rendered FIRST (topmost) --%>
      <div class="table-col-header">
        <table>
          <colgroup>
            <col class="col-id"><col class="col-name"><col class="col-price">
            <col class="col-rat"><col class="col-disc"><col class="col-book"><col class="col-act">
          </colgroup>
          <tr>
            <th class="col-id">ID</th>
            <th class="col-name">Tên &amp; Địa chỉ</th>
            <th class="col-price">Giá vé</th>
            <th class="col-rat">Rating</th>
            <th class="col-disc">Khuyến mãi</th>
            <th class="col-book">Đã đặt</th>
            <th class="col-act">Thao tác</th>
          </tr>
        </table>
      </div>

      <%-- ② Title / count / add button bar — sits BELOW column headers --%>
      <div class="table-header-bar">
        <span class="table-title"><i class="fa-solid fa-masks-theater" style="color:#d97706;margin-right:7px"></i>Danh sách Khu vui chơi</span>
        <div style="display:flex;align-items:center;gap:12px;">
          <span class="table-count" id="tableCount">${fn:length(entertainments)} địa điểm</span>
          <button onclick="openAddModal()" style="display:inline-flex;align-items:center;gap:6px;padding:7px 14px;border-radius:8px;font-size:13px;font-weight:700;background:linear-gradient(135deg,#d97706,#b45309);color:white;border:none;cursor:pointer;font-family:'Nunito',sans-serif;transition:all .2s;" onmouseover="this.style.transform='translateY(-1px)'" onmouseout="this.style.transform=''"><i class="fa-solid fa-plus"></i> Thêm mới</button>
        </div>
      </div>

      <%-- ③ Scrollable body --%>
      <div class="table-body-wrap">
        <table class="body-table" id="entTable">
          <colgroup>
            <col class="col-id"><col class="col-name"><col class="col-price">
            <col class="col-rat"><col class="col-disc"><col class="col-book"><col class="col-act">
          </colgroup>
          <tbody>
            <c:forEach var="e" items="${entertainments}" varStatus="vs">
              <tr class="ent-row"
                  data-id="${e.entertainmentID}"
                  data-name="${fn:toLowerCase(e.name)}"
                  data-addr="${fn:toLowerCase(e.address)}"
                  data-discount="${not empty e.discountType ? e.discountType : 'none'}"
                  style="animation-delay:${vs.index * 0.015}s">
                <td><span style="font-weight:800;color:#6b7280;">#${e.entertainmentID}</span></td>
                <td>
                  <div class="ent-name">${e.name}</div>
                  <div class="ent-addr"><i class="fa-solid fa-location-dot" style="font-size:9px;color:#e53935;margin-right:3px"></i>${e.address}</div>
                </td>
                <td><div class="price-cell"><fmt:formatNumber value="${e.price}" type="number" maxFractionDigits="0"/>₫</div></td>
                <td><span class="rating-badge">⭐ ${e.rating}</span></td>
                <td>
                  <c:choose>
                    <c:when test="${e.discountType == 'SALE'}"><span class="discount-badge db-sale">🔴 SALE -${e.discountPercent}%</span></c:when>
                    <c:when test="${e.discountType == 'COMBO'}"><span class="discount-badge db-combo">🔵 COMBO -${e.discountPercent}%</span></c:when>
                    <c:when test="${e.discountType == 'FREE'}"><span class="discount-badge db-free">🟢 FREE</span></c:when>
                    <c:otherwise><span style="color:#9ca3af;font-size:12px;">—</span></c:otherwise>
                  </c:choose>
                </td>
                <td><span style="font-weight:700;color:#374151;">${e.bookedCount}</span></td>
                <td>
                  <div style="display:flex;gap:6px;">
                    <button class="btn-action btn-edit" onclick="openEditModalFromBtn(this)"
                      data-id="${e.entertainmentID}"
                      data-name="${e.name}"
                      data-addr="${e.address}"
                      data-price="${e.price}"
                      data-dest="${e.destinationID}"
                      data-desc="${e.description}"
                      data-dtype="${e.discountType}"
                      data-dpct="${e.discountPercent}">
                      <i class="fa-solid fa-pen"></i> Sửa
                    </button>
                    <form action="MainController" method="post" style="margin:0" onsubmit="return confirm('Xóa ${e.name}?')">
                      <input type="hidden" name="action" value="deleteEntertainment">
                      <input type="hidden" name="entertainmentID" value="${e.entertainmentID}">
                      <button class="btn-action btn-delete" type="submit"><i class="fa-solid fa-trash"></i> Xóa</button>
                    </form>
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

<%-- MODAL --%>
<div class="modal-overlay" id="entModal">
  <div class="modal-box">
    <div class="modal-header">
      <span class="modal-title" id="modalTitle"><i class="fa-solid fa-masks-theater" style="margin-right:8px"></i>Thêm Khu vui chơi</span>
      <button class="modal-close" onclick="closeModal()"><i class="fa-solid fa-xmark"></i></button>
    </div>
    <div class="modal-body">
      <form action="MainController" method="post" id="entForm">
        <input type="hidden" name="action" id="formAction" value="adminCreateEntertainment">
        <input type="hidden" name="entertainmentID" id="formEntID" value="">
        <div class="form-group">
          <label class="form-label">Tên khu vui chơi *</label>
          <input class="form-control" type="text" name="name" id="formName" required placeholder="VD: VinWonders Nha Trang">
        </div>
        <div class="form-row">
          <div class="form-group">
            <label class="form-label">Điểm đến *</label>
            <select class="form-control" name="destinationID" id="formDest" required>
              <option value="">-- Chọn --</option>
              <c:forEach var="d" items="${destinations}">
                <option value="${d.destinationID}">${d.name}</option>
              </c:forEach>
            </select>
          </div>
          <div class="form-group">
            <label class="form-label">Giá vé (₫) *</label>
            <input class="form-control" type="number" name="price" id="formPrice" required placeholder="VD: 500000">
          </div>
        </div>
        <div class="form-group">
          <label class="form-label">Địa chỉ</label>
          <input class="form-control" type="text" name="address" id="formAddr" placeholder="VD: Đảo Hòn Tre, Nha Trang">
        </div>
        <div class="form-group">
          <label class="form-label">Mô tả</label>
          <input class="form-control" type="text" name="description" id="formDesc" placeholder="Mô tả ngắn">
        </div>
        <div class="form-row">
          <div class="form-group">
            <label class="form-label">Loại khuyến mãi</label>
            <select class="form-control" name="discountType" id="formDiscountType" onchange="toggleDiscount()">
              <option value="">Không có</option>
              <option value="SALE">SALE</option>
              <option value="COMBO">COMBO</option>
              <option value="FREE">FREE</option>
            </select>
          </div>
          <div class="form-group" id="discountPctGroup">
            <label class="form-label">% Giảm</label>
            <input class="form-control" type="number" name="discountPercent" id="formDiscountPct" min="1" max="99" placeholder="VD: 20">
          </div>
        </div>
        <div class="form-group">
          <label class="form-label">Ảnh (filename)</label>
          <input class="form-control" type="text" name="imageUrl" id="formImage" placeholder="image.jpg">
        </div>
      </form>
    </div>
    <div class="modal-footer">
      <button type="submit" form="entForm" class="btn-submit"><i class="fa-solid fa-floppy-disk" style="margin-right:6px"></i>Lưu</button>
    </div>
  </div>
</div>
<div class="page-transition" id="pageTransition"><div class="pt-spinner"></div></div>
<script>
function filterTable(){
  var q=document.getElementById("searchInput").value.toLowerCase();
  var disc=document.getElementById("filterDiscount").value;
  var rows=document.querySelectorAll(".ent-row");
  var count=0;
  rows.forEach(function(r){
    var text=r.dataset.id+" "+r.dataset.name+" "+r.dataset.addr;
    var discMatch=!disc||(disc==="none"?r.dataset.discount==="none":r.dataset.discount===disc);
    var show=(!q||text.includes(q))&&discMatch;
    r.style.display=show?"":"none";
    if(show) count++;
  });
  document.getElementById("tableCount").textContent=count+" địa điểm";
}
function toggleDiscount(){
  var type=document.getElementById("formDiscountType").value;
  document.getElementById("discountPctGroup").style.display=(type&&type!=="FREE")?"block":"none";
}
function openAddModal(){
  document.getElementById("modalTitle").innerHTML='<i class="fa-solid fa-plus" style="margin-right:8px"></i>Thêm Khu vui chơi';
  document.getElementById("formAction").value="adminCreateEntertainment";
  document.getElementById("formEntID").value="";
  document.getElementById("entForm").reset();
  document.getElementById("entModal").classList.add("show"); document.body.style.overflow="hidden";
}
function openEditModalFromBtn(btn){
  var d=btn.dataset;
  openEditModal(d.id,d.name,d.addr,d.price,d.dest,d.desc,d.dtype,d.dpct);
}
function openEditModal(id,name,addr,price,destId,desc,discType,discPct){
  document.getElementById("modalTitle").innerHTML='<i class="fa-solid fa-pen" style="margin-right:8px"></i>Sửa Khu vui chơi';
  document.getElementById("formAction").value="adminUpdateEntertainment";
  document.getElementById("formEntID").value=id;
  document.getElementById("formName").value=name;
  document.getElementById("formAddr").value=addr||"";
  document.getElementById("formPrice").value=price;
  if(destId) document.getElementById("formDest").value=destId;
  document.getElementById("formDesc").value=desc||"";
  document.getElementById("formDiscountType").value=discType||"";
  document.getElementById("formDiscountPct").value=discPct||"";
  toggleDiscount();
  document.getElementById("entModal").classList.add("show"); document.body.style.overflow="hidden";
}
function closeModal(){document.getElementById("entModal").classList.remove("show"); document.body.style.overflow="";}
document.getElementById("entModal").addEventListener("click",function(e){if(e.target===this)closeModal();});
document.querySelectorAll("a.btn-tb").forEach(function(link){
  link.addEventListener("click",function(e){
    var href=this.getAttribute("href");
    if(!href||href.startsWith("#")) return;
    e.preventDefault();
    document.getElementById("pageTransition").classList.add("show");
    setTimeout(function(){window.location.href=href;},350);
  });
});
</script>
</body></html>
