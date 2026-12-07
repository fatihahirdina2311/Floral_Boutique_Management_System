<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%--
  staffDashboard.jsp
  The numbers below come from request attributes your StaffDashboard servlet can set:
    request.setAttribute("totalProducts", 48);
    request.setAttribute("lowStockItems", 10);
    request.setAttribute("totalSuppliers", 15);
  If the servlet has not set them yet, the sample values (48 / 10 / 15) are shown.
--%>
<%
  // Sample category data – replace with data from your servlet / database.
  String[] catNames = {"Artificial Flowers", "Flower Wrapping", "Ribbons", "Other Materials"};
  int[]    catUnits = {450, 300, 250, 250};

  int totalUnits = 0;
  for (int u : catUnits) totalUnits += u;
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Staff Dashboard | Floral Boutique</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
<div class="app">

  <jsp:include page="header.jsp" />

  <div class="shell">
    <jsp:include page="sidebar.jsp">
      <jsp:param name="active" value="dashboard" />
    </jsp:include>

    <main class="main">
      <h1 class="page-title">Staff Dashboard</h1>
      <p class="page-sub">A quick look at your stock today.</p>

      <section class="stats" aria-label="Summary">
        <a class="stat" href="${pageContext.request.contextPath}/stock.jsp">
          <div>
            <div class="stat-num">${empty totalProducts ? 48 : totalProducts}</div>
            <div class="stat-label">Total products</div>
          </div>
          <span class="stat-icon" aria-hidden="true">
            <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"><path d="M21 8l-9-5-9 5 9 5 9-5z"/><path d="M3 8v8l9 5 9-5V8"/><path d="M12 13v8"/></svg>
          </span>
        </a>

        <a class="stat amber" href="${pageContext.request.contextPath}/stock.jsp?filter=low">
          <div>
            <div class="stat-num">${empty lowStockItems ? 10 : lowStockItems}</div>
            <div class="stat-label">Low stock items</div>
          </div>
          <span class="stat-icon" aria-hidden="true">
            <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"><path d="M10.3 3.9L1.8 18a2 2 0 0 0 1.7 3h17a2 2 0 0 0 1.7-3L13.7 3.9a2 2 0 0 0-3.4 0z"/><path d="M12 9v4M12 17h.01"/></svg>
          </span>
        </a>

        <div class="stat rose">
          <div>
            <div class="stat-num">${empty totalSuppliers ? 15 : totalSuppliers}</div>
            <div class="stat-label">Total suppliers</div>
          </div>
          <span class="stat-icon" aria-hidden="true">
            <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"><path d="M1 6h13v10H1z"/><path d="M14 9h4l3 3v4h-7"/><circle cx="5.5" cy="18" r="1.8"/><circle cx="17.5" cy="18" r="1.8"/></svg>
          </span>
        </div>
      </section>

      <section class="panel" aria-labelledby="inv-title">
        <h2 id="inv-title">Inventory by category</h2>

        <% for (int i = 0; i < catNames.length; i++) {
             int pct = Math.round(catUnits[i] * 100f / totalUnits); %>
          <div class="bar-row">
            <span class="bar-name"><%= catNames[i] %></span>
            <div class="bar-track" role="progressbar"
                 aria-valuenow="<%= pct %>" aria-valuemin="0" aria-valuemax="100"
                 aria-label="<%= catNames[i] %>">
              <div class="bar-fill" style="width: <%= pct %>%;"><%= pct %>%</div>
            </div>
            <span class="bar-units"><%= catUnits[i] %> units</span>
          </div>
        <% } %>
      </section>
    </main>
  </div>

</div>
</body>
</html>
