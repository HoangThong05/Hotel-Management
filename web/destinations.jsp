<%-- 
    Document   : destinations
    Created on : Mar 11, 2026, 11:39:46 AM
    Author     : THANH HOANG
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>
<title>Destinations</title>

<style>

.grid{

display:flex;

gap:20px;

flex-wrap:wrap;

}

.card{

width:300px;

border-radius:10px;

overflow:hidden;

box-shadow:0 0 10px gray;

}

.card img{

width:100%;

height:200px;

object-fit:cover;

}

.card h3{

padding:10px;

}

</style>

</head>

<body>

<h1>Địa điểm yêu thích</h1>

<div class="grid">

<c:forEach var="d" items="${DESTINATION_LIST}">

<div class="card">

<a href="MainController?action=hotelByDestination&id=${d.destinationID}">

<img src="${d.image_url}">

<h3>${d.name}</h3>

</a>

</div>

</c:forEach>

</div>

</body>

</html>
