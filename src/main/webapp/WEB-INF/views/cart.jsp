
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>My Cart | Flora Farm Co.</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/vendor/bootstrap.min.css">

    <style>
        body { background: #f7f8f6; }

        .cart-container {
            max-width: 1050px;
            margin: 50px auto;
        }

        .cart-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 18px;
        }

        .cart-image {
            width: 90px;
            height: 90px;
            object-fit: cover;
            border-radius: 9px;
        }

        .cart-total {
            font-size: 25px;
            font-weight: bold;
            color: #28734b;
        }
    </style>
</head>

<body>

<div class="container cart-container">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2>My Shopping Cart</h2>
            <p class="text-muted">Your selected fresh flowers</p>
        </div>

        <a href="${pageContext.request.contextPath}/shop"
           class="btn btn-outline-success">
            Continue Shopping
        </a>
    </div>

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

    <c:choose>

        <c:when test="${empty items}">
            <div class="cart-card text-center py-5">
                <h4>Your cart is empty</h4>
                <p class="text-muted">
                    Explore our collection of fresh flowers.
                </p>

                <a href="${pageContext.request.contextPath}/shop"
                   class="btn btn-success">
                    Browse Flowers
                </a>
            </div>
        </c:when>

        <c:otherwise>

            <c:forEach var="item" items="${items}">
                <div class="cart-card">

                    <div class="row align-items-center">

                        <div class="col-md-2">
                            <c:if test="${not empty item.product.imagePath}">
                                <img class="cart-image"
                                     src="${pageContext.request.contextPath}/${item.product.imagePath}"
                                     alt="Flower">
                            </c:if>
                        </div>

                        <div class="col-md-3">
                            <h5>
                                <c:out value="${item.product.productName}"/>
                            </h5>

                            <span class="text-muted">
                                ₹<c:out value="${item.product.price}"/> each
                            </span>
                        </div>

                        <div class="col-md-3">

                            <form method="post"
                                  action="${pageContext.request.contextPath}/cart/update"
                                  class="d-flex gap-2">

                                <input type="hidden" name="cartItemId"
                                       value="${item.cartItemId}">

                                <input type="number" name="quantity"
                                       value="${item.quantity}"
                                       min="1"
                                       max="${item.product.stockQuantity}"
                                       class="form-control"
                                       style="max-width:85px"
                                       required>

                                <button type="submit"
                                        class="btn btn-outline-success btn-sm">
                                    Update
                                </button>

                            </form>

                        </div>

                        <div class="col-md-2">
                            <strong>
                                ₹<fmt:formatNumber
                                    value="${item.product.price * item.quantity}"
                                    minFractionDigits="2"
                                    maxFractionDigits="2"/>
                            </strong>
                        </div>

                        <div class="col-md-2">
                            <form method="post"
                                  action="${pageContext.request.contextPath}/cart/remove">

                                <input type="hidden" name="cartItemId"
                                       value="${item.cartItemId}">

                                <button type="submit"
                                        class="btn btn-outline-danger btn-sm">
                                    Remove
                                </button>

                            </form>
                        </div>

                    </div>
                </div>
            </c:forEach>

            <div class="cart-card text-end">

                <p class="text-muted mb-1">Cart Total</p>

                <div class="cart-total">
                    ₹<fmt:formatNumber value="${total}"
                         minFractionDigits="2" maxFractionDigits="2"/>
                </div>

				<a href="${pageContext.request.contextPath}/checkout"
				   class="btn btn-primary">
				    Proceed to Checkout
				</a>

            </div>

        </c:otherwise>

    </c:choose>

</div>

</body>
</html>
