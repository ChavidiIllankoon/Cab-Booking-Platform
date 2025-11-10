<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Error - RideEasy</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
  <h1 class="text-danger">Error</h1>
  <c:if test="${not empty error}">
    <div class="alert alert-danger" role="alert">
      <c:out value="${error}" />
    </div>
  </c:if>
  <a href="${pageContext.request.contextPath}/vehicles" class="btn btn-primary">Back to Dashboard</a>
</div>
</body>
</html>