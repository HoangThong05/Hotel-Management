<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!doctype html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Search Result</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    </head>

    <body class="bg-light">

        <div class="container py-4">

            <div class="d-flex justify-content-between mb-3">

                <h3>Search Result</h3>

                <a href="MainController?action=home"
                   class="btn btn-outline-secondary btn-sm">

                    ← Home

                </a>

            </div>

            <div class="row g-3">

                <c:forEach var="h" items="${hotels}">

                    <div class="col-md-4">

                        <div class="card shadow-sm h-100">

                            <img class="card-img-top"
                                 style="height:180px;object-fit:cover"
                                 src="https://images.unsplash.com/photo-1542314831-068cd1dbfeeb">

                            <div class="card-body">

                                <h5>${h.name}</h5>

                                <div class="text-muted">${h.city}</div>

                                <div class="mt-2">
                                    ⭐ <fmt:formatNumber value="${h.rating}" maxFractionDigits="1"/>
                                </div>

                                <p class="small">${h.description}</p>

                                <a class="btn btn-primary w-100"
                                   href="MainController?action=hotelDetail&id=${h.hotelID}&checkIn=${checkIn}&checkOut=${checkOut}&capacity=${capacity}">
                                    View Detail
                                </a>

                            </div>

                        </div>
                    </div>

                </c:forEach>

            </div>

        </div>

    </body>
</html>