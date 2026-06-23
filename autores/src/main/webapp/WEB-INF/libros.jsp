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
    <h1>Lista de libros</h1>

        
                   
    <table>
        <thead>
            <tr>
                <th>Título</th>
                
            </tr>
        </thead>
        <tbody>
            <c:forEach var="libro" items="${listaDeLibros}">
                <tr>
                    <td>
                    <a href= /libros/${libro.key}>${libro.key}</a>
                    </td>
                   
                </tr>
            </c:forEach>
        </tbody>
    </table>





    
</body>
</html>
