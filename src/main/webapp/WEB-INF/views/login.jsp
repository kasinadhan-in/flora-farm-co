
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Flora Farm Co.</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/vendor/bootstrap.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .auth-container {
            max-width: 450px;
            margin: 90px auto;
            padding: 35px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 25px rgba(0,0,0,0.08);
        }

        .auth-container h2 {
            text-align: center;
            margin-bottom: 10px;
        }

        .auth-container .form-control {
            margin-bottom: 18px;
            padding: 12px;
        }

        .auth-container button {
            width: 100%;
            padding: 12px;
        }

        .auth-link {
            text-align: center;
            margin-top: 20px;
        }
    </style>
</head>

<body>

<div class="container">
    <div class="auth-container">

        <h2>Welcome Back</h2>
        <p class="text-center text-muted">
            Login to Flora Farm Co.
        </p>

        <c:if test="${not empty success}">
            <div class="alert alert-success">
                <c:out value="${success}"/>
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <c:out value="${error}"/>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login"
              method="post">

            <label>Username</label>
            <input type="text" name="username"
                   class="form-control" required>

            <label>Password</label>
            <input type="password" name="password"
                   class="form-control" required>

            <button type="submit" class="btn btn-success">
                Login
            </button>

        </form>

        <div class="auth-link">
            Don't have an account?
            <a href="${pageContext.request.contextPath}/register">
                Register
            </a>
        </div>

        <div class="auth-link">
            <a href="${pageContext.request.contextPath}/">
                Back to Home
            </a>
        </div>

    </div>
</div>

</body>
</html>
