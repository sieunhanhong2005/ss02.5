<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<header style="background: #f4f4f4; padding: 10px; margin-bottom: 20px;">
    <nav>
        <a href="<c:url value='/employees'/>">Danh sách nhân viên</a> |
        <c:if test="${sessionScope.role == 'hr_manager'}">
            <strong>[Khu vực Quản lý]</strong> |
        </c:if>
        Xin chào, <strong><c:out value="${sessionScope.loggedUser}"/></strong> 
        (<c:out value="${sessionScope.role}"/>) |
        <a href="<c:url value='/logout'/>">Đăng xuất</a>
    </nav>
</header>