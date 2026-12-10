
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Manage Product | Flora Farm Co.</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/vendor/bootstrap.min.css">

    <style>
        body { background: #f5f7f4; }
        .form-card {
            max-width: 650px;
            margin: 50px auto;
            padding: 35px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,.06);
        }
        .form-control, .form-select { margin-bottom: 16px; }
    </style>
</head>

<body>

<div class="container">
    <div class="form-card">

        <h2 class="mb-4">
            <c:choose>
                <c:when test="${not empty product}">Edit Product</c:when>
                <c:otherwise>Add New Product</c:otherwise>
            </c:choose>
        </h2>

        <c:if test="${not empty error}">
            <div class="alert alert-danger"><c:out value="${error}"/></div>
        </c:if>

        <form method="post"
              action="${pageContext.request.contextPath}/farmer/products/save">

            <c:if test="${not empty product}">
                <input type="hidden" name="productId"
                       value="${product.productId}">
            </c:if>

            <label class="form-label">Product Name</label>
            <input type="text" name="productName"
                   class="form-control" maxlength="100"
                   value="<c:out value='${product.productName}'/>"
                   required>

            <label class="form-label">Description</label>
            <textarea name="description" class="form-control"
                      rows="3"><c:out value="${product.description}"/></textarea>

            <label class="form-label">Category</label>
            <select name="categoryId" class="form-select" required>
                <option value="">Select category</option>

                <option value="1"
                    <c:if test="${product.categoryId == 1}">selected</c:if>>
                    Roses
                </option>

                <option value="2"
                    <c:if test="${product.categoryId == 2}">selected</c:if>>
                    Lilies
                </option>

                <option value="3"
                    <c:if test="${product.categoryId == 3}">selected</c:if>>
                    Jasmine
                </option>

                <option value="4"
                    <c:if test="${product.categoryId == 4}">selected</c:if>>
                    Marigold
                </option>

                <option value="5"
                    <c:if test="${product.categoryId == 5}">selected</c:if>>
                    Sunflower
                </option>
            </select>

            <label class="form-label">Price (₹)</label>
            <input type="number" name="price" class="form-control"
                   min="0.01" step="0.01"
                   value="${product.price}" required>

            <label class="form-label">Stock Quantity</label>
            <input type="number" name="stockQuantity"
                   class="form-control" min="0"
                   value="${product.stockQuantity}" required>

            <label class="form-label">Image Path</label>
            <input type="text" name="imagePath"
                   class="form-control"
                   placeholder="img/red-roses.jpg"
                   value="<c:out value='${product.imagePath}'/>">

            <small class="text-muted">
                Place the image inside src/main/webapp/img and enter its
                relative path, for example img/my-flower.jpg.
            </small>

            <div class="mt-4">
                <button type="submit" class="btn btn-success">
                    Save Product
                </button>

                <a href="${pageContext.request.contextPath}/farmer/dashboard"
                   class="btn btn-outline-secondary">
                    Cancel
                </a>
            </div>

        </form>
    </div>
</div>

</body>
</html>
