<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
  <head>
    <title>FinTrack - Compound Report</title>
  </head>
  <body>
    <h1>Compound Report</h1>

    <p>Number of years: ${fn:length(compoundList)}</p>

    <table border="1">
        <thead>
            <tr>
                <th>Year</th>
                <th>Total Value (&euro;)</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="row" items="${compoundList}">
                <tr>
                    <td>${row.year}</td>
                    <td>${row.totalValue}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <br>
    <a href="${pageContext.request.contextPath}/guest/report">Back to Calculator</a>
  </body>
</html>
