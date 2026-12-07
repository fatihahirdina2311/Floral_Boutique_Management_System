<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%--
  header.jsp  –  top bar shared by every page (logo, logged-in user, log out).
  Reads "fullName" and "role" from the session (set these in your login servlet).
  If they are missing, it falls back to the sample values below.
--%>
<%
  String ctx = request.getContextPath();

  Object n = session.getAttribute("fullName");
  Object r = session.getAttribute("role");
  String fullName = (n != null) ? n.toString() : "Rafhanah Batrisyia";
  String role     = (r != null) ? r.toString() : "Staff";

  // escape so a name with < or & cannot break the page
  fullName = fullName.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
  role     = role.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;");

  String initial = fullName.isEmpty() ? "?" : fullName.substring(0, 1).toUpperCase();
%>
<header class="topbar">
  <a class="brand" href="<%= ctx %>/staffDashboard.jsp" aria-label="Floral Boutique home">
    <span class="brand-mark" aria-hidden="true">
      <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><path d="M12 12c-2-3-2-6 0-9 2 3 2 6 0 9z"/><path d="M12 12c3-2 6-2 9 0-3 2-6 2-9 0z"/><path d="M12 12c2 3 2 6 0 9-2-3-2-6 0-9z"/><path d="M12 12c-3 2-6 2-9 0 3-2 6-2 9 0z"/></svg>
    </span>
    <span>
      <span class="brand-name">Floral Boutique</span><br>
      <span class="brand-sub">Inventory Management System</span>
    </span>
  </a>

  <div class="topbar-right">
    <div class="user">
      <span class="avatar" aria-hidden="true"><%= initial %></span>
      <div>
        <div class="user-name"><%= fullName %></div>
        <div class="user-role"><%= role %></div>
      </div>
    </div>
    <a class="btn-logout" href="<%= ctx %>/LogoutServlet">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><path d="M16 17l5-5-5-5"/><path d="M21 12H9"/></svg>
      Log Out
    </a>
  </div>
</header>
