<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập – Au-Delà Booking</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; } html { overflow: hidden; }

        body {
            font-family: 'Nunito', sans-serif;
            height: 100vh; overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
        }

        /* Floating particles */
        .particles { position: fixed; inset: 0; pointer-events: none; z-index: 0; overflow: hidden; }
        .particle {
            position: absolute; border-radius: 50%;
            background: rgba(254,187,2,0.15);
            animation: floatUp linear infinite;
        }
        @keyframes floatUp {
            0%   { transform: translateY(100vh) scale(0); opacity: 0; }
            10%  { opacity: 1; }
            90%  { opacity: 0.5; }
            100% { transform: translateY(-100px) scale(1); opacity: 0; }
        }

        /* Wrapper */
        .login-wrapper {
            position: relative; z-index: 10;
            width: 100%; max-width: 430px;
            animation: fadeInUp 0.55s ease both;
        }
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(28px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* Brand */
        .brand-top { text-align: center; margin-bottom: 22px; }
        .brand-top a {
            display: flex;
            justify-content: center;
            align-items: center;
            text-decoration: none;
        }
        .brand-top p { color: rgba(255,255,255,0.55); font-size: 13px; font-weight: 600; margin-top: 5px; }

        /* Glass card */
        .glass-card {
            background: rgba(255,255,255,0.12);
            backdrop-filter: blur(24px);
            -webkit-backdrop-filter: blur(24px);
            border: 1px solid rgba(255,255,255,0.22);
            border-radius: 24px;
            padding: 36px 34px 30px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.35),
                        inset 0 1px 0 rgba(255,255,255,0.2);
        }

        .card-title { font-size: 22px; font-weight: 900; color: white; margin-bottom: 3px; }
        .card-sub { font-size: 13px; color: rgba(255,255,255,0.55); font-weight: 600; margin-bottom: 22px; }

        /* Alerts */
        .alert-glass {
            display: flex; align-items: center; gap: 10px;
            padding: 11px 14px; border-radius: 11px;
            font-size: 13px; font-weight: 700; margin-bottom: 16px;
            animation: shake 0.35s ease;
        }
        .alert-err { background: rgba(220,38,38,0.2); color: #fca5a5; border: 1px solid rgba(220,38,38,0.3); }
        .alert-ok  { background: rgba(34,197,94,0.2); color: #86efac; border: 1px solid rgba(34,197,94,0.3); }
        @keyframes shake {
            0%,100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }

        /* Fields */
        .field-group { margin-bottom: 15px; }
        .field-label {
            display: block; font-size: 11px; font-weight: 800;
            color: rgba(255,255,255,0.7); text-transform: uppercase;
            letter-spacing: 0.7px; margin-bottom: 7px;
        }
        .field-wrap { position: relative; }
        .field-icon {
            position: absolute; left: 13px; top: 50%;
            transform: translateY(-50%);
            color: rgba(255,255,255,0.4); font-size: 14px;
            pointer-events: none; transition: color 0.2s;
        }
        .field-input {
            width: 100%; padding: 13px 42px;
            background: rgba(255,255,255,0.28);
            border: 1.5px solid rgba(255,255,255,0.35);
            border-radius: 12px;
            font-family: 'Nunito', sans-serif;
            font-size: 15px; font-weight: 600; color: white;
            outline: none;
            transition: border-color 0.2s, background 0.2s, box-shadow 0.2s;
        }
        .field-input::placeholder { color: rgba(255,255,255,0.5); }
        .field-input:focus {
            border-color: #febb02;
            background: rgba(255,255,255,0.38);
            box-shadow: 0 0 0 3px rgba(254,187,2,0.18);
        }
        .field-wrap:focus-within .field-icon { color: #febb02; }

        .eye-btn {
            position: absolute; right: 13px; top: 50%;
            transform: translateY(-50%);
            background: none; border: none;
            color: rgba(255,255,255,0.35);
            cursor: pointer; padding: 0; font-size: 14px;
            transition: color 0.2s;
        }
        .eye-btn:hover { color: #febb02; }

        /* Buttons */
        .btn-submit {
            width: 100%; padding: 14px;
            background: #febb02; color: #001e50;
            border: none; border-radius: 12px;
            font-family: 'Nunito', sans-serif;
            font-size: 16px; font-weight: 900;
            cursor: pointer; transition: all 0.2s; margin-top: 6px;
        }
        .btn-submit:hover {
            background: #f5a800; transform: translateY(-2px);
            box-shadow: 0 8px 28px rgba(254,187,2,0.4);
        }
        .btn-submit:active { transform: translateY(0); }

        .divider {
            display: flex; align-items: center; gap: 10px;
            margin: 18px 0;
            color: rgba(255,255,255,0.25); font-size: 11px; font-weight: 800;
        }
        .divider::before, .divider::after {
            content: ''; flex: 1; height: 1px;
            background: rgba(255,255,255,0.12);
        }

        .btn-back {
            width: 100%; padding: 12px;
            background: rgba(255,255,255,0.07);
            color: rgba(255,255,255,0.75);
            border: 1.5px solid rgba(255,255,255,0.16);
            border-radius: 12px;
            font-family: 'Nunito', sans-serif;
            font-size: 14px; font-weight: 700; cursor: pointer;
            transition: all 0.2s;
            display: flex; align-items: center; justify-content: center; gap: 8px;
            text-decoration: none;
        }
        .btn-back:hover {
            background: rgba(255,255,255,0.38);
            color: white; border-color: rgba(255,255,255,0.5);
        }

        .signup-row {
            text-align: center; margin-top: 18px;
            font-size: 13px; color: rgba(255,255,255,0.5); font-weight: 600;
        }
        .signup-row a { color: #febb02; font-weight: 800; text-decoration: none; }
        .signup-row a:hover { text-decoration: underline; }

        .field-input.is-error {
            border-color: #f87171 !important;
            background: rgba(220,38,38,0.18) !important;
            box-shadow: 0 0 0 3px rgba(220,38,38,0.2) !important;
        }
        .field-error-msg {
            font-size: 11px; font-weight: 700;
            color: #fca5a5; margin-top: 4px;
            display: flex; align-items: center; gap: 4px;
        }
    </style>
</head>
<body style="background: linear-gradient(rgba(0,10,40,0.55), rgba(0,20,70,0.65)), url('<%=request.getContextPath()%>/images/backgrounde.jpg') center/cover no-repeat fixed;">

<div class="particles" id="particles"></div>

<div class="login-wrapper">
    <div class="brand-top">
        <a href="HomeController">
            <svg height="56" viewBox="0 0 312 88" xmlns="http://www.w3.org/2000/svg">
                <defs>
                    <filter id="glow" x="-30%" y="-30%" width="160%" height="160%">
                        <feGaussianBlur stdDeviation="1.5" result="blur"/>
                        <feMerge><feMergeNode in="blur"/><feMergeNode in="SourceGraphic"/></feMerge>
                    </filter>
                </defs>
                <g filter="url(#glow)" transform="translate(14,0)">
                    <text x="0" y="62" font-family="Georgia,'Times New Roman',serif"
                          font-size="46" font-weight="700" font-style="italic"
                          fill="#8ee0ff" stroke="#8ee0ff" stroke-width="1.5">A</text>
                    <g transform="translate(14,22)">
                        <path d="M0,-7 L2,-2 L0,2.5 L-2,-2 Z" fill="#ffc62e"/>
                        <path d="M-7,0 L-2,-2 L2.5,0 L-2,2 Z" fill="#ffc62e"/>
                        <path d="M7,0 L2,-2 L-2.5,0 L2,2 Z" fill="#ffc62e"/>
                        <path d="M0,7 L2,2 L0,-2.5 L-2,2 Z" fill="#ffc62e"/>
                        <circle cx="0" cy="0" r="1.8" fill="white"/>
                    </g>
                    <text x="36" y="62" font-family="Georgia,'Times New Roman',serif"
                          font-size="46" font-weight="700" font-style="italic"
                          fill="#8ee0ff" stroke="#8ee0ff" stroke-width="1.5" letter-spacing="-1">u</text>
                    <text x="80" y="58" font-family="Georgia,'Times New Roman',serif"
                          font-size="42" font-weight="400" font-style="italic" fill="#aaccee">-</text>
                    <text x="102" y="62" font-family="Georgia,'Times New Roman',serif"
                          font-size="46" font-weight="700" font-style="italic"
                          fill="#ffc62e" letter-spacing="-1">Delà</text>
                </g>
                <text x="32" y="78" font-family="Arial,sans-serif" font-size="10" font-weight="600"
                      fill="#8ee0ff" text-anchor="middle" letter-spacing="2.5">BOOKING</text>
                <text x="214" y="78" font-family="Arial,sans-serif" font-size="10" font-weight="600"
                      fill="#ffc62e" text-anchor="middle" letter-spacing="2">EXPERIENCE</text>
            </svg>
        </a>
    </div>

    <div class="glass-card">
        <div class="card-title">Chào mừng trở lại 👋</div>
        <div class="card-sub">Đăng nhập để tiếp tục</div>

        <c:if test="${not empty message}">
            <div class="alert-glass alert-err"><i class="fa-solid fa-circle-xmark"></i> ${message}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert-glass alert-err"><i class="fa-solid fa-circle-xmark"></i> ${error}</div>
        </c:if>
        <c:if test="${not empty msg}">
            <div class="alert-glass alert-ok"><i class="fa-solid fa-circle-check"></i> ${msg}</div>
        </c:if>

        <form action="MainController" method="post" novalidate onsubmit="return validateForm(this)">
            <input type="hidden" name="action" value="login">
            <input type="hidden" name="redirect" value="${param.redirect}">

            <div class="field-group">
                <label class="field-label">Email / Tài khoản</label>
                <div class="field-wrap">
                    <i class="fa-solid fa-user field-icon"></i>
                    <input type="text" name="txtUsername" class="field-input"
                           placeholder="Nhập tài khoản..." required autocomplete="username">
                </div>
            </div>

            <div class="field-group">
                <label class="field-label">Mật khẩu</label>
                <div class="field-wrap">
                    <i class="fa-solid fa-lock field-icon"></i>
                    <input type="password" name="txtPassword" id="pwdField" class="field-input"
                           placeholder="Nhập mật khẩu..." required autocomplete="current-password">
                    <button type="button" class="eye-btn" onclick="togglePwd()">
                        <i class="fa-solid fa-eye" id="eyeIcon"></i>
                    </button>
                </div>
            </div>

            <button type="submit" class="btn-submit">
                <i class="fa-solid fa-right-to-bracket me-1"></i> Đăng nhập
            </button>
        </form>

        <div class="divider">HOẶC</div>

        <a href="HomeController" class="btn-back">
            <i class="fa-solid fa-arrow-left"></i> Quay lại
        </a>

        <div class="signup-row">
            Chưa có tài khoản? <a href="signup.jsp">Đăng ký ngay</a>
        </div>
    </div>
</div>

<script>
(function() {
    const c = document.getElementById('particles');
    for (let i = 0; i < 16; i++) {
        const p = document.createElement('div');
        p.className = 'particle';
        const s = Math.random() * 10 + 4;
        p.style.cssText = 'width:'+s+'px;height:'+s+'px;left:'+(Math.random()*100)+'%;animation-duration:'+(Math.random()*12+8)+'s;animation-delay:'+(Math.random()*10)+'s';
        c.appendChild(p);
    }
})();

function validateForm(form) {
    let valid = true;
    form.querySelectorAll('.is-error').forEach(el => el.classList.remove('is-error'));
    form.querySelectorAll('.field-error-msg').forEach(el => el.remove());

    function showError(input, msg) {
        input.classList.add('is-error');
        const div = document.createElement('div');
        div.className = 'field-error-msg';
        div.innerHTML = '<i class="fa-solid fa-circle-exclamation"></i> ' + msg;
        input.closest('.field-wrap').insertAdjacentElement('afterend', div);
        valid = false;
    }

    const user = form.querySelector('[name="txtUsername"]');
    const pwd  = form.querySelector('[name="txtPassword"]');

    if (!user.value.trim()) showError(user, 'Vui lòng nhập tài khoản');
    if (!pwd.value)         showError(pwd,  'Vui lòng nhập mật khẩu');

    return valid;
}

function togglePwd() {
    const f = document.getElementById('pwdField');
    const i = document.getElementById('eyeIcon');
    if (f.type === 'password') { f.type = 'text'; i.classList.replace('fa-eye','fa-eye-slash'); }
    else { f.type = 'password'; i.classList.replace('fa-eye-slash','fa-eye'); }
}
</script>
</body>
</html>
