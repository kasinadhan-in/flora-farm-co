<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <script>document.documentElement.classList.add('js')</script>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Shop Flowers | Flora Farm Co.</title>
  <meta name="description" content="Browse the full Fleur bouquet shop — filter fresh, hand-tied bouquets by occasion, colour and price. Same-day delivery across the city. jQuery-free Bootstrap 5 template.">

  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,500;0,600;1,400;1,500&family=Jost:wght@300;400;500;600&display=swap" rel="stylesheet">

  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/vendor/bootstrap.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

  <!-- ============================================================ NAV -->
  <header>
    <nav class="site-nav scrolled" aria-label="Primary">
      <div class="container">
        <a class="nav-brand" href="${pageContext.request.contextPath}/">Flora Farm Co.<span class="mark">.</span></a>

        <ul class="nav-links" id="primary-menu">
          <li><a href="${pageContext.request.contextPath}/shop" class="active">Shop</a></li>
          <li><a href="${pageContext.request.contextPath}/#occasions">Occasions</a></li>
          
          <li><a href="${pageContext.request.contextPath}/#story">Our Story</a></li>
          <li><a href="${pageContext.request.contextPath}/#services">Services</a></li>
          <li><a href="${pageContext.request.contextPath}/#delivery">Delivery</a></li>
        </ul>

        <div class="nav-actions">
          <c:choose>
            <c:when test="${sessionScope.loggedInUserType == 'CUSTOMER'}">
              <span class="nav-welcome">Welcome, <c:out value="${sessionScope.loggedInUserName}"/></span>
              <a class="cart-pill" href="${pageContext.request.contextPath}/cart" aria-label="Open shopping cart">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" aria-hidden="true"><path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/><path d="M3 6h18"/><path d="M16 10a4 4 0 0 1-8 0"/></svg>
                <span>Bag</span>
              </a>
              <a href="${pageContext.request.contextPath}/logout" class="btn btn-rose btn-sm">Logout</a>
            </c:when>
            <c:when test="${sessionScope.loggedInUserType == 'FARMER'}">
              <span class="nav-welcome">Welcome, <c:out value="${sessionScope.loggedInUserName}"/></span>
              <a href="${pageContext.request.contextPath}/farmer/dashboard" class="btn btn-rose btn-sm">Farmer Dashboard</a>
              <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline btn-sm">Logout</a>
            </c:when>
            <c:otherwise>
              <a href="${pageContext.request.contextPath}/login" class="btn btn-outline btn-sm">Login</a>
              <a href="${pageContext.request.contextPath}/register" class="btn btn-rose btn-sm">Register</a>
            </c:otherwise>
          </c:choose>
          <a href="${pageContext.request.contextPath}/" class="btn btn-rose btn-sm d-none d-lg-inline-flex">Home</a>
          <button type="button" class="nav-toggle" aria-expanded="false" aria-controls="primary-menu" aria-label="Toggle menu">
            <span></span><span></span><span></span>
          </button>
        </div>
      </div>
    </nav>
    <div class="nav-backdrop" aria-hidden="true"></div>
  </header>

  <main>
    <!-- ==================================================== PAGE HEAD -->
    <section class="page-head">
      <div class="container">
        <p class="breadcrumb-line"><a href="${pageContext.request.contextPath}/">Home</a> &nbsp;/&nbsp; Shop</p>
        <h1>The Bouquet Shop</h1>
        <p class="section-lead" style="margin:1rem auto 0">Every bouquet is tied by hand the morning it ships. Filter by occasion, colour or price to find the one.</p>
      </div>
    </section>

    <!-- ====================================================== SHOP -->
    <section class="section" style="padding-top:3rem">
      <div class="container">
        <div class="shop-layout">

          <!-- Filters sidebar -->
          <aside class="shop-filters" aria-label="Filter bouquets">
            <div class="d-flex justify-content-between align-items-center d-lg-none" style="margin-bottom:1.2rem">
              <strong style="font-family:var(--serif);font-size:1.4rem">Filters</strong>
              <button type="button" class="cart-close" data-filters-close aria-label="Close filters">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M18 6 6 18M6 6l12 12"/></svg>
              </button>
            </div>

            <div class="filter-group">
              <h4>Flower Category</h4>
              <label class="filter-opt"><input type="checkbox" data-shop-occasion value="1"> Roses</label>
              <label class="filter-opt"><input type="checkbox" data-shop-occasion value="2"> Lilies</label>
              <label class="filter-opt"><input type="checkbox" data-shop-occasion value="3"> Jasmine</label>
              <label class="filter-opt"><input type="checkbox" data-shop-occasion value="4"> Marigold</label>
              <label class="filter-opt"><input type="checkbox" data-shop-occasion value="5"> Sunflower</label>
            </div>

            <button type="button" class="btn btn-ghost btn-block" data-shop-clear>Clear all filters</button>
          </aside>

          <!-- Products -->
          <div>
            <div class="shop-toolbar">
              <button type="button" class="btn btn-outline btn-sm filter-toggle-mobile" data-filters-open>
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="M4 6h16M7 12h10M10 18h4"/></svg>
                Filters
              </button>
              <p class="shop-count"><b data-shop-count><c:out value="${products.size()}"/></b> products</p>
              <label class="d-flex align-items-center gap-2" style="gap:.5rem">
                <span class="visually-hidden">Sort by</span>
                <select class="sort-select" data-shop-sort aria-label="Sort bouquets">
                  <option value="featured">Featured</option>
                  <option value="price-low">Price: low to high</option>
                  <option value="price-high">Price: high to low</option>
                  <option value="name">Name: A to Z</option>
                </select>
              </label>
            </div>

            <div class="product-grid cols-3" data-shop-grid>

              <c:forEach var="product" items="${products}">

                <article class="product-card reveal"
                         data-occasion="${product.categoryId}"
                         data-price="${product.price}"
                         data-name="${product.productName}">

                  <div class="product-media">
                    <img src="${pageContext.request.contextPath}/${product.imagePath}"
                         alt="${product.productName}"
                         width="400" height="400" loading="lazy">
                  </div>

                  <div class="product-body">
                    <h3><c:out value="${product.productName}"/></h3>
                    <p class="note"><c:out value="${product.description}"/></p>

                    <div class="product-foot">
                      <span class="product-price">₹<c:out value="${product.price}"/></span>
                      <form method="post" action="${pageContext.request.contextPath}/cart/add" class="add-to-cart-form"><input type="hidden" name="productId" value="${product.productId}"><button type="submit" class="add-btn">
                        <svg width="14" height="14" viewBox="0 0 24 24"
                             fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true">
                          <path d="M12 5v14M5 12h14"/>
                        </svg>
                        <span class="add-label">Add</span>
                      </button></form>
                    </div>

                  </div>
                </article>

              </c:forEach>

              <p class="empty-note" hidden>No bouquets match those filters — try clearing a few.</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- ================================================== NEWSLETTER -->
    <section class="section-sm">
      <div class="container">
        <div class="newsletter reveal">
          <span class="eyebrow center" style="color:rgba(255,255,255,.85)">Join the List</span>
          <h2>Bloom notes in your inbox</h2>
          <p>What's in season, care tips, and the occasional subscriber-only bunch. One gentle email a week — no more.</p>
          <form class="news-form" data-validate novalidate>
            <label for="news-email" class="visually-hidden">Email address</label>
            <input type="email" id="news-email" name="email" placeholder="you@example.com" required autocomplete="email">
            <button type="submit" class="btn">Subscribe</button>
          </form>
          <p class="form-msg" role="status" aria-live="polite"></p>
        </div>
      </div>
    </section>
  </main>

  <!-- ======================================================= FOOTER -->
  <footer class="site-footer">
    <div class="container">
      <div class="footer-grid">
        <div class="footer-col">
          <a href="${pageContext.request.contextPath}/" class="footer-brand">Flora Farm Co.<span class="mark">.</span></a>
          <p>Flora Farm Co. connects customers with flower farmers, making it easy to discover and order fresh flowers online.</p>
          <div class="social-row">
            <a href="#" aria-label="Flora Farm Co. on Instagram"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><rect x="2" y="2" width="20" height="20" rx="5"/><circle cx="12" cy="12" r="4"/><circle cx="17.5" cy="6.5" r="1.2" fill="currentColor" stroke="none"/></svg></a>
            <a href="#" aria-label="Flora Farm Co. on Pinterest"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><circle cx="12" cy="12" r="10"/><path d="M8.5 20c1-3 2.5-8 2.5-8m0 0c-.4-1 0-2.5 1.5-2.5s2 1.3 1.6 3c-.4 2-2 3-3.1 2.5"/></svg></a>
            <a href="#" aria-label="Flora Farm Co. on Facebook"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M15 3h-3a4 4 0 0 0-4 4v3H5v4h3v7h4v-7h3l1-4h-4V7a1 1 0 0 1 1-1h3z"/></svg></a>
          </div>
        </div>

        <div class="footer-col">
          <h5>Shop</h5>
          <ul>
            <li><a href="${pageContext.request.contextPath}/shop">All bouquets</a></li>
            <li><a href="${pageContext.request.contextPath}/shop">Birthday</a></li>
            <li><a href="${pageContext.request.contextPath}/shop">Weddings</a></li>
            
            <li><a href="${pageContext.request.contextPath}/shop">Sympathy</a></li>
          </ul>
        </div>

        <div class="footer-col">
          <h5>Studio</h5>
          <ul>
            <li><a href="${pageContext.request.contextPath}/#story">Our story</a></li>
            <li><a href="${pageContext.request.contextPath}/#services">Services</a></li>
            <li><a href="${pageContext.request.contextPath}/#gallery">Gallery</a></li>
            <li><a href="${pageContext.request.contextPath}/#delivery">Delivery areas</a></li>
            <li><a href="${pageContext.request.contextPath}/#reviews">Reviews</a></li>
          </ul>
        </div>

        <div class="footer-col">
          <h5>Visit Us</h5>
          <ul class="footer-contact">
            <li><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><path d="M12 21s-7-6.2-7-11a7 7 0 0 1 14 0c0 4.8-7 11-7 11z"/><circle cx="12" cy="10" r="2.5"/></svg> 14 Rowan Hill Lane, Old Town</li>
            <li><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><path d="M22 16.9v3a2 2 0 0 1-2.2 2 19.8 19.8 0 0 1-8.6-3 19.5 19.5 0 0 1-6-6 19.8 19.8 0 0 1-3-8.6A2 2 0 0 1 4.1 2h3a2 2 0 0 1 2 1.7c.1.9.4 1.8.7 2.6a2 2 0 0 1-.5 2.1L8.1 9.9a16 16 0 0 0 6 6l1.5-1.2a2 2 0 0 1 2.1-.4c.8.3 1.7.6 2.6.7a2 2 0 0 1 1.7 2z"/></svg> (555) 0142 — 3390</li>
            <li><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><rect x="3" y="5" width="18" height="14" rx="2"/><path d="m3 7 9 6 9-6"/></svg> hello@fleur-studio.example</li>
            <li><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></svg> Tue–Sun, 9am–6pm</li>
          </ul>
        </div>
      </div>

      <div class="footer-bottom">
        <span>&copy; 2026 Flora Farm Co. All rights reserved.</span>
        <span><a href="#">Privacy</a> &middot; <a href="#">Terms</a> &middot; <a href="#">Care Guide</a></span>
      </div>
    </div>
  </footer>
<script src="${pageContext.request.contextPath}/js/vendor/bootstrap.bundle.min.js"></script>
  <script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
