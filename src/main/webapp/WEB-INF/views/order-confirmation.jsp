
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Confirmed | Flora Farm Co.</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/vendor/bootstrap.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .confirmation-wrapper {
            max-width: 650px;
            margin: 90px auto;
            padding: 25px;
            text-align: center;
        }

        .confirmation-card {
            background: white;
            padding: 45px 30px;
            border-radius: 14px;
            box-shadow: 0 3px 20px rgba(0,0,0,0.08);
        }

        .success-icon {
            font-size: 55px;
            color: #557153;
            margin-bottom: 20px;
        }

        .order-number {
            background: #f2f5ef;
            padding: 15px;
            border-radius: 8px;
            margin: 25px 0;
        }

        .home-btn {
            display: inline-block;
            background: #557153;
            color: white;
            padding: 12px 25px;
            border-radius: 6px;
            text-decoration: none;
            margin-top: 15px;
        }

        .home-btn:hover {
            color: white;
            background: #3f5940;
        }
    </style>
</head>

<body>

<div class="confirmation-wrapper">

    <div class="confirmation-card">

        <div class="success-icon">✓</div>

        <h2>Order Placed Successfully!</h2>

        <p class="text-muted mt-3">
            Thank you for shopping with Flora Farm Co.
            Your order has been received.
        </p>

        <div class="order-number">
            <p class="mb-1">Your Order ID</p>
            <h3>#${order.orderId}</h3>
        </div>

        <p>
            <strong>Order Amount:</strong>
            ₹<fmt:formatNumber
                value="${order.totalAmount}"
                minFractionDigits="2"/>
        </p>

        <p>
            <strong>Payment:</strong> Cash on Delivery
        </p>

        <p>
            <strong>Status:</strong> ${order.orderStatus}
        </p>

        <p class="text-muted mt-3">
            Please keep your phone available for delivery updates.
        </p>

        <a href="${pageContext.request.contextPath}/"
           class="home-btn">
            Continue Shopping
        </a>

    </div>

</div>

</body>
</html>
