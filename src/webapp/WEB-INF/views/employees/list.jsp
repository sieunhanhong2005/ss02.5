<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<html>
<head><title>Portal Nhân sự</title></head>
<body>
    <%@ include file="../common/header.jsp" %>
    
    <h2>Danh sách nhân viên</h2>
    <table border="1" style="width:100%; border-collapse: collapse;">
        <tr>
            <th>STT</th><th>Mã</th><th>Họ tên</th><th>Phòng ban</th><th>Lương</th><th>Ngày vào</th><th>Trạng thái</th><th>Thao tác</th>
        </tr>
        <c:forEach var="emp" items="${employeeList}" varStatus="status">
            <tr>
                <td>${status.count}</td>
                <td><c:out value="${emp.code}"/></td>
                <td><c:out value="${emp.fullName}"/></td>
                <td><c:out value="${emp.department}"/></td>
                <td><fmt:formatNumber value="${emp.salary}" type="currency" currencySymbol="VNĐ"/></td>
                <td><fmt:parseDate value="${emp.joinDate}" pattern="yyyy-MM-dd" var="pDate"/>
                    <fmt:formatDate value="${pDate}" pattern="dd/MM/yyyy"/></td>
                <td>
                    <c:choose>
                        <c:when test="${emp.status == 'Đang làm'}"><span style="color:green">●</span></c:when>
                        <c:when test="${emp.status == 'Nghỉ phép'}"><span style="color:orange">●</span></c:when>
                        <c:otherwise><span style="color:blue">●</span></c:otherwise>
                    </c:choose>
                    <c:out value="${emp.status}"/>
                </td>
                <td><a href="<c:url value='/employees/${emp.code}'/>">Xem chi tiết</a></td>
            </tr>
        </c:forEach>
    </table>
    
    <p><strong>Tổng lương phòng Kỹ thuật: </strong>
       <fmt:formatNumber value="${totalTechSalary}" type="currency" currencySymbol="VNĐ"/></p>

    <%@ include file="../common/footer.jsp" %>
</body>
</html>