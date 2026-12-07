<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%--
  customerOrder.jsp
  Summary numbers can come from request attributes set by your servlet:
    allOrders, preparingOrders, readyOrders
  The table rows below are sample data. Replace them with a loop over your
  order list. Keep the data-status attribute ("preparing" or "ready") on each
  row so the filter buttons keep working.
--%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Customer Orders | Floral Boutique</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
<div class="app">

  <jsp:include page="header.jsp" />

  <div class="shell">
    <jsp:include page="sidebar.jsp">
      <jsp:param name="active" value="orders" />
    </jsp:include>

    <main class="main">
      <h1 class="page-title">Customer Orders</h1>
      <p class="page-sub">Find an order, check its status, or open the details.</p>

      <section class="stats" aria-label="Order summary">
        <div class="stat">
          <div>
            <div class="stat-num">${empty allOrders ? 48 : allOrders}</div>
            <div class="stat-label">All orders</div>
          </div>
          <span class="stat-icon" aria-hidden="true">
            <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"><rect x="5" y="3" width="14" height="18" rx="2"/><path d="M9 8h6M9 12h6M9 16h3"/></svg>
          </span>
        </div>

        <div class="stat amber">
          <div>
            <div class="stat-num">${empty preparingOrders ? 3 : preparingOrders}</div>
            <div class="stat-label">Preparing</div>
          </div>
          <span class="stat-icon" aria-hidden="true">
            <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></svg>
          </span>
        </div>

        <div class="stat rose">
          <div>
            <div class="stat-num">${empty readyOrders ? 2 : readyOrders}</div>
            <div class="stat-label">Ready to pick up</div>
          </div>
          <span class="stat-icon" aria-hidden="true">
            <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"><path d="M5 8h14l-1 12H6L5 8z"/><path d="M9 8a3 3 0 0 1 6 0"/></svg>
          </span>
        </div>
      </section>

      <!-- Search -->
      <form class="toolbar" id="searchForm" role="search" onsubmit="return false;">
        <label class="search">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="M20 20l-3.5-3.5"/></svg>
          <input type="search" id="searchBox" placeholder="Search by order ID or customer name" aria-label="Search orders" autocomplete="off">
        </label>
        <button class="btn" type="submit">Search</button>
      </form>

      <!-- Filters -->
      <div class="chips" role="group" aria-label="Filter by status">
        <button type="button" class="chip" data-filter="all" aria-pressed="true">All orders</button>
        <button type="button" class="chip" data-filter="preparing" aria-pressed="false">Preparing</button>
        <button type="button" class="chip" data-filter="ready" aria-pressed="false">Ready to pick up</button>
      </div>

      <!-- Orders table -->
      <div class="table-wrap">
        <table>
          <thead>
            <tr>
              <th scope="col">Order ID</th>
              <th scope="col">Customer</th>
              <th scope="col">Status</th>
              <th scope="col">Action</th>
            </tr>
          </thead>
          <tbody id="orderRows">
            <tr data-status="preparing">
              <td>ORD001</td>
              <td>Aina</td>
              <td><span class="badge preparing">Preparing</span></td>
              <td><a class="btn-view" href="${pageContext.request.contextPath}/viewOrder?orderId=ORD001">View</a></td>
            </tr>
            <tr data-status="preparing">
              <td>ORD002</td>
              <td>Sarah</td>
              <td><span class="badge preparing">Preparing</span></td>
              <td><a class="btn-view" href="${pageContext.request.contextPath}/viewOrder?orderId=ORD002">View</a></td>
            </tr>
            <tr data-status="ready">
              <td>ORD003</td>
              <td>Amira</td>
              <td><span class="badge ready">Ready to pick up</span></td>
              <td><a class="btn-view" href="${pageContext.request.contextPath}/viewOrder?orderId=ORD003">View</a></td>
            </tr>
          </tbody>
        </table>
        <p class="empty" id="emptyMsg" hidden>No orders match your search. Try a different name or clear the filter.</p>
      </div>
    </main>
  </div>

</div>

<script>
  // Filters the rows already on the page (no reload needed).
  (function () {
    var rows = document.querySelectorAll("#orderRows tr");
    var chips = document.querySelectorAll(".chip");
    var box = document.getElementById("searchBox");
    var emptyMsg = document.getElementById("emptyMsg");
    var status = "all";

    function apply() {
      var q = box.value.trim().toLowerCase();
      var shown = 0;
      rows.forEach(function (row) {
        var okStatus = status === "all" || row.dataset.status === status;
        var okText = row.textContent.toLowerCase().indexOf(q) !== -1;
        row.hidden = !(okStatus && okText);
        if (!row.hidden) shown++;
      });
      emptyMsg.hidden = shown !== 0;
    }

    chips.forEach(function (chip) {
      chip.addEventListener("click", function () {
        status = chip.dataset.filter;
        chips.forEach(function (c) { c.setAttribute("aria-pressed", c === chip ? "true" : "false"); });
        apply();
      });
    });

    box.addEventListener("input", apply);
    document.getElementById("searchForm").addEventListener("submit", apply);
  })();
</script>
</body>
</html>
