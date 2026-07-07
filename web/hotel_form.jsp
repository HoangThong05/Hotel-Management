<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Hotel Form</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark px-4">
    <a class="navbar-brand fw-bold" href="MainController?action=adminDashboard">MyBooking</a>
    <div class="ms-auto">
        <span class="text-white me-3">Hi, ${sessionScope.user.name}</span>
        <a href="MainController?action=manageHotels" class="btn btn-outline-light btn-sm me-2">Back to Hotels</a>
        <a href="MainController?action=logout" class="btn btn-warning btn-sm">Logout</a>
    </div>
</nav>

<div class="container py-5" style="max-width: 800px;">
    <div class="card shadow-sm border-0">
        <div class="card-body p-4">

            <h2 class="fw-bold mb-3">
                <c:choose>
                    <c:when test="${not empty hotel}">Edit Hotel</c:when>
                    <c:otherwise>Add Hotel</c:otherwise>
                </c:choose>
            </h2>

            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>

            <form action="MainController" method="post">

                <c:choose>
                    <c:when test="${not empty hotel}">
                        <input type="hidden" name="action" value="updateHotel">
                        <input type="hidden" name="hotelID" value="${hotel.hotelID}">
                    </c:when>
                    <c:otherwise>
                        <input type="hidden" name="action" value="createHotel">
                    </c:otherwise>
                </c:choose>

                <div class="mb-3">
                    <label class="form-label">Destination</label>
                    <select name="destinationID" class="form-select" required>
                        <c:forEach var="d" items="${destinations}">
                            <option value="${d.destinationID}"
                                <c:if test="${not empty hotel && hotel.destinationID == d.destinationID}">selected</c:if>>
                                ${d.name} - ${d.city}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="mb-3">
                    <label class="form-label">Hotel Name</label>
                    <input type="text" name="name" class="form-control" required
                           value="${hotel.name}">
                </div>

                <div class="mb-3">
                    <label class="form-label">Address</label>
                    <input type="text" name="address" class="form-control" required
                           value="${hotel.address}">
                </div>

                <div class="mb-3">
                    <label class="form-label">City</label>
                    <input type="text" name="city" class="form-control" required
                           value="${hotel.city}">
                </div>

                <div class="mb-3">
                    <label class="form-label">Description</label>
                    <textarea name="description" class="form-control" rows="4">${hotel.description}</textarea>
                </div>

                <div class="mb-3">
                    <label class="form-label">Rating</label>
                    <input type="number" step="0.1" min="0" max="10" name="rating"
                           class="form-control" required
                           value="${hotel.rating}">
                </div>

                <button type="submit" class="btn btn-primary">
                    <c:choose>
                        <c:when test="${not empty hotel}">Update Hotel</c:when>
                        <c:otherwise>Create Hotel</c:otherwise>
                    </c:choose>
                </button>

                <a href="MainController?action=manageHotels" class="btn btn-outline-secondary">
                    Cancel
                </a>

            </form>
        </div>
    </div>
</div>

</body>
</html>