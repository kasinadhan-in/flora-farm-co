
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account | Flora Farm Co.</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/vendor/bootstrap.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .auth-container {
            max-width: 500px;
            margin: 70px auto;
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
            margin-bottom: 15px;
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

        <h2>Join Flora Farm Co.</h2>
        <p class="text-center text-muted">
            Create your customer account
        </p>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <c:out value="${error}"/>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/register"
              method="post">

            <label>Full Name</label>
            <input type="text" name="fullName"
                   class="form-control" maxlength="100" required>

            <label>Username</label>
            <input type="text" name="username"
                   class="form-control" maxlength="50" required>

            <label>Email</label>
            <input type="email" name="email"
                   class="form-control" maxlength="100" required>

            <label>Phone Number</label>
            <input type="tel" name="phone"
                   class="form-control"
                   pattern="[0-9]{10,15}"
                   title="Enter 10 to 15 digits" required>

            <label>Password</label>
            <input type="password" name="password"
                   class="form-control" minlength="8" required>

            <label>Confirm Password</label>
            <input type="password" name="confirmPassword"
                   class="form-control" minlength="8" required>

            <button type="submit" class="btn btn-success">
                Create Account
            </button>

        </form>

        <div class="auth-link">
            Already have an account?
            <a href="${pageContext.request.contextPath}/login">
                Login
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
