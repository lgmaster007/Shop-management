<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ShopMS – Product List</title>
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;600;700;800&family=JetBrains+Mono:wght@400;600&display=swap" rel="stylesheet">
<style>
  :root{--bg:#0d0f14;--surface:#161920;--card:#1c1f2a;--border:#272b38;--accent:#6c63ff;--accent2:#00d4aa;--accent3:#ff6584;--text:#e8eaf0;--muted:#6b7280;--success:#10b981;--warning:#f59e0b;}
  *{margin:0;padding:0;box-sizing:border-box;}
  body{background:var(--bg);color:var(--text);font-family:'Sora',sans-serif;min-height:100vh;display:flex;}
  .sidebar{width:240px;background:var(--surface);border-right:1px solid var(--border);display:flex;flex-direction:column;padding:0;position:fixed;height:100vh;z-index:10;}
  .logo{padding:24px 20px;border-bottom:1px solid var(--border);}
  .logo h1{font-size:20px;font-weight:800;background:linear-gradient(135deg,var(--accent),var(--accent2));-webkit-background-clip:text;-webkit-text-fill-color:transparent;}
  .logo p{font-size:11px;color:var(--muted);margin-top:2px;font-family:'JetBrains Mono',monospace;}
  nav{flex:1;padding:16px 0;}
  nav a{display:flex;align-items:center;gap:12px;padding:12px 20px;color:var(--muted);text-decoration:none;font-size:14px;font-weight:500;transition:all .2s;border-left:3px solid transparent;}
  nav a:hover,nav a.active{color:var(--text);background:rgba(108,99,255,.08);border-left-color:var(--accent);}
  nav a .icon{font-size:18px;width:20px;text-align:center;}
  .sidebar-footer{padding:16px 20px;border-top:1px solid var(--border);font-size:11px;color:var(--muted);font-family:'JetBrains Mono',monospace;}
  .main{margin-left:240px;flex:1;min-height:100vh;}
  .topbar{background:var(--surface);border-bottom:1px solid var(--border);padding:16px 32px;display:flex;align-items:center;justify-content:space-between;}
  .topbar h2{font-size:22px;font-weight:700;letter-spacing:-0.5px;}
  .content{padding:32px;}
  .table-wrap{background:var(--card);border:1px solid var(--border);border-radius:16px;overflow:hidden;}
  table{width:100%;border-collapse:collapse;}
  thead{background:rgba(108,99,255,.06);}
  th{padding:14px 20px;text-align:left;font-size:11px;font-weight:600;color:var(--muted);text-transform:uppercase;letter-spacing:.5px;}
  td{padding:14px 20px;border-top:1px solid var(--border);font-size:14px;vertical-align:middle;}
  tr:hover td{background:rgba(255,255,255,.02);}
  .pill{display:inline-flex;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600;}
  .pill.green{background:rgba(16,185,129,.12);color:var(--success);}
  .pill.orange{background:rgba(245,158,11,.12);color:var(--warning);}
  .pill.purple{background:rgba(108,99,255,.12);color:var(--accent);}
  .pill.red{background:rgba(255,101,132,.12);color:var(--accent3);}
  .price{font-family:'JetBrains Mono',monospace;font-weight:600;color:var(--accent2);}
  .mono{font-family:'JetBrains Mono',monospace;color:var(--muted);}
  .btn{display:inline-flex;align-items:center;gap:6px;padding:8px 18px;border-radius:8px;font-size:13px;font-weight:600;text-decoration:none;border:none;cursor:pointer;transition:all .2s;font-family:'Sora',sans-serif;}
  .btn-primary{background:var(--accent);color:#fff;}
  .btn-primary:hover{background:#5a52e0;transform:translateY(-1px);}
  .btn-edit{background:rgba(108,99,255,.12);color:var(--accent);padding:5px 12px;font-size:12px;}
  .btn-edit:hover{background:rgba(108,99,255,.22);}
  .btn-del{background:rgba(255,101,132,.12);color:var(--accent3);padding:5px 12px;font-size:12px;}
  .btn-del:hover{background:rgba(255,101,132,.22);}
  .toolbar{display:flex;justify-content:space-between;align-items:center;margin-bottom:20px;}
  .search-wrap{position:relative;}
  .search-wrap input{background:var(--card);border:1px solid var(--border);border-radius:10px;padding:9px 16px 9px 38px;color:var(--text);font-size:14px;font-family:'Sora',sans-serif;width:260px;outline:none;}
  .search-wrap input:focus{border-color:var(--accent);}
  .search-wrap::before{content:'🔍';position:absolute;left:12px;top:50%;transform:translateY(-50%);font-size:14px;}
  .count-badge{font-size:12px;color:var(--muted);font-family:'JetBrains Mono',monospace;}
  .desc-cell{max-width:200px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;color:var(--muted);font-size:13px;}
  .empty{text-align:center;padding:60px;color:var(--muted);}
  .empty p{font-size:32px;margin-bottom:8px;}
</style>
</head>
<body>

<aside class="sidebar">
  <div class="logo"><h1>⚡ ShopMS</h1><p>Management System</p></div>
  <nav>
    <a href="${pageContext.request.contextPath}/"><span class="icon">📊</span> Dashboard</a>
    <a href="${pageContext.request.contextPath}/products" class="active"><span class="icon">📦</span> Products</a>
    <a href="${pageContext.request.contextPath}/products/add"><span class="icon">➕</span> Add Product</a>
    <a href="${pageContext.request.contextPath}/categories"><span class="icon">🗂️</span> Categories</a>
  </nav>
  <div class="sidebar-footer">v1.0 · Spring + Hibernate</div>
</aside>

<main class="main">
  <div class="topbar">
    <h2>Products <span style="color:var(--muted);font-weight:400;font-size:16px;">/ All Items</span></h2>
    <a href="${pageContext.request.contextPath}/products/add" class="btn btn-primary">➕ Add Product</a>
  </div>
  <div class="content">
    <div class="toolbar">
      <div class="count-badge">${products.size()} product(s) found</div>
      <div class="search-wrap">
        <input type="text" id="searchInput" placeholder="Search products..." onkeyup="filterTable()">
      </div>
    </div>
    <div class="table-wrap">
      <table id="productTable">
        <thead>
          <tr>
            <th>#</th><th>Name</th><th>Description</th><th>Category</th><th>Price</th><th>Qty</th><th>Status</th><th>Actions</th>
          </tr>
        </thead>
        <tbody>
          <c:if test="${empty products}">
            <tr><td colspan="8" class="empty"><p>📦</p>No products found.<br><a href="${pageContext.request.contextPath}/products/add" style="color:var(--accent)">Add your first product →</a></td></tr>
          </c:if>
          <c:forEach var="p" items="${products}" varStatus="st">
          <tr>
            <td class="mono">${st.index+1}</td>
            <td><strong>${p.name}</strong></td>
            <td class="desc-cell" title="${p.description}">${p.description}</td>
            <td>
              <c:choose>
                <c:when test="${p.category != null}"><span class="pill purple">${p.category.name}</span></c:when>
                <c:otherwise><span class="pill" style="background:rgba(255,255,255,.04);color:var(--muted)">—</span></c:otherwise>
              </c:choose>
            </td>
            <td class="price">₹<fmt:formatNumber value="${p.price}" maxFractionDigits="2"/></td>
            <td class="mono">${p.quantity}</td>
            <td>
              <c:choose>
                <c:when test="${p.quantity == 0}"><span class="pill red">Out of Stock</span></c:when>
                <c:when test="${p.quantity <= 10}"><span class="pill orange">Low Stock</span></c:when>
                <c:otherwise><span class="pill green">In Stock</span></c:otherwise>
              </c:choose>
            </td>
            <td style="display:flex;gap:6px;">
              <a href="${pageContext.request.contextPath}/products/edit/${p.id}" class="btn btn-edit">✏️ Edit</a>
              <a href="${pageContext.request.contextPath}/products/delete/${p.id}" class="btn btn-del" onclick="return confirm('Delete ${p.name}?')">🗑️</a>
            </td>
          </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </div>
</main>

<script>
function filterTable() {
  const q = document.getElementById('searchInput').value.toLowerCase();
  document.querySelectorAll('#productTable tbody tr').forEach(row => {
    row.style.display = row.textContent.toLowerCase().includes(q) ? '' : 'none';
  });
}
</script>
</body>
</html>
