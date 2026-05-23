<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
  <head>
    <title>FinTrack - Budget Report</title>
  </head>
  <body>
    <h1>Budget Report</h1>

    <h2>Summary</h2>
    <table border="1">
        <tr>
            <th>Total Income (&euro;)</th>
            <td><fmt:formatNumber value="${budgetResult.totalIncome}" type="number" minFractionDigits="2" maxFractionDigits="2" groupingUsed="false"/></td>
        </tr>
        <tr>
            <th>Total Expenses (&euro;)</th>
            <td><fmt:formatNumber value="${budgetResult.totalExpenses}" type="number" minFractionDigits="2" maxFractionDigits="2" groupingUsed="false"/></td>
        </tr>
        <tr>
            <th>Net Balance (&euro;)</th>
            <td><fmt:formatNumber value="${budgetResult.netBalance}" type="number" minFractionDigits="2" maxFractionDigits="2" groupingUsed="false"/></td>
        </tr>
    </table>

    <h2>Income by Category</h2>
    <table border="1">
        <thead><tr><th>Category</th><th>Amount (&euro;)</th></tr></thead>
        <tbody>
            <c:forEach var="entry" items="${budgetResult.incomeByCategory}">
                <tr>
                    <td><c:out value="${entry.key}"/></td>
                    <td><fmt:formatNumber value="${entry.value}" type="number" minFractionDigits="2" maxFractionDigits="2" groupingUsed="false"/></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <h2>Expenses by Category</h2>
    <table border="1">
        <thead><tr><th>Category</th><th>Amount (&euro;)</th></tr></thead>
        <tbody>
            <c:forEach var="entry" items="${budgetResult.expensesByCategory}">
                <tr>
                    <td><c:out value="${entry.key}"/></td>
                    <td><fmt:formatNumber value="${entry.value}" type="number" minFractionDigits="2" maxFractionDigits="2" groupingUsed="false"/></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <br>
    <a href="${pageContext.request.contextPath}/guest/report">Back to Calculator</a>
  </body>
</html>
