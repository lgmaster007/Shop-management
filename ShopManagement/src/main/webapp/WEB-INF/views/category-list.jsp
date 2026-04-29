<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ShopMS – Categories</title>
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
  .topbar{background:var(--surface);border-bottom:1px solid var(--border);padding:16px 32px;}
  .topbar h2{font-size:22px;font-weight:700;}
  .content{padding:32px;display:grid;grid-template-columns:1fr 380px;gap:24px;align-items:start;}
  /* Add form */
  .add-card{background:var(--card);border:1px solid var(--border);border-radius:20px;padding:28px;position:sticky;top:32px;}
  .add-card h3{font-size:16px;font-weight:700;margin-bottom:20px;padding-bottom:16px;border-bottom:1px solid var(--border);}
  .form-group{margin-bottom:16px;}
  label{display:block;font-size:11px;font-weight:600;color:var(--muted);text-transform:uppercase;letter-spacing:.5px;margin-bottom:6px;}
  input,textarea{background:var(--surface);border:1px solid var(--border);border-radius:10px;padding:10px 14px;color:var(--text);font-size:14px;font-family:'Sora',sans-serif;outline:none;transition:border .2s;width:100%;}
  input:focus,textarea:focus{border-color:var(--accent);box-shadow:0 0 0 3px rgba(108,99,255,.1);}
  textarea{min-height:70px;resize:vertical;}
  .btn{display:inline-flex;align-items:center;gap:6px;padding:10px 20px;border-radius:10px;font-size:13px;font-weight:600;text-decoration:none;border:none;cursor:pointer;transition:all .2s;font-family:'Sora',sans-serif;width:100%;justify-content:center;}
  .btn-primary{background:var(--accent);color:#fff;}
  .btn-primary:hover{background:#5a52e0;}
  .btn-del{background:rgba(255,101,132,.1);color:var(--accent3);padding:5px 12px;font-size:12px;width:auto;}
  .btn-del:hover{background:rgba(255,101,132,.2);}
  /* List */
  .list-section{}
  .section-title{font-size:16px;font-weight:700;margin-bottom:16px;display:flex;align-items:center;gap:8px;}
  .section-title span{font-size:12px;background:rgba(108,99,255,.12);color:var(--accent);padding:2px 10px;border-radius:20px;font-weight:600;font-family:'JetBrains Mono',monospace;}
  .cat-grid{display:grid;gap:12px;}
  .cat-card{background:var(--card);border:1px solid var(--border);border-radius:14px;padding:20px;display:flex;align-items:center;justify-content:space-between;transition:border .2s;}
  .cat-card:hover{border-color:var(--accent);}
  .cat-info{display:flex;align-items:center;gap:14px;}
  .cat-icon{width:44px;height:44px;border-radius:12px;background:rgba(108,99,255,.1);display:flex;align-items:center;justify-content:center;font-size:22px;}
  .cat-name{font-weight:700;font-size:15px;}
  .cat-desc{font-size:12px;color:var(--muted);margin-top:2px;}
  .cat-id{font-family:'JetBrains Mono',monospace;font-size:11px;color:var(--muted);}
  .empty{text-align:center;padding:40px;color:var(--muted);background:var(--card);border:1px solid var(--border);border-radius:14px;}
  @media(max-width:900px){.content{grid-template-columns:1fr;}}
</style>
</head>
<body>

<aside class="sidebar">
  <div class="logo"><h1>⚡ ShopMS</h1><p>Management System</p></div>
  <nav>
    <a href="${pageContext.request.contextPath}/"><span class="icon">📊</span> Dashboard</a>
    <a href="${pageContext.request.contextPath}/products"><span class="icon">📦</span> Products</a>
    <a href="${pageContext.request.contextPath}/products/add"><span class="icon">➕</span> Add Product</a>
    <a href="${pageContext.request.contextPath}/categories" class="active"><span class="icon">🗂️</span> Categories</a>
  </nav>
  <div class="sidebar-footer">v1.0 · Spring + Hibernate</div>
</aside>

<main class="main">
  <div class="topbar">
    <h2>Categories <span style="color:var(--muted);font-weight:400;font-size:16px;">/ Manage</span></h2>
  </div>
  <div class="content">

    <!-- Category List -->
    <div class="list-section">
      <div class="section-title">All Categories <span>${categories.size()}</span></div>
      <div class="cat-grid">
        <c:if test="${empty categories}">
          <div class="empty">No categories yet. Create your first one →</div>
        </c:if>
        <c:forEach var="cat" items="${categories}">
        <div class="cat-card">
          <div class="cat-info">
            <div class="cat-icon">🗂️</div>
            <div>
              <div class="cat-name">${cat.name}</div>
              <div class="cat-desc">${empty cat.description ? 'No description' : cat.description}</div>
              <div class="cat-id">ID: ${cat.id}</div>
            </div>
          </div>
          <a href="${pageContext.request.contextPath}/categories/delete/${cat.id}"
             class="btn btn-del"
             onclick="return confirm('Delete category: ${cat.name}?')">🗑️ Delete</a>
        </div>
        </c:forEach>
      </div>
    </div>

    <!-- Add Category Form -->
    <div class="add-card">
      <h3>➕ Add New Category</h3>
      <form:form action="${pageContext.request.contextPath}/categories/save" method="post" modelAttribute="newCategory">
        <form:hidden path="id"/>
        <div class="form-group">
          <label>Category Name *</label>
          <form:input path="name" placeholder="e.g. Electronics" required="true"/>
        </div>
        <div class="form-group">
          <label>Description</label>
          <form:textarea path="description" placeholder="Short description..."/>
        </div>
        <button type="submit" class="btn btn-primary">✅ Create Category</button>
      </form:form>
    </div>

  </div>
</main>
</body>
</html>
