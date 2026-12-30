<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="sr-Latn">

<head>
	<meta charset="UTF-8">
	<!-- 1. Bootstrap: gotov CSS sa interneta (CDN link) -->
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
	<%-- contextPath je /Tereni. --%>
	<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/styles.css">
	<title><c:out value="${teren.naziv}"/></title>
</head>

<body>
	<!-- container je Bootstrap klasa: centrira sadrzaj i ogranicava mu sirinu -->
	<div class="container">

		<h1><c:out value="${teren.naziv}"/></h1>
		<p class="podnaslov"><c:out value="${teren.opis}"/></p>

		<p>Sport: <c:out value="${teren.sport.naziv}"/></p>
		<p>Adresa: <c:out value="${teren.adresa}"/>, <c:out value="${teren.grad.naziv}"/></p>
		<p>Vlasnik: <c:out value="${teren.vlasnik.ime} ${teren.vlasnik.prezime}"/></p>

		<h3>Radno vreme i cene</h3>
		<table id="tabela-cenovnik" class="table">
			<tr>
				<th>Dan</th>
				<th>Od</th>
				<th>Do</th>
				<th>Cena po satu</th>
			</tr>
			<c:forEach items="${cenovnik}" var="c">
				<tr>
					<td><c:out value="${c.nazivDana}"/></td>
					<td><fmt:formatDate value="${c.vremeOd}" pattern="HH:mm"/></td>
					<td><fmt:formatDate value="${c.vremeDo}" pattern="HH:mm"/></td>
					<td><fmt:formatNumber value="${c.cena}" maxFractionDigits="2" groupingUsed="false"/> RSD</td>
				</tr>
			</c:forEach>
		</table>

		<h3>Ocene</h3>
		<c:if test="${empty ocene}">
			<p>Teren još nije ocenjen.</p>
		</c:if>
		<c:forEach items="${ocene}" var="o">
			<p>
				<b>${o.vrednost}/5</b>
				<c:out value="${o.korisnik.username}"/>,
				<fmt:formatDate value="${o.datum}" pattern="dd.MM.yyyy."/><br>
				<c:out value="${o.komentar}"/>
			</p>
		</c:forEach>

		<a href="${pageContext.request.contextPath}/tereni/pretraga">Nazad na pretragu</a>

	</div>
</body>

</html>
