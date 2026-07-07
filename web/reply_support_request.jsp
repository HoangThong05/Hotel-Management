<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reply Support Request</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <nav class="navbar navbar-expand-lg navbar-dark bg-primary px-4">
        <a class="navbar-brand fw-bold" href="#">MyBooking</a>

        <div class="ms-auto d-flex align-items-center">
            <span class="text-white me-3">
                Hi, ${sessionScope.user.name}
            </span>

            <a href="MainController?action=viewSupportRequests" class="btn btn-outline-light btn-sm me-2">
                Back to Requests
            </a>

            <a href="MainController?action=logout" class="btn btn-warning btn-sm">
                Logout
            </a>
        </div>
    </nav>

    <div class="container py-5">
        <h2 class="fw-bold mb-4">Support Request Detail</h2>

        <c:if test="${not empty sessionScope.message}">
            <div class="alert alert-success">${sessionScope.message}</div>
            <c:remove var="message" scope="session"/>
        </c:if>

        <c:if test="${not empty sessionScope.error}">
            <div class="alert alert-danger">${sessionScope.error}</div>
            <c:remove var="error" scope="session"/>
        </c:if>

        <div class="card shadow-sm border-0 mb-4">
            <div class="card-body">
                <p><strong>Customer:</strong> ${supportRequest.customerName} (${supportRequest.customerEmail})</p>
                <p><strong>Booking ID:</strong> ${supportRequest.bookingID}</p>
                <p><strong>Category:</strong> ${supportRequest.category}</p>

                <p>
                    <strong>Priority:</strong>
                    <c:choose>
                        <c:when test="${supportRequest.priority == 'HIGH'}">
                            <span class="badge bg-danger">HIGH</span>
                        </c:when>
                        <c:when test="${supportRequest.priority == 'MEDIUM'}">
                            <span class="badge bg-warning text-dark">MEDIUM</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge bg-secondary">LOW</span>
                        </c:otherwise>
                    </c:choose>
                </p>

                <p><strong>Subject:</strong> ${supportRequest.subject}</p>

                <p>
                    <strong>Status:</strong>
                    <c:choose>
                        <c:when test="${supportRequest.status == 'OPEN'}">
                            <span class="badge bg-warning text-dark">OPEN</span>
                        </c:when>
                        <c:when test="${supportRequest.status == 'IN_PROGRESS'}">
                            <span class="badge bg-primary">IN_PROGRESS</span>
                        </c:when>
                        <c:when test="${supportRequest.status == 'RESOLVED'}">
                            <span class="badge bg-success">RESOLVED</span>
                        </c:when>
                        <c:when test="${supportRequest.status == 'CLOSED'}">
                            <span class="badge bg-secondary">CLOSED</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge bg-dark">${supportRequest.status}</span>
                        </c:otherwise>
                    </c:choose>
                </p>
            </div>
        </div>

        <div class="card shadow-sm border-0 mb-4">
            <div class="card-body">
                <h5 class="fw-bold mb-3">Conversation</h5>

                <!-- Original customer message -->
                <div class="border rounded p-3 mb-3 bg-light">
                    <div class="fw-bold">
                        ${supportRequest.customerName}
                        <span class="badge bg-secondary ms-2">CUSTOMER</span>
                    </div>
                    <div class="text-muted small mb-2">${supportRequest.createdAt}</div>
                    <div>${supportRequest.message}</div>
                </div>

                <!-- Replies -->
                <c:if test="${empty replies}">
                    <p class="text-muted">Chưa có phản hồi nào.</p>
                </c:if>

                <c:forEach var="rp" items="${replies}">
                    <c:choose>
                        <c:when test="${rp.senderRole == 'CUSTOMER'}">
                            <div class="border rounded p-3 mb-2 bg-light">
                                <div class="fw-bold">
                                    ${rp.senderName}
                                    <span class="badge bg-secondary ms-2">CUSTOMER</span>
                                </div>
                                <div class="text-muted small mb-2">${rp.createdAt}</div>
                                <div>${rp.replyMessage}</div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="border rounded p-3 mb-2" style="background:#eef6ff;">
                                <div class="fw-bold">
                                    ${rp.senderName}
                                    <span class="badge bg-primary ms-2">${rp.senderRole}</span>
                                </div>
                                <div class="text-muted small mb-2">${rp.createdAt}</div>
                                <div>${rp.replyMessage}</div>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </c:forEach>
            </div>
        </div>

        <div class="card shadow-sm border-0">
            <div class="card-body">
                <form action="MainController" method="post">
                    <input type="hidden" name="action" value="replySupportRequest">
                    <input type="hidden" name="requestID" value="${supportRequest.requestID}">

                    <div class="mb-3">
                        <label class="form-label">Reply</label>
                        <textarea name="replyMessage" class="form-control" rows="4"
                                  placeholder="Nhập phản hồi cho khách hàng..."></textarea>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Update Status</label>
                            <select name="status" class="form-select">
                                <option value="OPEN" <c:if test="${supportRequest.status == 'OPEN'}">selected</c:if>>OPEN</option>
                                <option value="IN_PROGRESS" <c:if test="${supportRequest.status == 'IN_PROGRESS'}">selected</c:if>>IN_PROGRESS</option>
                                <option value="RESOLVED" <c:if test="${supportRequest.status == 'RESOLVED'}">selected</c:if>>RESOLVED</option>
                                <option value="CLOSED" <c:if test="${supportRequest.status == 'CLOSED'}">selected</c:if>>CLOSED</option>
                            </select>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Update Priority</label>
                            <select name="priority" class="form-select">
                                <option value="LOW" <c:if test="${supportRequest.priority == 'LOW'}">selected</c:if>>LOW</option>
                                <option value="MEDIUM" <c:if test="${supportRequest.priority == 'MEDIUM'}">selected</c:if>>MEDIUM</option>
                                <option value="HIGH" <c:if test="${supportRequest.priority == 'HIGH'}">selected</c:if>>HIGH</option>
                            </select>
                        </div>
                    </div>

                    <button type="submit" class="btn btn-success">
                        Save / Send Reply
                    </button>
                </form>
            </div>
        </div>
    </div>

</body>
</html>