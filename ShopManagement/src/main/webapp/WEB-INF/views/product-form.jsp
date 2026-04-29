<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ShopMS – ${product.id == null ? 'Add' : 'Edit'} Product</title>
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;600;700;800&family=JetBrains+Mono:wght@400;600&display=swap" rel="stylesheet">
<style>
  :root{--bg:#0d0f14;--surface:#161920;--card:#1c1f2a;--border:#272b38;--accent:#6c63ff;--accent2:#00d4aa;--accent3:#ff6584;--text:#e8eaf0;--muted:#6b7280;}
  *{margin:0;padding:0;box-sizing:border-box;}
  body{background:var(--bg);color:var(--text);font-family:'Sora',sans-serif;min-height:100vh;display:flex;}
  .sidebar{width:240px;background:var(--surface);border-right:1px solid var(--border);display:flex;flex-direction:column;position:fixed;height:100vh;z-index:10;}
  .logo{padding:24px 20px;border-bottom:1px solid var(--border);}
  .logo h1{font-size:20px;font-weight:800;background:linear-gradient(135deg,var(--accent),var(--accent2));-webkit-background-clip:text;-webkit-text-fill-color:transparent;}
  .logo p{font-size:11px;color:var(--muted);margin-top:2px;font-family:'JetBrains Mono',monospace;}
  nav{flex:1;padding:16px 0;}
  nav a{display:flex;align-items:center;gap:12px;padding:12px 20px;color:var(--muted);text-decoration:none;font-size:14px;font-weight:500;transition:all .2s;border-left:3px solid transparent;}
  nav a:hover,nav a.active{color:var(--text);background:rgba(108,99,255,.08);border-left-color:var(--accent);}
  nav a .icon{font-size:18px;width:20px;text-align:center;}
  .sidebar-footer{padding:16px 20px;border-top:1px solid var(--border);font-size:11px;color:var(--muted);font-family:'JetBrains Mono',monospace;}
  .main{margin-left:240px;flex:1;}
  .topbar{background:var(--surface);border-bottom:1px solid var(--border);padding:16px 32px;display:flex;align-items:center;justify-content:space-between;}
  .topbar h2{font-size:22px;font-weight:700;}
  .content{padding:32px;max-width:700px;}
  .form-card{background:var(--card);border:1px solid var(--border);border-radius:20px;padding:32px;}
  .form-header{margin-bottom:28px;padding-bottom:20px;border-bottom:1px solid var(--border);}
  .form-header h3{font-size:18px;font-weight:700;}
  .form-header p{font-size:13px;color:var(--muted);margin-top:4px;}
  .form-grid{display:grid;grid-template-columns:1fr 1fr;gap:20px;}
  .form-group{display:flex;flex-direction:column;gap:6px;}
  .form-group.full{grid-column:1/-1;}
  label{font-size:12px;font-weight:600;color:var(--muted);text-transform:uppercase;letter-spacing:.5px;}
  input,select,textarea{background:var(--surface);border:1px solid var(--border);border-radius:10px;padding:11px 14px;color:var(--text);font-size:14px;font-family:'Sora',sans-serif;outline:none;transition:border .2s;width:100%;}
  input:focus,select:focus,textarea:focus{border-color:var(--accent);box-shadow:0 0 0 3px rgba(108,99,255,.1);}
  textarea{resize:vertical;min-height:80px;}
  select option{background:var(--surface);}
  .form-actions{margin-top:28px;display:flex;gap:12px;padding-top:20px;border-top:1px solid var(--border);}
  .btn{display:inline-flex;align-items:center;gap:8px;padding:11px 24px;border-radius:10px;font-size:14px;font-weight:600;text-decoration:none;border:none;cursor:pointer;transition:all .2s;font-family:'Sora',sans-serif;}
  .btn-primary{background:var(--accent);color:#fff;}
  .btn-primary:hover{background:#5a52e0;transform:translateY(-1px);}
  .btn-secondary{background:var(--surface);color:var(--text);border:1px solid var(--border);}
  .btn-secondary:hover{border-color:var(--accent);}
  .required{color:var(--accent3);}
  .hint{font-size:11px;color:var(--muted);margin-top:2px;}
</style>
</head>
<body>

<aside class="sidebar">
  <div class="logo"><h1>⚡ ShopMS</h1><p>Management System</p></div>
  <nav>
    <a href="${pageContext.request.contextPath}/"><span class="icon">📊</span> Dashboard</a>
    <a href="${pageContext.request.contextPath}/products"><span class="icon">📦</span> Products</a>
    <a href="${pageContext.request.contextPath}/products/add" class="active"><span class="icon">➕</span> Add Product</a>
    <a href="${pageContext.request.contextPath}/categories"><span class="icon">🗂️</span> Categories</a>
  </nav>
  <div class="sidebar-footer">v1.0 · Spring + Hibernate</div>
</aside>

<main class="main">
  <div class="topbar">
    <h2>${product.id == null ? '➕ Add Product' : '✏️ Edit Product'}
      <span style="color:var(--muted);font-weight:400;font-size:16px;">/ ${product.id == null ? 'New Item' : product.name}</span>
    </h2>
  </div>
  <div class="content">
    <div class="form-card">
      <div class="form-header">
        <h3>${product.id == null ? 'Create New Product' : 'Update Product Details'}</h3>
        <p>${product.id == null ? 'Fill in the details below to add a new product to your inventory.' : 'Modify the fields below to update this product.'}</p>
      </div>

      <form:form action="${pageContext.request.contextPath}/products/save" method="post" modelAttribute="product">
        <form:hidden path="id"/>
        <div class="form-grid">

          <div class="form-group full">
            <label>Product Name <span class="required">*</span></label>
            <form:input path="name" placeholder="e.g. Wireless Mouse" required="true"/>
          </div>

          <div class="form-group full">
            <label>Description</label>
            <form:textarea path="description" placeholder="Brief product description..."/>
          </div>

          <div class="form-group">
            <label>Price (₹) <span class="required">*</span></label>
            <form:input path="price" type="number" step="0.01" min="0" placeholder="0.00" required="true"/>
            <span class="hint">Enter price in Indian Rupees</span>
          </div>

          <div class="form-group">
            <label>Quantity <span class="required">*</span></label>
            <form:input path="quantity" type="number" min="0" placeholder="0" required="true"/>
            <span class="hint">Available stock units</span>
          </div>

          <div class="form-group full">
            <label>Category <span class="required">*</span></label>
            <select name="categoryId" required>
              <option value="">— Select a category —</option>
              <c:forEach var="cat" items="${categories}">
                <option value="${cat.id}"
                  <c:if test="${product.category != null && product.category.id == cat.id}">selected</c:if>>
                  ${cat.name}
                </option>
              </c:forEach>
            </select>
          </div>

        </div>

        <div class="form-actions">
          <button type="submit" class="btn btn-primary">
            ${product.id == null ? '✅ Save Product' : '💾 Update Product'}
          </button>
          <a href="${pageContext.request.contextPath}/products" class="btn btn-secondary">✖ Cancel</a>
        </div>
      </form:form>
    </div>
  </div>
</main>
</body>
</html>
