
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Farmer Dashboard | Flora Farm Co.</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/vendor/bootstrap.min.css">

    <style>
        body { background: #f5f7f4; }
        .dashboard { max-width: 1150px; margin: 45px auto; }
        .stat-card, .table-card {
            background: white;
            padding: 24px;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,.05);
        }
        .stat-number { font-size: 30px; font-weight: 700; color: #28734b; }
        .product-image {
            width: 55px; height: 55px;
            object-fit: cover; border-radius: 8px;
        }
    </style>
</head>

<body>

<div class="container dashboard">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2>Farmer Dashboard</h2>
            <p class="text-muted">
                Welcome, <c:out value="${sessionScope.loggedInUserName}"/>!
            </p>
        </div>

        <div>
            <a href="${pageContext.request.contextPath}/farmer/products/add"
               class="btn btn-success">+ Add Product</a>

            <a href="${pageContext.request.contextPath}/logout"
               class="btn btn-outline-secondary">Logout</a>
        </div>
    </div>

    <c:if test="${not empty success}">
        <div class="alert alert-success"><c:out value="${success}"/></div>
    </c:if>

    <div class="stat-card mb-4">
        <p class="text-muted mb-1">Total Products</p>
        <div class="stat-number">${productCount}</div>
    </div>

    <div class="table-card">
        <h4 class="mb-4">My Products</h4>

        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th>Image</th>
                        <th>Product</th>
                        <th>Price</th>
                        <th>Stock</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="p" items="${products}">
                        <tr>
                            <td>
                                <c:if test="${not empty p.imagePath}">
                                    <img class="product-image"
                                         src="${pageContext.request.contextPath}/${p.imagePath}"
                                         alt="Product">
                                </c:if>
                            </td>

                            <td><c:out value="${p.productName}"/></td>
                            <td>₹<c:out value="${p.price}"/></td>
                            <td><c:out value="${p.stockQuantity}"/></td>

                            <td>
                                <c:choose>
                                    <c:when test="${p.status == 'ACTIVE'}">
                                        <span class="badge bg-success">Active</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary">Inactive</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <a class="btn btn-sm btn-outline-primary mb-1"
                                   href="${pageContext.request.contextPath}/farmer/products/edit/${p.productId}">
                                    Edit
                                </a>

                                <form method="post"
                                      action="${pageContext.request.contextPath}/farmer/products/status/${p.productId}"
                                      class="d-inline">
                                    <button class="btn btn-sm btn-outline-warning mb-1"
                                            type="submit">
                                        Toggle
                                    </button>
                                </form>

                                <form method="post"
                                      action="${pageContext.request.contextPath}/farmer/products/delete/${p.productId}"
                                      class="d-inline"
                                      onsubmit="return confirm('Delete this product?');">
                                    <button class="btn btn-sm btn-outline-danger mb-1"
                                            type="submit">
                                        Delete
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty products}">
                        <tr>
                            <td colspan="6" class="text-center text-muted">
                                No products added yet.
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

</div>
</body>
</html>
