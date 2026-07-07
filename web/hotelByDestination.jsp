<%-- 
    Document   : hotelByDestination
    Created on : Mar 11, 2026, 11:40:52 AM
    Author     : THANH HOANG
--%>

<%@page contentType="text/html"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<h1>Hotels</h1>

<c:forEach var="h" items="${HOTEL_LIST}">

<div style="border:1px solid gray; margin:10px; padding:10px;">

<h2>${h.name}</h2>

<p>${h.address}</p>

<p>Rating: ${h.rating}</p>

<a href="MainController?action=hotelDetail&id=${h.hotelID}">

View detail

</a>

</div>

</c:forEach>