<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%--
  sidebar.jsp  –  the ONLY place the staff sidebar is written.

  Include it in any page like this:
    <jsp:include page="includes/sidebar.jsp">
      <jsp:param name="active" value="dashboard" />
    </jsp:include>

  Allowed values for "active": dashboard | orders | stock | defect
  The matching menu item is highlighted automatically.
  To add or rename a menu item, edit it here once and every page updates.
--%>
<% String ctx = request.getContextPath(); %>
<nav class="sidebar" aria-label="Main menu">
  <ul>
    <li>
      <a class="nav-link ${param.active == 'dashboard' ? 'active' : ''}"
         href="<%= ctx %>/staffDashboard.jsp"
         ${param.active == 'dashboard' ? 'aria-current="page"' : ''}>
        <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 11l9-8 9 8"/><path d="M5 10v10h5v-6h4v6h5V10"/></svg>
        Dashboard
      </a>
    </li>
    <li>
      <a class="nav-link ${param.active == 'orders' ? 'active' : ''}"
         href="<%= ctx %>/customerOrder.jsp"
         ${param.active == 'orders' ? 'aria-current="page"' : ''}>
        <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M2 3h3l2.4 12.2a1 1 0 0 0 1 .8h9.2a1 1 0 0 0 1-.8L20 7H6"/><circle cx="9" cy="20" r="1.4"/><circle cx="17" cy="20" r="1.4"/></svg>
        Customer Order
      </a>
    </li>
    <li>
      <a class="nav-link ${param.active == 'stock' ? 'active' : ''}"
         href="<%= ctx %>/stock.jsp"
         ${param.active == 'stock' ? 'aria-current="page"' : ''}>
        <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M21 8l-9-5-9 5 9 5 9-5z"/><path d="M3 8v8l9 5 9-5V8"/><path d="M12 13v8"/></svg>
        Stock
      </a>
    </li>
    <li>
      <a class="nav-link ${param.active == 'defect' ? 'active' : ''}"
         href="<%= ctx %>/productDefect.jsp"
         ${param.active == 'defect' ? 'aria-current="page"' : ''}>
        <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M21 12V8l-9-5-9 5v8l9 5 3-1.7"/><path d="M3 8l9 5 9-5"/><circle cx="18" cy="18" r="4"/><path d="M18 16.5v2M18 20h.01"/></svg>
        Product Defect
      </a>
    </li>
  </ul>
</nav>
