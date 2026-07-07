<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Search</title>
    </head>
    <body>

        <jsp:include page="welcome.jsp" />

        <c:if test="${empty sessionScope.user}">
            <c:redirect url="login.jsp"/>
        </c:if>

        <h2>Search Destination</h2>

        <form action="MainController" method="post">

            <input type="hidden" name="action" value="searchDestination"/>

            Địa điểm:
            <input type="text" name="destination" value="${destination}"/>

            <br><br>

            Số người:
            <input type="number" name="capacity" value="${capacity}" min="1"/>

            <br><br>

            Check-in:
            <input type="date" name="checkin" value="${checkin}"/>

            <br><br>

            Check-out:
            <input type="date" name="checkout" value="${checkout}"/>

            <br><br>

            <input type="submit" value="Search"/>

        </form>

        <hr/>

        <c:if test="${empty hotelList}">
            Không tìm thấy khách sạn phù hợp
        </c:if>

        <c:if test="${not empty hotelList}">

            <table border="1">

                <tr>
                    <th>Hotel</th>
                    <th>Address</th>
                    <th>City</th>
                    <th>Rating</th>
                    <th>Action</th>
                </tr>

                <c:forEach var="h" items="${hotelList}">

                    <tr>
                        <td>${h.name}</td>
                        <td>${h.address}</td>
                        <td>${h.city}</td>
                        <td>${h.rating}</td>
                        

                        <td>
                            <form action="MainController" method="post">

                                <input type="hidden" name="action" value="viewRooms"/>
                                <input type="hidden" name="hotelID" value="${h.hotelID}"/>

                                <input type="submit" value="View Rooms"/>

                            </form>
                        </td>

                    </tr>

                </c:forEach>

            </table>

        </c:if>

    </body>
</html>