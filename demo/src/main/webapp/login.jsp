<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập Admin</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <main class="login-page">

        <section class="login-card">

            <form action="login" method="post">

                <div class="avatar-wrap">
                    <img src="${pageContext.request.contextPath}/assets/logoNho.png.png" alt="Gấu trúc">
                </div>

                <h1 class="login-title">ĐĂNG NHẬP ADMIN</h1>

                <div class="heart-line">♥</div>

                <%
                    String error = (String) request.getAttribute("error");
                    if(error != null){
                %>

                    <div class="error-message">
                        <%= error %>
                    </div>

                <%
                    }
                %>

                <div class="form-group">

                    <svg class="field-icon" viewBox="0 0 24 24">

                        <path fill="currentColor"
                            d="M12 12c2.35 0 4.25-1.9 4.25-4.25S14.35 3.5 12 3.5 7.75 5.4 7.75 7.75 9.65 12 12 12Zm0 2c-3.15 0-7 1.58-7 4.4v.85c0 .7.55 1.25 1.25 1.25h11.5c.7 0 1.25-.55 1.25-1.25v-.85c0-2.82-3.85-4.4-7-4.4Z" />

                    </svg>

                    <input
                        type="text"
                        name="username"
                        placeholder="Tên đăng nhập"
                        autocomplete="off"
                        required>

                </div>

                <div class="form-group">

                    <svg class="field-icon" viewBox="0 0 24 24">

                        <path fill="currentColor"
                            d="M17.25 9.6H16V7.45C16 5 14.14 3.2 12 3.2S8 5 8 7.45V9.6H6.75c-.97 0-1.75.78-1.75 1.75v7.15c0 .97.78 1.75 1.75 1.75h10.5c.97 0 1.75-.78 1.75-1.75v-7.15c0-.97-.78-1.75-1.75-1.75ZM10 7.45c0-1.3.9-2.25 2-2.25s2 .95 2 2.25V9.6h-4V7.45Zm3 8.47v1.58h-2v-1.58c-.6-.34-1-.98-1-1.72 0-1.1.9-2 2-2s2 .9 2 2c0 .74-.4 1.38-1 1.72Z" />

                    </svg>

                    <input
                        type="password"
                        name="password"
                        placeholder="Mật khẩu"
                        required>

                </div>

                <div class="options">

                    <label class="remember">

                        <input type="checkbox">

                        <span>Ghi nhớ đăng nhập</span>

                    </label>

                </div>

                <button
                    type="submit"
                    class="login-btn">

                    ĐĂNG NHẬP

                </button>

                <div class="admin-note">

                    Chỉ quản trị viên được phép truy cập hệ thống

                </div>

            </form>

        </section>

    </main>

</body>

</html>