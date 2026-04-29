<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ShopMS – Dashboard</title>
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;600;700;800&family=JetBrains+Mono:wght@400;600&display=swap" rel="stylesheet">
<style>
  :root{--bg:#0d0f14;--surface:#161920;--card:#1c1f2a;--border:#272b38;--accent:#6c63ff;--accent2:#00d4aa;--accent3:#ff6584;--text:#e8eaf0;--muted:#6b7280;--success:#10b981;--warning:#f59e0b;}
  *{margin:0;padding:0;box-sizing:border-box;}
  body{background:var(--bg);color:var(--text);font-family:'Sora',sans-serif;min-height:100vh;display:flex;}
  /* Sidebar */
  .sidebar{width:240px;background:var(--surface);border-right:1px solid var(--border);display:flex;flex-direction:column;padding:0;position:fixed;height:100vh;z-index:10;}
  .logo{padding:24px 20px;border-bottom:1px solid var(--border);}
  .logo h1{font-size:20px;font-weight:800;background:linear-gradient(135deg,var(--accent),var(--accent2));-webkit-background-clip:text;-webkit-text-fill-color:transparent;letter-spacing:-0.5px;}
  .logo p{font-size:11px;color:var(--muted);margin-top:2px;font-family:'JetBrains Mono',monospace;}
  nav{flex:1;padding:16px 0;}
  nav a{display:flex;align-items:center;gap:12px;padding:12px 20px;color:var(--muted);text-decoration:none;font-size:14px;font-weight:500;transition:all .2s;border-left:3px solid transparent;}
  nav a:hover,nav a.active{color:var(--text);background:rgba(108,99,255,.08);border-left-color:var(--accent);}
  nav a .icon{font-size:18px;width:20px;text-align:center;}
  .sidebar-footer{padding:16px 20px;border-top:1px solid var(--border);font-size:11px;color:var(--muted);font-family:'JetBrains Mono',monospace;}
  /* Main */
  .main{margin-left:240px;flex:1;min-height:100vh;}
  .topbar{background:var(--surface);border-bottom:1px solid var(--border);padding:16px 32px;display:flex;align-items:center;justify-content:space-between;}
  .topbar h2{font-size:22px;font-weight:700;letter-spacing:-0.5px;}
  .badge{background:var(--accent);color:#fff;font-size:11px;padding:3px 10px;border-radius:20px;font-weight:600;}
  .content{padding:32px;}
  /* Stats */
  .stats-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:20px;margin-bottom:32px;}
  .stat-card{background:var(--card);border:1px solid var(--border);border-radius:16px;padding:24px;position:relative;overflow:hidden;}
  .stat-card::before{content:'';position:absolute;top:-20px;right:-20px;width:80px;height:80px;border-radius:50%;opacity:.12;}
  .stat-card.purple::before{background:var(--accent);}
  .stat-card.teal::before{background:var(--accent2);}
  .stat-card.red::before{background:var(--accent3);}
  .stat-icon{font-size:28px;margin-bottom:12px;}
  .stat-value{font-size:32px;font-weight:800;font-family:'JetBrains Mono',monospace;letter-spacing:-1px;}
  .stat-value.purple{color:var(--accent);}
  .stat-value.teal{color:var(--accent2);}
  .stat-value.red{color:var(--accent3);}
  .stat-label{font-size:12px;color:var(--muted);margin-top:4px;font-weight:500;text-transform:uppercase;letter-spacing:.5px;}
  /* Table */
  .section-title{font-size:16px;font-weight:700;margin-bottom:16px;display:flex;align-items:center;gap:8px;}
  .section-title::after{content:'';flex:1;height:1px;background:var(--border);}
  .table-wrap{background:var(--card);border:1px solid var(--border);border-radius:16px;overflow:hidden;}
  table{width:100%;border-collapse:collapse;}
  thead{background:rgba(108,99,255,.06);}
  th{padding:14px 20px;text-align:left;font-size:11px;font-weight:600;color:var(--muted);text-transform:uppercase;letter-spacing:.5px;}
  td{padding:14px 20px;border-top:1px solid var(--border);font-size:14px;}
  tr:hover td{background:rgba(255,255,255,.02);}
  .pill{display:inline-flex;align-items:center;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600;}
  .pill.green{background:rgba(16,185,129,.12);color:var(--success);}
  .pill.orange{background:rgba(245,158,11,.12);color:var(--warning);}
  .pill.purple{background:rgba(108,99,255,.12);color:var(--accent);}
  .price{font-family:'JetBrains Mono',monospace;font-weight:600;color:var(--accent2);}
  .btn{display:inline-flex;align-items:center;gap:6px;padding:8px 18px;border-radius:8px;font-size:13px;font-weight:600;text-decoration:none;border:none;cursor:pointer;transition:all .2s;font-family:'Sora',sans-serif;}
  .btn-primary{background:var(--accent);color:#fff;}
  .btn-primary:hover{background:#5a52e0;transform:translateY(-1px);}
  .btn-danger{background:rgba(255,101,132,.12);color:var(--accent3);}
  .btn-danger:hover{background:rgba(255,101,132,.2);}
  .btn-sm{padding:5px 12px;font-size:12px;}
  .empty{text-align:center;padding:40px;color:var(--muted);}
  @media(max-width:768px){.sidebar{display:none;}.main{margin-left:0;}.stats-grid{grid-template-columns:1fr;}}
</style>
</head>
<body>

<aside class="sidebar">
  <div class="logo">
    <h1>⚡ ShopMS</h1>
    <p>Management System</p>
  </div>
  <nav>
    <a href="${pageContext.request.contextPath}/" class="active"><span class="icon">📊</span> Dashboard</a>
    <a href="${pageContext.request.contextPath}/products"><span class="icon">📦</span> Products</a>
    <a href="${pageContext.request.contextPath}/products/add"><span class="icon">➕</span> Add Product</a>
    <a href="${pageContext.request.contextPath}/categories"><span class="icon">🗂️</span> Categories</a>
  </nav>
  <div class="sidebar-footer">v1.0 · Spring + Hibernate</div>
</aside>

<main class="main">
  <div class="topbar">
    <h2>Dashboard <span style="color:var(--muted);font-weight:400;font-size:16px;">/ Overview</span></h2>
    <span class="badge">● LIVE</span>
  </div>
  <div class="content">

    <div class="stats-grid">
      <div class="stat-card purple">
        <div class="stat-icon">📦</div>
        <div class="stat-value purple">${totalProducts}</div>
        <div class="stat-label">Total Products</div>
      </div>
      <div class="stat-card teal">
        <div class="stat-icon">🗂️</div>
        <div class="stat-value teal">${totalCategories}</div>
        <div class="stat-label">Categories</div>
      </div>
      <div class="stat-card red">
        <div class="stat-icon">💰</div>
        <div class="stat-value red">₹<fmt:formatNumber value="${inventoryValue}" maxFractionDigits="0"/></div>
        <div class="stat-label">Inventory Value</div>
      </div>
    </div>

    <div class="section-title">Recent Products</div>
    <div class="table-wrap">
      <table>
        <thead>
          <tr>
            <th>#</th><th>Product Name</th><th>Category</th><th>Price</th><th>Stock</th><th>Action</th>
          </tr>
        </thead>
        <tbody>
          <c:if test="${empty recentProducts}">
            <tr><td colspan="6" class="empty">No products yet. <a href="${pageContext.request.contextPath}/products/add" style="color:var(--accent)">Add one →</a></td></tr>
          </c:if>
          <c:forEach var="p" items="${recentProducts}" varStatus="st">
          <tr>
            <td style="color:var(--muted);font-family:'JetBrains Mono',monospace">${st.index+1}</td>
            <td><strong>${p.name}</strong></td>
            <td><c:if test="${p.category != null}"><span class="pill purple">${p.category.name}</span></c:if></td>
            <td class="price">₹<fmt:formatNumber value="${p.price}" maxFractionDigits="2"/></td>
            <td>
              <c:choose>
                <c:when test="${p.quantity > 20}"><span class="pill green">${p.quantity} in stock</span></c:when>
                <c:otherwise><span class="pill orange">${p.quantity} low</span></c:otherwise>
              </c:choose>
            </td>
            <td><a href="${pageContext.request.contextPath}/products/edit/${p.id}" class="btn btn-sm" style="background:rgba(108,99,255,.12);color:var(--accent)">Edit</a></td>
          </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>

    <div style="margin-top:24px;display:flex;gap:12px;">
      <a href="${pageContext.request.contextPath}/products/add" class="btn btn-primary">➕ Add New Product</a>
      <a href="${pageContext.request.contextPath}/products" class="btn" style="background:var(--card);border:1px solid var(--border);">View All Products →</a>
    </div>

  </div>
</main>
</body>
</html>
