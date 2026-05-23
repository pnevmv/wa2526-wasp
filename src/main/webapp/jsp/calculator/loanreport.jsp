<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
  <head>
    <title>FinTrack - Loan Report</title>
  </head>
  <body>
    <h1>Loan Report</h1>

    <p>Total number of payments: ${fn:length(amortizationList)}</p>

    <table border="1">
        <thead>
            <tr>
                <th>Month</th>
                <th>Total Payment (&euro;)</th>
                <th>Principal Portion (&euro;)</th>
                <th>Interest Portion (&euro;)</th>
                <th>Remaining Balance (&euro;)</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="row" items="${amortizationList}">
                <tr>
                    <td>${row.month}</td>
                    <td>${row.totalPayment}</td>
                    <td>${row.principalPaid}</td>
                    <td>${row.interestPaid}</td>
                    <td>${row.remainingBalance}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <br>
    <a href="${pageContext.request.contextPath}/guest/report">Back to Calculator</a>
  </body>
</html>
