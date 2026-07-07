<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<!doctype html>
<html>
<head>
<meta charset="UTF-8">
<title>Hỗ trợ khách hàng – Au-Delà</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700;800;900&family=Playfair+Display:ital,wght@1,700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
:root {
  --navy: #001e50;
  --blue: #1a6fde;
  --gold: #ffc62e;
  --gold2: #ff8c00;
  --red: #e53935;
  --green: #16a34a;
  --radius: 16px;
}

*, *::before, *::after { box-sizing: border-box; }
body { font-family: 'Nunito', sans-serif; margin: 0; background: #f0f4fa; min-height: 100vh; }

.navbar-custom {
  background: rgba(0,30,80,0.35);
  backdrop-filter: blur(16px);
  -webkit-backdrop-filter: blur(16px);
  border-bottom: 1px solid rgba(255,255,255,0.12);
  position: fixed; top: 0; width: 100%; z-index: 9999;
  transition: background 0.3s ease;
  padding-top: 4px; padding-bottom: 4px;
  overflow: visible;
}
.navbar-custom.scrolled { background: rgba(0,30,80,0.85); }
.navbar-brand { padding: 0; line-height: 1; display: flex; align-items: center; overflow: visible; }
.navbar-logo { height: 56px; width: auto; overflow: visible; transition: transform 0.35s cubic-bezier(.34,1.56,.64,1), filter 0.35s ease; }
.navbar-brand:hover .navbar-logo {
  transform: scale(1.18);
  filter: brightness(1.5) drop-shadow(0 0 10px rgba(142,224,255,0.9)) drop-shadow(0 0 22px rgba(255,198,46,0.6));
}
.navbar-dark .navbar-nav .nav-link {
  font-family: 'Nunito', sans-serif; color: rgba(255,255,255,0.85);
  font-size: 18px; font-weight: 700; margin-right: 6px;
  padding: 8px 20px; border-radius: 8px; letter-spacing: 0.4px;
  position: relative; align-self: center;
  transition: color 0.2s ease, background 0.2s ease, transform 0.2s ease;
}
.navbar-dark .navbar-nav .nav-link::after {
  content: ''; position: absolute; bottom: 2px; left: 50%;
  transform: translateX(-50%) scaleX(0); width: 60%; height: 2px;
  background: #ffc107; border-radius: 2px; transition: transform 0.25s ease;
}
.navbar-dark .navbar-nav .nav-link:hover { color: #fff; background: rgba(255,255,255,0.12); transform: translateY(-1px); }
.navbar-dark .navbar-nav .nav-link:hover::after { transform: translateX(-50%) scaleX(1); }
.navbar-dark .navbar-nav .nav-link.active { color: #fff; background: rgba(255,255,255,0.15); font-weight: 700; }
.navbar-dark .navbar-nav .nav-link.active::after { transform: translateX(-50%) scaleX(1); }

.nav-account-wrapper { position: relative; }
.btn-account {
  display: flex; align-items: center; gap: 8px;
  font-family: 'Nunito',sans-serif; font-size: 17px; font-weight: 700;
  color: white; border: 1.5px solid rgba(255,255,255,0.5); border-radius: 10px;
  padding: 8px 18px; background: transparent; cursor: pointer;
  transition: background .2s, border-color .2s, transform .2s, box-shadow .2s;
  text-decoration: none; white-space: nowrap;
}
.btn-account:hover { background: rgba(255,255,255,0.15); border-color: white; color: white; transform: translateY(-1px); box-shadow: 0 4px 15px rgba(255,255,255,0.15); }
.btn-account i { font-size: 19px; }
.btn-account .chevron { font-size: 11px; transition: transform .2s; margin-left: 2px; }
.btn-account.open .chevron { transform: rotate(180deg); }
.account-dropdown {
  position: absolute; top: calc(100% + 10px); right: 0;
  min-width: 220px; background: white; border-radius: 14px;
  box-shadow: 0 20px 50px rgba(0,0,0,0.18); border: 1px solid #eee;
  overflow: hidden; z-index: 10000;
  opacity: 0; transform: translateY(-10px) scale(0.97); transform-origin: top right;
  transition: opacity .22s, transform .22s; pointer-events: none;
}
.account-dropdown.show { opacity: 1; transform: translateY(0) scale(1); pointer-events: auto; }
.acc-dropdown-header { padding: 16px 18px 10px; font-size: 13px; color: #888; font-weight: 600; border-bottom: 1px solid #f0f0f0; }
.acc-dropdown-header strong { display: block; font-size: 15px; color: #222; margin-bottom: 2px; }
.acc-btn-register { display: block; margin: 12px 14px 6px; background: #1a6fde; color: white; font-weight: 700; font-size: 14px; text-align: center; padding: 10px; border-radius: 9px; text-decoration: none; transition: background .2s, transform .15s; }
.acc-btn-register:hover { background: #155dc0; color: white; transform: translateY(-1px); }
.acc-btn-login { display: block; margin: 0 14px 12px; background: white; color: #1a6fde; font-weight: 700; font-size: 14px; text-align: center; padding: 9px; border-radius: 9px; text-decoration: none; border: 1.5px solid #1a6fde; transition: background .2s, color .2s, transform .15s; }
.acc-btn-login:hover { background: #f0f5ff; transform: translateY(-1px); }
.btn-user {
  display: flex; align-items: center; gap: 9px;
  font-family: 'Nunito',sans-serif; font-size: 17px; font-weight: 700;
  color: white; border: 1.5px solid rgba(255,255,255,0.45); border-radius: 30px;
  padding: 7px 16px 7px 10px; background: rgba(255,255,255,0.1); cursor: pointer;
  transition: background .2s, border-color .2s, transform .2s;
  text-decoration: none; white-space: nowrap;
}
.btn-user:hover { background: rgba(255,255,255,0.2); border-color: rgba(255,255,255,0.8); color: white; transform: translateY(-1px); }
.btn-user .avatar { width: 30px; height: 30px; border-radius: 50%; background: linear-gradient(135deg,#febb02,#ff8c00); display: flex; align-items: center; justify-content: center; font-size: 13px; font-weight: 800; color: #003580; flex-shrink: 0; }
.btn-user .chevron { font-size: 11px; margin-left: 2px; transition: transform .2s; }
.btn-user.open .chevron { transform: rotate(180deg); }
.user-dropdown {
  position: absolute; top: calc(100% + 10px); right: 0;
  min-width: 220px; background: white; border-radius: 14px;
  box-shadow: 0 20px 50px rgba(0,0,0,0.18); border: 1px solid #eee;
  overflow: hidden; z-index: 10000;
  opacity: 0; transform: translateY(-10px) scale(0.97); transform-origin: top right;
  transition: opacity .22s, transform .22s; pointer-events: none;
}
.user-dropdown.show { opacity: 1; transform: translateY(0) scale(1); pointer-events: auto; }
.user-dropdown-header { padding: 14px 16px; display: flex; align-items: center; gap: 12px; border-bottom: 1px solid #f0f0f0; background: #fafafa; }
.user-dropdown-header .avatar-lg { width: 40px; height: 40px; border-radius: 50%; background: linear-gradient(135deg,#febb02,#ff8c00); display: flex; align-items: center; justify-content: center; font-size: 16px; font-weight: 800; color: #003580; flex-shrink: 0; }
.user-dropdown-header .user-info .name { font-size: 15px; font-weight: 800; color: #111; line-height: 1.2; }
.user-dropdown-header .user-info .email { font-size: 12px; color: #888; }
.user-dropdown-menu { padding: 6px 0; }
.user-dropdown-item { display: flex; align-items: center; gap: 12px; padding: 10px 16px; font-size: 14px; font-weight: 600; color: #333; text-decoration: none; cursor: pointer; transition: background .15s, color .15s; }
.user-dropdown-item:hover { background: #f5f8ff; color: #1a6fde; }
.user-dropdown-item i { width: 18px; text-align: center; font-size: 15px; color: #1a6fde; }
.user-dropdown-item.danger { color: #e53935; }
.user-dropdown-item.danger i { color: #e53935; }
.user-dropdown-item.danger:hover { background: #fff5f5; }
.user-dropdown-divider { height: 1px; background: #f0f0f0; margin: 4px 0; }

/* Rank badge — đồng bộ với index.jsp */
.dropdown-rank-badge {
    display: inline-flex; align-items: center; gap: 5px;
    font-size: 11px; font-weight: 800; padding: 3px 10px;
    border-radius: 100px; margin-top: 5px;
}
.drb-bronze { background: linear-gradient(135deg,#cd7f32,#e8a96a); color: white; }
.drb-silver { background: linear-gradient(135deg,#757575,#bdbdbd); color: white; }
.drb-gold   { background: linear-gradient(135deg,#f5a800,#ffc62e); color: #3d2000; box-shadow: 0 2px 8px rgba(255,198,46,0.4); }

.support-hero {
  min-height: 220px;
  background: linear-gradient(135deg, #001e50 0%, #003580 45%, #0055b3 100%);
  display: flex; align-items: flex-end; padding-top: 80px; padding-bottom: 0;
  position: relative; overflow: hidden;
}
.support-hero::before {
  content: '';
  position: absolute; inset: 0;
  background: radial-gradient(ellipse 60% 80% at 80% 50%, rgba(255,198,46,0.12) 0%, transparent 70%),
              radial-gradient(ellipse 40% 60% at 10% 80%, rgba(100,200,255,0.10) 0%, transparent 70%);
}
.hero-inner { position: relative; z-index: 1; padding-bottom: 36px; }
.hero-badge {
  display: inline-flex; align-items: center; gap: 8px;
  background: rgba(255,198,46,0.18); border: 1px solid rgba(255,198,46,0.4);
  color: #ffc62e; font-size: 12px; font-weight: 800;
  padding: 5px 14px; border-radius: 100px; letter-spacing: 1px;
  text-transform: uppercase; margin-bottom: 14px;
}
.hero-title {
  font-family: 'Nunito', sans-serif; font-size: 38px; font-weight: 900;
  color: white; margin: 0 0 8px; line-height: 1.15;
}
.hero-title span { color: #ffc62e; }
.hero-sub { color: rgba(255,255,255,0.7); font-size: 16px; font-weight: 500; }
.hero-contact-pills { display: flex; gap: 12px; margin-top: 18px; flex-wrap: wrap; }
.contact-pill {
  display: inline-flex; align-items: center; gap: 8px;
  background: rgba(255,255,255,0.1); backdrop-filter: blur(10px);
  border: 1px solid rgba(255,255,255,0.2); border-radius: 100px;
  color: white; font-size: 14px; font-weight: 600; padding: 8px 18px;
  text-decoration: none; transition: background .2s, transform .2s;
}
.contact-pill:hover { background: rgba(255,255,255,0.2); transform: translateY(-2px); color: white; }
.contact-pill i { color: #ffc62e; }

.support-body { padding: 40px 0 80px; }

.how-card {
  background: white; border-radius: var(--radius);
  box-shadow: 0 4px 24px rgba(0,30,80,0.07);
}
.how-card-header {
  background: linear-gradient(135deg, #001e50, #003580);
  padding: 22px 24px; color: white;
  border-radius: var(--radius) var(--radius) 0 0;
}
.how-card-header h3 { font-size: 17px; font-weight: 800; margin: 0; }
.how-card-header p { font-size: 13px; color: rgba(255,255,255,0.7); margin: 4px 0 0; }
.how-steps { padding: 20px 24px; }
.how-step { display: flex; gap: 16px; margin-bottom: 22px; }
.how-step:last-child { margin-bottom: 0; }
.step-num {
  width: 32px; height: 32px; border-radius: 50%;
  background: linear-gradient(135deg, #1a6fde, #0055b3);
  color: white; font-size: 13px; font-weight: 800;
  display: flex; align-items: center; justify-content: center; flex-shrink: 0;
  box-shadow: 0 4px 12px rgba(26,111,222,0.35);
}
.step-text strong { display: block; font-size: 14px; font-weight: 800; color: #111; margin-bottom: 2px; }
.step-text p { font-size: 13px; color: #777; margin: 0; line-height: 1.5; }

.info-card {
  background: linear-gradient(135deg, #fffbea, #fff8d6);
  border: 1px solid #fde68a; border-radius: var(--radius);
  padding: 18px 22px; margin-top: 16px;
}
.info-card h4 { font-size: 14px; font-weight: 800; color: #92400e; margin: 0 0 10px; }
.info-row { display: flex; align-items: center; gap: 10px; margin-bottom: 8px; font-size: 14px; color: #78350f; }
.info-row:last-child { margin-bottom: 0; }
.info-row i { color: #d97706; width: 16px; }

.form-card {
  background: white; border-radius: var(--radius);
  box-shadow: 0 4px 24px rgba(0,30,80,0.07);
  overflow: hidden;
}
.form-card-header {
  padding: 28px 32px 22px;
  border-bottom: 1px solid #f0f0f0;
  display: flex; align-items: center; justify-content: space-between;
}
.form-card-header h2 { font-size: 22px; font-weight: 900; color: #0a1a3e; margin: 0; }
.form-card-header p { font-size: 14px; color: #888; margin: 4px 0 0; }
.btn-my-requests {
  display: inline-flex; align-items: center; gap: 7px;
  font-size: 14px; font-weight: 700; color: #1a6fde;
  background: #eef4ff; border: 1.5px solid #c5d9f5;
  border-radius: 10px; padding: 9px 18px; text-decoration: none;
  transition: background .2s, transform .15s, box-shadow .2s;
  white-space: nowrap;
}
.btn-my-requests:hover { background: #dceaff; transform: translateY(-1px); box-shadow: 0 4px 12px rgba(26,111,222,0.15); }

.form-body { padding: 28px 32px 32px; }

.category-tabs { display: flex; gap: 8px; flex-wrap: wrap; margin-bottom: 28px; }
.cat-tab {
  display: flex; align-items: center; gap: 8px;
  padding: 10px 18px; border-radius: 100px;
  border: 2px solid #e5e7eb; background: white;
  font-size: 14px; font-weight: 700; color: #555;
  cursor: pointer; transition: all .2s; user-select: none;
}
.cat-tab i { font-size: 15px; }
.cat-tab:hover { border-color: #93c5fd; color: #1a6fde; background: #f0f7ff; }
.cat-tab.active { border-color: #1a6fde; color: #1a6fde; background: #eef4ff; box-shadow: 0 0 0 3px rgba(26,111,222,0.12); }
.cat-tab.active.danger-tab { border-color: #e53935; color: #e53935; background: #fff5f5; box-shadow: 0 0 0 3px rgba(229,57,53,0.1); }
.cat-tab.active.success-tab { border-color: #16a34a; color: #16a34a; background: #f0fdf4; box-shadow: 0 0 0 3px rgba(22,163,74,0.1); }

.field-group { position: relative; margin-bottom: 22px; }
.field-group label {
  display: block; font-size: 13px; font-weight: 800;
  color: #374151; margin-bottom: 7px; letter-spacing: 0.3px;
}
.field-group label .req { color: #e53935; margin-left: 3px; }
.field-group label .opt { color: #aaa; font-weight: 600; font-size: 12px; margin-left: 6px; }

.input-wrap { position: relative; }
.input-wrap i.icon-left {
  position: absolute; left: 14px; top: 50%; transform: translateY(-50%);
  color: #aaa; font-size: 15px; pointer-events: none; transition: color .2s;
}
.input-wrap textarea ~ i.icon-left { top: 18px; transform: none; }

.field-input {
  width: 100%; border: 2px solid #e5e7eb; border-radius: 12px;
  padding: 13px 16px 13px 42px; font-size: 15px; font-family: 'Nunito',sans-serif;
  font-weight: 600; color: #111; background: #fafafa;
  outline: none; transition: border-color .2s, background .2s, box-shadow .2s;
  appearance: none;
}
.field-input:focus {
  border-color: #1a6fde; background: white;
  box-shadow: 0 0 0 4px rgba(26,111,222,0.1);
}
.field-input:focus ~ i.icon-left,
.input-wrap:focus-within i.icon-left { color: #1a6fde; }
.field-input.no-icon { padding-left: 16px; }
textarea.field-input { resize: vertical; min-height: 140px; padding-top: 14px; }

.select-wrap { position: relative; }
.select-wrap::after {
  content: '\f107'; font-family: 'Font Awesome 6 Free'; font-weight: 900;
  position: absolute; right: 16px; top: 50%; transform: translateY(-50%);
  color: #888; pointer-events: none; font-size: 14px;
}
select.field-input { padding-right: 42px; cursor: pointer; }

.field-hint { font-size: 12px; color: #9ca3af; margin-top: 6px; margin-left: 2px; }
.field-hint i { color: #ffc62e; margin-right: 4px; }

.form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
@media (max-width: 640px) { .form-row { grid-template-columns: 1fr; } }

.booking-id-note {
  display: flex; align-items: flex-start; gap: 10px;
  background: #f0f7ff; border: 1px solid #bfdbfe; border-radius: 10px;
  padding: 12px 16px; font-size: 13px; color: #1e40af;
  margin-top: -10px; margin-bottom: 22px;
}
.booking-id-note i { color: #3b82f6; margin-top: 1px; flex-shrink: 0; }

.submit-area {
  display: flex; align-items: center; justify-content: space-between;
  gap: 16px; padding-top: 8px; flex-wrap: wrap;
}
.btn-submit {
  display: inline-flex; align-items: center; gap: 10px;
  background: linear-gradient(135deg, #1a6fde, #0055b3);
  color: white; font-family: 'Nunito',sans-serif; font-weight: 800;
  font-size: 16px; padding: 14px 36px; border-radius: 12px; border: none;
  cursor: pointer; transition: transform .2s, box-shadow .2s;
  box-shadow: 0 6px 20px rgba(26,111,222,0.35);
}
.btn-submit:hover { transform: translateY(-2px); box-shadow: 0 10px 28px rgba(26,111,222,0.45); }
.btn-submit:active { transform: translateY(0); }
.btn-submit i { font-size: 17px; }
.btn-cancel {
  display: inline-flex; align-items: center; gap: 8px;
  color: #888; font-size: 15px; font-weight: 700; background: none; border: none;
  cursor: pointer; transition: color .2s; text-decoration: none;
}
.btn-cancel:hover { color: #e53935; }

@keyframes fadeInUp { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
.form-card { animation: fadeInUp 0.45s ease both; }
.how-card { animation: fadeInUp 0.45s 0.1s ease both; }

.section-divider { display: flex; align-items: center; gap: 12px; margin: 28px 0 24px; }
.section-divider span { font-size: 13px; font-weight: 800; color: #9ca3af; white-space: nowrap; text-transform: uppercase; letter-spacing: 1px; }
.section-divider::before, .section-divider::after { content: ''; flex: 1; height: 1px; background: #e5e7eb; }

.hero-deco {
  position: absolute; right: 5%; top: 50%; transform: translateY(-50%);
  opacity: 0.15; pointer-events: none; display: flex; gap: 24px;
}
.deco-circle {
  border-radius: 50%; background: rgba(255,198,46,0.8);
  animation: float 4s ease-in-out infinite;
}
@keyframes float { 0%,100%{transform:translateY(0)} 50%{transform:translateY(-12px)} }
</style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark navbar-custom" id="mainNavbar">
  <div class="container">
    <a class="navbar-brand" href="MainController?action=home">
      <svg class="navbar-logo" height="56" viewBox="-14 -4 340 92" xmlns="http://www.w3.org/2000/svg">
        <defs>
          <linearGradient id="sg" x1="0%" y1="0%" x2="100%" y2="100%">
            <stop offset="0%" stop-color="#64c8ff"/>
            <stop offset="100%" stop-color="#1a5fa8"/>
          </linearGradient>
          <filter id="glow" x="-30%" y="-30%" width="160%" height="160%">
            <feGaussianBlur stdDeviation="1.5" result="blur"/>
            <feMerge><feMergeNode in="blur"/><feMergeNode in="SourceGraphic"/></feMerge>
          </filter>
        </defs>
        <g filter="url(#glow)">
          <text x="0" y="62" font-family="Georgia,'Times New Roman',serif" font-size="46" font-weight="700" font-style="italic" fill="#8ee0ff" stroke="#8ee0ff" stroke-width="1.5">A</text>
          <g transform="translate(14,22)">
            <path d="M0,-7 L2,-2 L0,2.5 L-2,-2 Z" fill="#ffc62e"/>
            <path d="M-7,0 L-2,-2 L2.5,0 L-2,2 Z" fill="#ffc62e"/>
            <path d="M7,0 L2,-2 L-2.5,0 L2,2 Z" fill="#ffc62e"/>
            <path d="M0,7 L2,2 L0,-2.5 L-2,2 Z" fill="#ffc62e"/>
            <circle cx="0" cy="0" r="1.8" fill="white"/>
          </g>
          <text x="36" y="62" font-family="Georgia,'Times New Roman',serif" font-size="46" font-weight="700" font-style="italic" fill="#8ee0ff" stroke="#8ee0ff" stroke-width="1.5" letter-spacing="-1">u</text>
          <text x="80" y="58" font-family="Georgia,'Times New Roman',serif" font-size="42" font-weight="400" font-style="italic" fill="#aaccee">-</text>
          <text x="102" y="62" font-family="Georgia,'Times New Roman',serif" font-size="46" font-weight="700" font-style="italic" fill="#ffc62e" letter-spacing="-1">Delà</text>
        </g>
        <text x="18" y="78" font-family="Arial,sans-serif" font-size="10" font-weight="600" fill="#8ee0ff" text-anchor="middle" letter-spacing="2.5">BOOKING</text>
        <text x="200" y="78" font-family="Arial,sans-serif" font-size="10" font-weight="600" fill="#ffc62e" text-anchor="middle" letter-spacing="2">EXPERIENCE</text>
      </svg>
    </a>
    <div class="navbar-nav ms-3 align-items-center">
      <a class="nav-link" href="MainController?action=home">Khách sạn</a>
      <a class="nav-link" href="MainController?action=entertainment">Vé vui chơi</a>
      <a class="nav-link active" href="MainController?action=createSupportRequest">Hỗ trợ</a>
      <a class="nav-link" href="about_us.jsp">Về chúng tôi</a>
    </div>
    <div class="ms-auto d-flex align-items-center gap-3">
      <c:choose>
        <c:when test="${not empty sessionScope.user}">
          <div class="nav-account-wrapper" id="userWrapper">
            <button class="btn-user" id="userBtn" onclick="toggleUserDropdown(event)">
              <div class="avatar">${fn:substring(sessionScope.user.name,0,1)}</div>
              <span>${sessionScope.user.name}</span>
              <i class="fa-solid fa-chevron-down chevron"></i>
            </button>
            <div class="user-dropdown" id="userDropdown">
              <div class="user-dropdown-header">
                <div class="avatar-lg">${fn:substring(sessionScope.user.name,0,1)}</div>
                <div class="user-info">
                  <div class="name">${sessionScope.user.name}</div>
                  <div class="email">${sessionScope.user.email}</div>
                  <%
                    int _de = 0;
                    if (session.getAttribute("user") != null)
                        _de = ((model.UserDTO)session.getAttribute("user")).getExpPoints();
                    // ✅ Đồng bộ mốc với index.jsp: 5000 / 15000 / 25000
                    String _dc = _de >= 25000 ? "drb-gold" : _de >= 15000 ? "drb-silver" : _de >= 5000 ? "drb-bronze" : "drb-bronze";
                    String _dl = _de >= 25000 ? "Vương miện Vàng" : _de >= 15000 ? "Vương miện Bạc" : _de >= 5000 ? "Vương miện Đồng" : "Thành viên";
                  %>
                  <div class="dropdown-rank-badge <%=_dc%>">
                    <i class="fa-solid fa-crown" style="font-size:10px"></i> <%=_dl%>
                  </div>
                </div>
              </div>
              <div class="user-dropdown-menu">
                <a class="user-dropdown-item" href="MainController?action=myBookings"><i class="fa-regular fa-calendar-check"></i> Lịch sử đặt phòng</a>
                <a class="user-dropdown-item" href="MainController?action=myTickets"><i class="fa-solid fa-ticket"></i> Lịch sử mua vé vui chơi</a>
                <div class="user-dropdown-divider"></div>
                <a class="user-dropdown-item" href="MainController?action=settings"><i class="fa-solid fa-gear"></i> Cài đặt tài khoản</a>
                <div class="user-dropdown-divider"></div>
                <a class="user-dropdown-item danger" href="MainController?action=logout&redirect=home"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
              </div>
            </div>
          </div>
        </c:when>
        <c:otherwise>
          <div class="nav-account-wrapper" id="accountWrapper">
            <button class="btn-account" id="accountBtn" onclick="toggleAccountDropdown(event)">
              <i class="fa-regular fa-user"></i>
              <span>Tài khoản</span>
              <i class="fa-solid fa-chevron-down chevron"></i>
            </button>
            <div class="account-dropdown" id="accountDropdown">
              <div class="acc-dropdown-header">
                <strong>Chào mừng bạn!</strong>
                Đăng nhập để trải nghiệm tốt hơn
              </div>
              <a class="acc-btn-register" href="signup.jsp">Đăng ký</a>
              <a class="acc-btn-login" href="login.jsp">Đăng nhập</a>
            </div>
          </div>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
</nav>

<section class="support-hero">
  <div class="hero-deco">
    <div class="deco-circle" style="width:60px;height:60px;animation-delay:0s"></div>
    <div class="deco-circle" style="width:36px;height:36px;animation-delay:1.2s;margin-top:40px;background:rgba(100,200,255,0.8)"></div>
    <div class="deco-circle" style="width:22px;height:22px;animation-delay:2.4s;margin-top:10px;background:rgba(255,255,255,0.6)"></div>
  </div>
  <div class="container hero-inner">
    <div class="hero-badge"><i class="fa-solid fa-headset"></i> HỖ TRỢ KHÁCH HÀNG</div>
    <h1 class="hero-title">Chúng tôi luôn ở đây <span>hỗ trợ bạn</span></h1>
    <p class="hero-sub">Gửi yêu cầu, chúng tôi sẽ phản hồi trong thời gian sớm nhất</p>
    <div class="hero-contact-pills">
      <a href="tel:19001234" class="contact-pill"><i class="fa-solid fa-phone"></i> Hotline: 1900 2005</a>
      <a href="mailto:support@au-dela.com" class="contact-pill"><i class="fa-solid fa-envelope"></i> audelabooking@gmail.com</a>
      <span class="contact-pill"><i class="fa-regular fa-clock"></i> 8:00 – 22:00 hàng ngày</span>
    </div>
  </div>
</section>

<div class="support-body">
  <div class="container">
    <div class="row g-4 align-items-start">

      <div class="col-lg-4 col-xl-3" style="position: sticky; top: 76px; align-self: flex-start;">
        <div class="how-card">
          <div class="how-card-header">
            <h3><i class="fa-solid fa-circle-info me-2"></i>Cách thức hỗ trợ</h3>
            <p>Quy trình đơn giản, nhanh chóng</p>
          </div>
          <div class="how-steps">
            <div class="how-step">
              <div class="step-num">1</div>
              <div class="step-text">
                <strong>Gửi yêu cầu</strong>
                <p>Điền form bên cạnh với thông tin chi tiết về vấn đề của bạn.</p>
              </div>
            </div>
            <div class="how-step">
              <div class="step-num">2</div>
              <div class="step-text">
                <strong>Tiếp nhận & xử lý</strong>
                <p>Đội ngũ hỗ trợ sẽ xem xét và xử lý yêu cầu của bạn.</p>
              </div>
            </div>
            <div class="how-step">
              <div class="step-num">3</div>
              <div class="step-text">
                <strong>Nhận phản hồi</strong>
                <p>Theo dõi phản hồi tại mục <strong>Yêu cầu của tôi</strong>.</p>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div class="col-lg-8 col-xl-9">
        <div class="form-card">
          <div class="form-card-header">
            <div>
              <h2><i class="fa-regular fa-paper-plane me-2" style="color:#1a6fde"></i>Gửi yêu cầu hỗ trợ</h2>
              <p>Mô tả vấn đề của bạn, chúng tôi sẽ hỗ trợ sớm nhất có thể</p>
            </div>
            <a href="MainController?action=mySupportRequests" class="btn-my-requests">
              <i class="fa-solid fa-list-check"></i> Yêu cầu của tôi
            </a>
          </div>

          <div class="form-body">

            <c:if test="${rateLimitExceeded}">
              <div class="rate-limit-overlay">
                <div class="rate-limit-icon"><i class="fa-solid fa-clock-rotate-left"></i></div>
                <div>
                  <div class="rate-limit-title">⚠️ Thao tác quá nhiều!</div>
                  <div class="rate-limit-msg">Bạn đã gửi <strong>2 yêu cầu hỗ trợ</strong> trong vòng 1 giờ qua. Vui lòng chờ một chút trước khi gửi thêm.<br>Bạn có thể theo dõi các yêu cầu đang xử lý tại mục bên dưới.</div>
                  <a href="MainController?action=mySupportRequests" class="rate-limit-link">
                    <i class="fa-solid fa-list-check"></i> Xem yêu cầu của tôi
                  </a>
                </div>
              </div>
              <br>
            </c:if>

            <div id="formWrapper" class="${rateLimitExceeded ? 'form-disabled' : ''}">

            <div class="field-group">
              <label>Loại vấn đề <span class="req">*</span></label>
              <div class="category-tabs" id="categoryTabs">
                <div class="cat-tab active" data-value="Thanh toán" onclick="selectCategory(this)">
                  <i class="fa-solid fa-credit-card" style="color:#1a6fde"></i> Thanh toán
                </div>
                <div class="cat-tab danger-tab" data-value="Hủy phòng" onclick="selectCategory(this)">
                  <i class="fa-solid fa-ban" style="color:#e53935"></i> Hủy phòng
                </div>
                <div class="cat-tab" data-value="Check-in" onclick="selectCategory(this)">
                  <i class="fa-solid fa-key" style="color:#7c3aed"></i> Check-in
                </div>
                <div class="cat-tab success-tab" data-value="Hoàn tiền" onclick="selectCategory(this)">
                  <i class="fa-solid fa-rotate-left" style="color:#16a34a"></i> Hoàn tiền
                </div>
                <div class="cat-tab" data-value="Vé vui chơi" onclick="selectCategory(this)">
                  <i class="fa-solid fa-ticket" style="color:#d97706"></i> Vé vui chơi
                </div>
                <div class="cat-tab" data-value="Khác" onclick="selectCategory(this)">
                  <i class="fa-solid fa-ellipsis" style="color:#6b7280"></i> Khác
                </div>
              </div>
              <input type="hidden" id="categoryInput" name="category" value="Thanh toán">
            </div>

            <div class="section-divider"><span>Chi tiết yêu cầu</span></div>

            <form action="CreateSupportRequestController" method="post" id="supportForm" enctype="multipart/form-data">
              
              <input type="hidden" name="category" id="categoryHidden" value="Thanh toán">

              <div class="form-row">
                <div class="field-group">
                  <label>Booking ID <span class="opt">(nếu có)</span></label>
                  <div class="input-wrap">
                    <input type="text" class="field-input" name="bookingId" id="bookingIdField"
                           placeholder="VD: BK-2024-00123"
                           value="${param.bookingId}">
                    <i class="fa-solid fa-hashtag icon-left"></i>
                  </div>
                  <p class="field-hint"><i class="fa-solid fa-circle-info"></i> Nhập nếu vấn đề liên quan đến một đặt phòng cụ thể</p>
                </div>
                <div class="field-group">
                  <label>Tiêu đề <span class="req">*</span></label>
                  <div class="input-wrap">
                    <input type="text" class="field-input" name="subject" required
                           placeholder="VD: Không thể check-in, sai ngày...">
                    <i class="fa-solid fa-pen icon-left"></i>
                  </div>
                </div>
              </div>

              <c:if test="${not empty param.bookingId}">
              <div class="booking-id-note">
                <i class="fa-solid fa-circle-check"></i>
                <span>Yêu cầu đã được liên kết với đặt phòng <strong>${param.bookingId}</strong>. Chúng tôi sẽ xem xét chi tiết đặt phòng của bạn.</span>
              </div>
              </c:if>

              <div class="field-group">
                <label>Nội dung chi tiết <span class="req">*</span></label>
                <div class="input-wrap">
                  <textarea class="field-input no-icon" name="message" required rows="6"
                            placeholder="Mô tả chi tiết vấn đề của bạn: thời gian xảy ra, các bước bạn đã thực hiện, thông báo lỗi (nếu có)..."></textarea>
                </div>
                <p class="field-hint"><i class="fa-solid fa-lightbulb"></i> Mô tả càng chi tiết, chúng tôi càng hỗ trợ được tốt hơn</p>
              </div>
                    <div class="field-group">
  <label>File đính kèm <span class="opt">(nếu có)</span></label>
  <div class="input-wrap">
    <input type="file" class="field-input no-icon" name="attachment"
           accept=".jpg,.jpeg,.png,.pdf,.doc,.docx,.xls,.xlsx,.txt">
  </div>
  <p class="field-hint">
    <i class="fa-solid fa-paperclip"></i>
    Bạn có thể đính kèm ảnh chuyển khoản, hóa đơn, ảnh lỗi màn hình hoặc tài liệu liên quan (tối đa 10MB)
  </p>
</div>
              <div class="submit-area">
                <a href="javascript:history.back()" class="btn-cancel">
                  <i class="fa-solid fa-arrow-left"></i> Quay lại
                </a>
                <button type="submit" class="btn-submit">
                  <i class="fa-solid fa-paper-plane"></i> Gửi yêu cầu hỗ trợ
                </button>
              </div>

            </form>
            </div>
          </div>
        </div>
      </div>

    </div>
  </div>
</div>

<script>
window.addEventListener("scroll", function() {
  document.getElementById("mainNavbar").classList.toggle("scrolled", window.scrollY > 20);
});

function toggleAccountDropdown(e) {
  e.stopPropagation();
  const dd = document.getElementById("accountDropdown");
  const btn = document.getElementById("accountBtn");
  const isOpen = dd.classList.toggle("show");
  btn.classList.toggle("open", isOpen);
}
function toggleUserDropdown(e) {
  e.stopPropagation();
  const dd = document.getElementById("userDropdown");
  const btn = document.getElementById("userBtn");
  if (!dd || !btn) return;
  const isOpen = dd.classList.toggle("show");
  btn.classList.toggle("open", isOpen);
}
window.addEventListener("click", function(e) {
  if (!e.target.closest('#accountWrapper')) {
    const dd = document.getElementById("accountDropdown");
    const btn = document.getElementById("accountBtn");
    if (dd) dd.classList.remove("show");
    if (btn) btn.classList.remove("open");
  }
  if (!e.target.closest('#userWrapper')) {
    const dd = document.getElementById("userDropdown");
    const btn = document.getElementById("userBtn");
    if (dd) dd.classList.remove("show");
    if (btn) btn.classList.remove("open");
  }
});

function selectCategory(el) {
  document.querySelectorAll('.cat-tab').forEach(t => t.classList.remove('active'));
  el.classList.add('active');
  document.getElementById('categoryHidden').value = el.dataset.value;
}
</script>
</body>
</html>
