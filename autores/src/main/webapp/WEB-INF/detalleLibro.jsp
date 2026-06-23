<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, java.text.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>libros</title>
  
</head>
<body>
        <c:if test="${not empty mensajeError}">
            <p>${mensajeError}</p>
            <<a href="/libros">Volver al inicio</a>
        </c:if>

        <c:if test="${empty mensajeError}">
            <h3>Detalles del Libro</h3>
            <p><strong>Título:</strong> ${libro}</p>
            <p><strong>Autor:</strong> ${autor}</p>
            <<a href="/libros">Volver al inicio</a>
        </c:if>
   
 
</body>
</html>
