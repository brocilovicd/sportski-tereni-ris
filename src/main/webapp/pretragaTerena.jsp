<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="sr-Latn">

<head>
	<meta charset="UTF-8">
	<!-- 1. Bootstrap: gotov CSS sa interneta (CDN link) -->
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
	<%-- contextPath je /Tereni. Putanja je apsolutna, jer je adresa stranice sada /Tereni/tereni/pretraga --%>
	<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/styles.css">
	<title>Pretraga terena</title>
</head>

<body>
	<!-- container je Bootstrap klasa: centrira sadrzaj i ogranicava mu sirinu -->
	<div class="container">

		<h1>Pretraga terena</h1>
		<p class="podnaslov">Pronađi teren i rezerviši termin</p>

		<!-- Linkovi ka drugim stranicama -->
		<a href="${pageContext.request.contextPath}/">Početna</a> |
		<a href="${pageContext.request.contextPath}/prijava.jsp">Prijava</a> |
		<a href="${pageContext.request.contextPath}/registracija.jsp">Registracija</a>

		<!-- FORMA: pretraga terena.
		     action = kome se podaci salju, method = kako se salju.
		     Atribut name je ime pod kojim se vrednost salje serveru. -->
		<h3>Kriterijumi</h3>
		<form action="${pageContext.request.contextPath}/tereni/pretraga" method="get">
			<label for="sport">Sport:</label>
			<select id="sport" name="sport" class="form-select">
				<option value="">Svi sportovi</option>
				<%-- jedan option za svaki sport iz baze; param.sport je ono sto je korisnik vec izabrao --%>
				<c:forEach items="${sportovi}" var="s">
					<option value="${s.idSport}" ${param.sport eq s.idSport ? 'selected' : ''}><c:out value="${s.naziv}"/></option>
				</c:forEach>
			</select>

			<label for="grad">Grad:</label>
			<select id="grad" name="grad" class="form-select">
				<option value="">Svi gradovi</option>
				<c:forEach items="${gradovi}" var="g">
					<option value="${g.idGrad}" ${param.grad eq g.idGrad ? 'selected' : ''}><c:out value="${g.naziv}"/></option>
				</c:forEach>
			</select>

			<label for="datum">Datum:</label>
			<input type="date" id="datum" name="datum" value="<c:out value='${param.datum}'/>" class="form-control">

			<label for="maxCena">Najviša cena po satu:</label>
			<input type="number" id="maxCena" name="maxCena" min="0" value="<c:out value='${param.maxCena}'/>" class="form-control">

			<button type="submit" class="btn btn-success mt-3">Pretraži</button>
		</form>

		<%-- jedan red tabele za svaki teren iz baze --%>
		<h3>Tereni</h3>
		<table id="tabela-terena" class="table">
			<tr>
				<th>Naziv</th>
				<th>Sport</th>
				<th>Grad</th>
				<th>Adresa</th>
			</tr>
			<c:forEach items="${tereni}" var="t">
				<tr>
					<td><a href="${pageContext.request.contextPath}/tereni/${t.idTeren}"><c:out value="${t.naziv}"/></a></td>
					<td><c:out value="${t.sport.naziv}"/></td>
					<td><c:out value="${t.grad.naziv}"/></td>
					<td><c:out value="${t.adresa}"/></td>
				</tr>
			</c:forEach>
		</table>
		<c:if test="${empty tereni}">
			<p>Nema terena za izabrane kriterijume.</p>
		</c:if>

	</div>
</body>

</html>
