<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!doctype html><html><head>
<meta charset="UTF-8">
<title>Quản lý Hotels – Au-Delà Admin</title>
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
.btn-tb{display:inline-flex;align-items:center;gap:6px;padding:7px 16px;border-radius:8px;font-size:13px;font-weight:700;text-decoration:none;transition:all .2s;border:none;cursor:pointer;font-family:"Nunito",sans-serif;}
.btn-tb-outline{background:rgba(255,255,255,.1);color:white;border:1.5px solid rgba(255,255,255,.3);}
.btn-tb-outline:hover{background:rgba(255,255,255,.2);color:white;}
.btn-tb-gold{background:linear-gradient(135deg,#ffc62e,#ff8c00);color:#1f2933;font-weight:800;}
.hero{background:linear-gradient(135deg,#1f2933,#2d3748);padding:28px 0 32px;position:relative;overflow:hidden;}
.hero::before{content:"";position:absolute;inset:0;background:radial-gradient(ellipse 60% 80% at 80% 50%,rgba(255,198,46,.1),transparent 70%);}
.hero-inner{position:relative;z-index:1;display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:14px;}
.hero-badge{display:inline-flex;align-items:center;gap:7px;background:rgba(26,111,222,.25);border:1px solid rgba(26,111,222,.4);color:#93c5fd;font-size:11px;font-weight:800;padding:4px 12px;border-radius:100px;letter-spacing:1px;text-transform:uppercase;margin-bottom:10px;}
.hero-title{font-size:26px;font-weight:900;color:white;margin:0 0 4px;}
.hero-title span{color:#ffc62e;}
.hero-sub{color:rgba(255,255,255,.6);font-size:13px;}
.page-body{padding:24px 0 60px;}
.search-bar{background:white;border-radius:12px;padding:14px 18px;margin-bottom:18px;box-shadow:0 2px 12px rgba(0,30,80,.06);border:1.5px solid #e8edf5;display:flex;gap:10px;align-items:center;flex-wrap:wrap;}
.search-input{flex:1;min-width:220px;border:1.5px solid #e5e7eb;border-radius:8px;padding:9px 14px;font-size:14px;font-family:"Nunito",sans-serif;font-weight:600;outline:none;transition:border-color .2s;}
.search-input:focus{border-color:#1a6fde;box-shadow:0 0 0 3px rgba(26,111,222,.1);}
.filter-select{border:1.5px solid #e5e7eb;border-radius:8px;padding:9px 14px;font-size:13px;font-family:"Nunito",sans-serif;font-weight:700;outline:none;background:white;}

/* TABLE WRAP */
.table-wrap{background:white;border-radius:14px;box-shadow:0 2px 16px rgba(0,30,80,.07);border:1.5px solid #e8edf5;overflow:hidden;}

/* ① Column header strip — FIRST in DOM */
.table-col-header{background:linear-gradient(135deg,#1e3a5f,#1a6fde);border-radius:14px 14px 0 0;}
.table-col-header table{width:100%;border-collapse:collapse;}
.table-col-header th{color:rgba(255,255,255,.9);font-size:11px;font-weight:800;text-transform:uppercase;letter-spacing:.6px;padding:12px 14px;white-space:nowrap;}

/* ② Title / action bar — BELOW column headers */
.table-header-bar{padding:12px 20px;border-bottom:1px solid #f0f0f0;display:flex;align-items:center;justify-content:space-between;background:white;}
.table-title{font-size:15px;font-weight:900;color:#0a1a3e;}
.table-count{font-size:13px;color:#9ca3af;font-weight:600;}

/* ③ Scrollable body */
.table-body-wrap{overflow-x:auto;max-height:55vh;overflow-y:auto;}
table.body-table{width:100%;border-collapse:collapse;}
table.body-table tbody tr{border-bottom:1px solid #f5f7fa;transition:background .15s;animation:fadeInUp .35s ease both;}
table.body-table tbody tr:hover{background:#f8f9fc;}
table.body-table tbody tr:last-child{border-bottom:none;}
table.body-table td{padding:11px 14px;font-size:13px;color:#374151;vertical-align:middle;}

/* Column widths — sync header ↔ body */
.col-id   { width:55px;  }
.col-name { width:200px; }
.col-city { width:100px; }
.col-star { width:100px; }
.col-price{ width:110px; }
.col-rat  { width:80px;  }
.col-room { width:90px;  }
.col-amen { width:150px; }
.col-act  { width:140px; }

.hotel-name{font-weight:800;color:#0a1a3e;font-size:14px;}
.hotel-addr{font-size:11px;color:#9ca3af;margin-top:2px;}
.stars-row{display:flex;gap:2px;}
.star-f{color:#f5a800;font-size:12px;}
.star-e{color:#e5e7eb;font-size:12px;}
.price-cell{font-weight:800;color:#0a1a3e;}
.room-count-badge{background:#dbeafe;color:#1e40af;font-size:11px;font-weight:800;padding:3px 10px;border-radius:6px;}
.rating-badge{background:#fef3c7;color:#78350f;font-size:11px;font-weight:800;padding:3px 10px;border-radius:6px;}
.amenity-tag{background:#f3f4f6;color:#374151;font-size:10px;font-weight:700;padding:2px 7px;border-radius:5px;margin:1px;}
.btn-action{display:inline-flex;align-items:center;gap:4px;padding:5px 12px;border-radius:7px;font-size:12px;font-weight:700;border:none;cursor:pointer;transition:all .2s;font-family:"Nunito",sans-serif;text-decoration:none;}
.btn-edit{background:#dbeafe;color:#1e40af;}
.btn-edit:hover{background:#bfdbfe;color:#1e40af;}
.btn-delete{background:#fee2e2;color:#991b1b;}
.btn-delete:hover{background:#fecaca;}

/* MODAL */
.modal-overlay{position:fixed;inset:0;background:rgba(0,0,0,.5);z-index:10000;display:flex;align-items:center;justify-content:center;padding:20px;opacity:0;pointer-events:none;transition:opacity .25s ease;}
.modal-overlay.show{opacity:1;pointer-events:all;}
.modal-overlay.show .modal-box{transform:translateY(0) scale(1);opacity:1;}
.modal-box{background:white;border-radius:16px;width:100%;max-width:520px;max-height:88vh;display:flex;flex-direction:column;box-shadow:0 20px 60px rgba(0,0,0,.3);transform:translateY(30px) scale(.97);transition:transform .3s cubic-bezier(.34,1.56,.64,1),opacity .25s ease;opacity:0;}
.modal-body{padding:16px 20px;overflow-y:auto;flex:1;}
.modal-footer{padding:12px 20px;border-top:1px solid #e5e7eb;background:white;border-radius:0 0 16px 16px;}
.modal-header{background:linear-gradient(135deg,#1e3a5f,#1a6fde);padding:13px 20px;display:flex;align-items:center;justify-content:space-between;border-radius:16px 16px 0 0;}
.modal-title{color:white;font-size:17px;font-weight:900;}
.modal-close{color:white;background:none;border:none;font-size:20px;cursor:pointer;opacity:.7;}
.modal-close:hover{opacity:1;}
.form-group{margin-bottom:10px;}
.form-label{font-size:12px;font-weight:800;color:#374151;margin-bottom:4px;display:block;}
.form-control{width:100%;border:1.5px solid #e5e7eb;border-radius:8px;padding:7px 11px;font-size:13px;font-family:"Nunito",sans-serif;font-weight:600;outline:none;transition:border-color .2s;}
.form-control:focus{border-color:#1a6fde;box-shadow:0 0 0 3px rgba(26,111,222,.1);}
.form-row{display:grid;grid-template-columns:1fr 1fr;gap:10px;}
.btn-submit{width:100%;padding:10px;border-radius:10px;background:linear-gradient(135deg,#1a6fde,#0055b3);color:white;font-size:13px;font-weight:800;border:none;cursor:pointer;font-family:"Nunito",sans-serif;transition:all .2s;}
.btn-submit:hover{box-shadow:0 4px 16px rgba(26,111,222,.4);transform:translateY(-1px);}
.page-transition{position:fixed;inset:0;background:linear-gradient(135deg,#1f2933,#2d3748);z-index:99999;opacity:0;pointer-events:none;transition:opacity .35s ease;display:flex;align-items:center;justify-content:center;}
.page-transition.show{opacity:1;pointer-events:all;}
.pt-spinner{width:40px;height:40px;border:4px solid rgba(255,198,46,.3);border-top-color:#ffc62e;border-radius:50%;animation:spin .7s linear infinite;}
</style>
</head><body>
<div class="topbar">
  <a class="topbar-brand" href="MainController?action=adminDashboard"><i class="fa-solid fa-shield-halved"></i> Au-Delà Admin</a>
  <div style="display:flex;gap:10px;align-items:center;">
    <a href="MainController?action=adminDashboard" class="btn-tb btn-tb-outline"><i class="fa-solid fa-gauge"></i> Dashboard</a>
    <a href="MainController?action=logout" class="btn-tb btn-tb-gold"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
  </div>
</div>
<section class="hero">
  <div class="container hero-inner">
    <div>
      <div class="hero-badge"><i class="fa-solid fa-hotel"></i> HOTEL MANAGEMENT</div>
      <h1 class="hero-title">Quản lý <span>Hotels</span></h1>
      <p class="hero-sub">Thêm, sửa, xóa khách sạn và quản lý số lượng phòng</p>
    </div>
  </div>
</section>
<div class="page-body">
  <div class="container">
    <c:if test="${not empty sessionScope.message}">
      <div class="alert alert-success rounded-3 mb-3 fw-bold">${sessionScope.message}</div>
      <c:remove var="message" scope="session"/>
    </c:if>
    <div class="search-bar">
      <i class="fa-solid fa-magnifying-glass" style="color:#9ca3af"></i>
      <input class="search-input" type="text" id="searchInput" placeholder="Tìm theo ID, tên, địa chỉ, thành phố, điểm đến..." oninput="filterTable()">
      <select class="filter-select" id="filterStars" onchange="filterTable()">
        <option value="">Tất cả sao</option>
        <option value="5">⭐⭐⭐⭐⭐ 5 sao</option>
        <option value="4">⭐⭐⭐⭐ 4 sao</option>
        <option value="3">⭐⭐⭐ 3 sao</option>
      </select>
    </div>

    <div class="table-wrap">
      <%-- ① Column headers — rendered FIRST (topmost) --%>
      <div class="table-col-header">
        <table>
          <colgroup>
            <col class="col-id"><col class="col-name"><col class="col-city"><col class="col-star">
            <col class="col-price"><col class="col-rat"><col class="col-room"><col class="col-amen"><col class="col-act">
          </colgroup>
          <tr>
            <th class="col-id">ID</th>
            <th class="col-name">Khách sạn</th>
            <th class="col-city">Thành phố</th>
            <th class="col-star">Sao</th>
            <th class="col-price">Giá/đêm</th>
            <th class="col-rat">Rating</th>
            <th class="col-room">Phòng</th>
            <th class="col-amen">Tiện nghi</th>
            <th class="col-act">Thao tác</th>
          </tr>
        </table>
      </div>

      <%-- ② Title / count / add button bar --%>
      <div class="table-header-bar">
        <span class="table-title"><i class="fa-solid fa-hotel" style="color:#1a6fde;margin-right:7px"></i>Danh sách Hotels</span>
        <div style="display:flex;align-items:center;gap:12px;">
          <span class="table-count" id="tableCount">${fn:length(hotels)} khách sạn</span>
          <button onclick="openAddModal()" style="display:inline-flex;align-items:center;gap:6px;padding:7px 14px;border-radius:8px;font-size:13px;font-weight:700;background:linear-gradient(135deg,#1a6fde,#0055b3);color:white;border:none;cursor:pointer;font-family:'Nunito',sans-serif;transition:all .2s;" onmouseover="this.style.transform='translateY(-1px)'" onmouseout="this.style.transform=''"><i class="fa-solid fa-plus"></i> Thêm Hotel</button>
        </div>
      </div>

      <%-- ③ Scrollable body --%>
      <div class="table-body-wrap">
        <table class="body-table" id="hotelTable">
          <colgroup>
            <col class="col-id"><col class="col-name"><col class="col-city"><col class="col-star">
            <col class="col-price"><col class="col-rat"><col class="col-room"><col class="col-amen"><col class="col-act">
          </colgroup>
          <tbody>
            <c:forEach var="h" items="${hotels}" varStatus="vs">
              <tr class="hotel-row"
                  data-id="${h.hotelID}"
                  data-name="${fn:toLowerCase(h.name)}"
                  data-city="${fn:toLowerCase(h.city)}"
                  data-addr="${fn:toLowerCase(h.address)}"
                  data-dest="${fn:toLowerCase(h.destinationName)}"
                  data-stars="${h.stars}"
                  style="animation-delay:${vs.index * 0.015}s">
                <td><span style="font-weight:800;color:#6b7280;">#${h.hotelID}</span></td>
                <td>
                  <div class="hotel-name">${h.name}</div>
                  <div class="hotel-addr"><i class="fa-solid fa-map-pin" style="font-size:9px;color:#e53935;margin-right:3px"></i>${h.address}</div>
                </td>
                <td><span style="font-weight:700;color:#374151;">${h.city}</span></td>
                <td>
                  <div class="stars-row">
                    <c:forEach begin="1" end="5" var="i">
                      <i class="fa-solid fa-star ${i <= h.stars ? 'star-f' : 'star-e'}"></i>
                    </c:forEach>
                  </div>
                </td>
                <td><div class="price-cell"><fmt:formatNumber value="${h.pricePerNight}" type="number" maxFractionDigits="0"/>₫</div></td>
                <td><span class="rating-badge">⭐ ${h.rating}</span></td>
                <td><span class="room-count-badge"><i class="fa-solid fa-door-open" style="font-size:10px;margin-right:3px"></i>${h.roomCount} phòng</span></td>
                <td>
                  <div style="display:flex;flex-wrap:wrap;gap:2px;max-width:140px;">
                    <c:forTokens items="${h.amenities}" delims="," var="am">
                      <span class="amenity-tag">${am}</span>
                    </c:forTokens>
                  </div>
                </td>
                <td>
                  <div style="display:flex;gap:6px;">
                    <button class="btn-action btn-edit"
                      data-id="${h.hotelID}"
                      data-name="${h.name}"
                      data-addr="${h.address}"
                      data-city="${h.city}"
                      data-stars="${h.stars}"
                      data-price="${h.pricePerNight}"
                      data-desc="${h.description}"
                      data-amenities="${h.amenities}"
                      data-dest="${h.destinationID}"
                      data-rating="${h.rating}"
                      onclick="openEditModalFromBtn(this)">
                      <i class="fa-solid fa-pen"></i> Sửa
                    </button>
                    <form action="MainController" method="post" style="margin:0"
                          onsubmit="return confirm('Xóa hotel ${h.name}?')">
                      <input type="hidden" name="action" value="deleteHotel">
                      <input type="hidden" name="hotelID" value="${h.hotelID}">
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

<%-- MODAL ADD/EDIT --%>
<div class="modal-overlay" id="hotelModal">
  <div class="modal-box">
    <div class="modal-header">
      <span class="modal-title" id="modalTitle"><i class="fa-solid fa-hotel" style="margin-right:8px"></i>Thêm Hotel</span>
      <button class="modal-close" onclick="closeModal()"><i class="fa-solid fa-xmark"></i></button>
    </div>
    <div class="modal-body">
      <form action="MainController" method="post" id="hotelForm">
        <input type="hidden" name="action" id="formAction" value="adminCreateHotel">
        <input type="hidden" name="hotelID" id="formHotelID" value="">
        <div class="form-group">
          <label class="form-label">Tên khách sạn *</label>
          <input class="form-control" type="text" name="name" id="formName" required placeholder="VD: Ocean View Resort">
        </div>
        <div class="form-row">
          <div class="form-group">
            <label class="form-label">Điểm đến *</label>
            <select class="form-control" name="destinationID" id="formDest" required>
              <option value="">-- Chọn điểm đến --</option>
              <c:forEach var="d" items="${destinations}">
                <option value="${d.destinationID}">${d.name} (${d.city})</option>
              </c:forEach>
            </select>
          </div>
          <div class="form-group">
            <label class="form-label">Số sao *</label>
            <select class="form-control" name="stars" id="formStars">
              <option value="3">⭐⭐⭐ 3 sao</option>
              <option value="4">⭐⭐⭐⭐ 4 sao</option>
              <option value="5">⭐⭐⭐⭐⭐ 5 sao</option>
            </select>
          </div>
        </div>
        <div class="form-group">
          <label class="form-label">Thành phố *</label>
          <input class="form-control" type="text" name="city" id="formCity" required placeholder="VD: Nha Trang">
        </div>
        <div class="form-group">
          <label class="form-label">Địa chỉ *</label>
          <input class="form-control" type="text" name="address" id="formAddress" required placeholder="VD: 88 Trần Phú, Lộc Thọ">
        </div>
        <div class="form-row">
          <div class="form-group">
            <label class="form-label">Giá/đêm (₫) *</label>
            <input class="form-control" type="number" name="pricePerNight" id="formPrice" required placeholder="VD: 1200000">
          </div>
          <div class="form-group">
            <label class="form-label">Rating (0-10)</label>
            <input class="form-control" type="number" name="rating" id="formRating" step="0.1" min="0" max="10" value="8.0">
          </div>
        </div>
        <div class="form-row">
          <div class="form-group">
            <label class="form-label">Tiện nghi</label>
            <input class="form-control" type="text" name="amenities" id="formAmenities" placeholder="wifi,pool,breakfast">
          </div>
          <div class="form-group">
            <label class="form-label">Ảnh (filename)</label>
            <input class="form-control" type="text" name="imageUrl" id="formImage" placeholder="hotel.jpg">
          </div>
        </div>
        <div class="form-group">
          <label class="form-label">Mô tả</label>
          <textarea class="form-control" name="description" id="formDesc" rows="2" placeholder="Mô tả khách sạn..."></textarea>
        </div>
      </form>
    </div>
    <div class="modal-footer">
      <button type="submit" form="hotelForm" class="btn-submit"><i class="fa-solid fa-floppy-disk" style="margin-right:6px"></i>Lưu</button>
    </div>
  </div>
</div>

<div class="page-transition" id="pageTransition"><div class="pt-spinner"></div></div>
<script>
function filterTable(){
  var q=document.getElementById("searchInput").value.toLowerCase();
  var stars=document.getElementById("filterStars").value;
  var rows=document.querySelectorAll(".hotel-row");
  var count=0;
  rows.forEach(function(r){
    var text=r.dataset.id+" "+r.dataset.name+" "+r.dataset.city+" "+r.dataset.addr+" "+(r.dataset.dest||"");
    var show=(!q||text.includes(q))&&(!stars||r.dataset.stars===stars);
    r.style.display=show?"":"none";
    if(show) count++;
  });
  document.getElementById("tableCount").textContent=count+" khách sạn";
}
function openAddModal(){
  document.getElementById("modalTitle").innerHTML='<i class="fa-solid fa-plus" style="margin-right:8px"></i>Thêm Hotel';
  document.getElementById("formAction").value="adminCreateHotel";
  document.getElementById("formHotelID").value="";
  document.getElementById("hotelForm").reset();
  document.getElementById("formRating").value="8.0";
  document.getElementById("hotelModal").classList.add("show"); document.body.style.overflow="hidden";
}
function openEditModalFromBtn(btn){
  var d=btn.dataset;
  openEditModal(d.id,d.name,d.addr,d.city,d.stars,d.price,d.desc,d.amenities,d.dest,d.rating);
}
function openEditModal(id,name,addr,city,stars,price,desc,amenities,destId,rating){
  document.getElementById("modalTitle").innerHTML='<i class="fa-solid fa-pen" style="margin-right:8px"></i>Sửa Hotel';
  document.getElementById("formAction").value="adminUpdateHotel";
  document.getElementById("formHotelID").value=id;
  document.getElementById("formName").value=name;
  document.getElementById("formAddress").value=addr;
  document.getElementById("formCity").value=city;
  document.getElementById("formStars").value=stars;
  document.getElementById("formPrice").value=price;
  document.getElementById("formDesc").value=desc||"";
  document.getElementById("formAmenities").value=amenities||"";
  if(destId) document.getElementById("formDest").value=destId;
  document.getElementById("formRating").value=rating||8.0;
  document.getElementById("hotelModal").classList.add("show"); document.body.style.overflow="hidden";
}
function closeModal(){
  document.getElementById("hotelModal").classList.remove("show");
  document.body.style.overflow="";
}
document.getElementById("hotelModal").addEventListener("click",function(e){
  if(e.target===this) closeModal();
});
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
