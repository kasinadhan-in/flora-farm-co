
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout | Flora Farm Co.</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/vendor/bootstrap.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .checkout-wrapper {
            max-width: 1100px;
            margin: 60px auto;
            padding: 20px;
        }

        .checkout-card {
            background: #fff;
            padding: 28px;
            border-radius: 12px;
            box-shadow: 0 3px 18px rgba(0,0,0,0.07);
            margin-bottom: 25px;
        }

        .checkout-card h3 {
            margin-bottom: 22px;
        }

        .checkout-card label {
            font-weight: 600;
            margin-bottom: 7px;
        }

        .checkout-card input,
        .checkout-card textarea {
            margin-bottom: 18px;
        }

        .place-order-btn {
            background: #557153;
            color: white;
            border: none;
            padding: 13px 25px;
            border-radius: 6px;
            width: 100%;
            font-weight: 600;
        }

        .place-order-btn:hover {
            background: #3f5940;
            color: white;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
        }

        .payment-option {
            background: #f5f7f3;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
    </style>
</head>

<body>

<div class="checkout-wrapper">

    <div class="mb-4">
        <h2>Checkout</h2>
        <p>Enter your delivery details to complete your order.</p>
    </div>

    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger">${errorMessage}</div>
    </c:if>

    <div class="row">

        <!-- Delivery Details -->
        <div class="col-lg-7">

            <div class="checkout-card">

                <h3>Delivery Information</h3>

                <form method="post"
                      action="${pageContext.request.contextPath}/checkout/place">

                    <label>Full Name</label>
                    <input type="text"
                           name="shippingName"
                           class="form-control"
                           maxlength="100"
                           required>

                    <label>Address</label>
                    <textarea name="shippingAddress"
                              class="form-control"
                              rows="3"
                              maxlength="255"
                              required></textarea>

                    <label>City</label>
                    <input type="text"
                           name="city"
                           class="form-control"
                           maxlength="60"
                           required>

                    <label>State</label>
                    <input type="text"
                           name="state"
                           class="form-control"
                           maxlength="60"
                           required>

                    <label>PIN Code</label>
                    <input type="text"
                           name="postalCode"
                           class="form-control"
                           maxlength="6"
                           pattern="[0-9]{6}"
                           inputmode="numeric"
                           required>

                    <label>Phone Number</label>
                    <input type="tel"
                           name="phone"
                           class="form-control"
                           maxlength="15"
                           pattern="[0-9]{10,15}"
                           inputmode="numeric"
                           required>

                    <h4 class="mt-4 mb-3">Payment Method</h4>

                    <div class="payment-option">
                        <strong>Cash on Delivery (COD)</strong>
                        <p class="mb-0">
                            Pay when your flowers are delivered.
                        </p>
                    </div>

                    <button type="submit" class="place-order-btn">
                        Place Order
                    </button>

                </form>

            </div>

        </div>

        <!-- Order Summary -->
        <div class="col-lg-5">

            <div class="checkout-card">

                <h3>Order Summary</h3>

                <c:forEach var="item" items="${cartItems}">

                    <div class="summary-row">
                        <span>
                            ${item.product.productName}
                            × ${item.quantity}
                        </span>

                        <strong>
                            ₹<fmt:formatNumber
                                value="${item.product.price * item.quantity}"
                                minFractionDigits="2"/>
                        </strong>
                    </div>

                </c:forEach>

                <hr>

                <div class="summary-row">
                    <strong>Total Amount</strong>
                    <strong>
                        ₹<fmt:formatNumber
                            value="${total}"
                            minFractionDigits="2"/>
                    </strong>
                </div>

                <p class="text-muted mt-3 mb-0">
                    Delivery charges, if applicable, are not included.
                </p>

            </div>

        </div>

    </div>

    <a href="${pageContext.request.contextPath}/cart"
       class="text-decoration-none">
        ← Back to Cart
    </a>

</div>

</body>
</html>
