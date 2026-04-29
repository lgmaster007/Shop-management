# ⚡ ShopManagement — Spring MVC + Hibernate

A 4-page Shop Management System built with:
- **Spring MVC 5** (controllers, views)
- **Hibernate 5** (ORM, H2 in-memory database)
- **Maven** (build & embedded Tomcat)
- **JSP + JSTL** (views)

---

## 📁 Project Structure

```
ShopManagement/
├── pom.xml
├── src/main/
│   ├── java/com/shop/
│   │   ├── controller/       DashboardController, ProductController, CategoryController
│   │   ├── model/            Product.java, Category.java
│   │   ├── dao/              ProductDAO, CategoryDAO (+ Impl)
│   │   └── service/          ProductService, CategoryService, DataInitializer
│   └── webapp/
│       ├── index.jsp
│       └── WEB-INF/
│           ├── web.xml
│           ├── spring-mvc.xml
│           └── views/
│               ├── dashboard.jsp
│               ├── product-list.jsp
│               ├── product-form.jsp
│               └── category-list.jsp
└── .vscode/
    ├── settings.json
    ├── launch.json
    └── tasks.json
```

---

## ✅ Prerequisites

| Tool        | Version  | Download |
|-------------|----------|----------|
| Java JDK    | 11+      | https://adoptium.net |
| Maven       | 3.6+     | https://maven.apache.org/download.cgi |
| VS Code     | Latest   | https://code.visualstudio.com |

**Check your versions:**
```bash
java -version
mvn -version
```

---

## 🚀 Steps to Run in VS Code

### Step 1 — Install VS Code Extensions

Open VS Code → Extensions (Ctrl+Shift+X) and install:

1. **Extension Pack for Java** — by Microsoft  
   (includes Language Support for Java, Debugger, Maven, etc.)
2. **Maven for Java** — by Microsoft (usually included above)

---

### Step 2 — Open the Project

```
File → Open Folder → Select the "ShopManagement" folder
```

Wait for VS Code to index the Java project (bottom status bar will show progress).

---

### Step 3 — Run the Application

**Option A — Using Terminal (Recommended):**

```bash
# Open terminal in VS Code: Ctrl + ` (backtick)
cd ShopManagement
mvn tomcat7:run
```

**Option B — Using Tasks:**

```
Terminal → Run Task → mvn-tomcat-run
```

**Option C — Maven sidebar:**

```
View → Open View → Maven
Expand ShopManagement → Plugins → tomcat7 → tomcat7:run
Double-click to run
```

---

### Step 4 — Open in Browser

Once you see:
```
INFO: Starting ProtocolHandler ["http-bio-8080"]
```

Open your browser and go to:

```
http://localhost:8080/
```

---

## 📄 Pages

| Page | URL | Description |
|------|-----|-------------|
| 🏠 Dashboard | `http://localhost:8080/` | Stats overview + recent products |
| 📦 Product List | `http://localhost:8080/products` | All products with search, edit, delete |
| ➕ Add Product | `http://localhost:8080/products/add` | Add/Edit product form |
| 🗂️ Categories | `http://localhost:8080/categories` | Category management |

---

## 💾 Database

Uses **H2 in-memory database** — no installation needed!  
- Auto-creates tables on startup via Hibernate (`hbm2ddl.auto=update`)
- Seeds 3 categories and 6 sample products automatically
- Data resets when server stops (in-memory)

---

## 🛑 Stop the Server

Press `Ctrl + C` in the terminal.

---

## ❓ Troubleshooting

| Problem | Fix |
|---------|-----|
| `mvn` not found | Add Maven to PATH, or use full path |
| Port 8080 in use | Change `<port>8080</port>` in pom.xml |
| Java version error | Set `JAVA_HOME` to JDK 11+ |
| Build fails first time | Maven downloads dependencies (~50MB), wait and retry |
