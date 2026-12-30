<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="sr-Latn">

<head>
	<meta charset="UTF-8">
	<!-- 1. Bootstrap: gotov CSS sa interneta (CDN link) -->
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
	<!-- 2. Nas CSS ide POSLE Bootstrap-a, da bi nasa pravila imala prednost -->
	<link rel="stylesheet" type="text/css" href="css/styles.css">
	<title>Prijava</title>
</head>

<body>
	<div class="container">
		<h1>Prijava</h1>

		<!-- method="post": lozinka ne sme da se vidi u URL adresi -->
		<form action="" method="post">
			<!-- form-floating: Bootstrap natpis koji "pluta" iznad polja.
			     Redosled je bitan: prvo input, pa label. -->
			<div class="form-floating mb-3">
				<input type="text" class="form-control" id="username" name="username" placeholder="Korisničko ime" required>
				<label for="username">Korisničko ime</label>
			</div>
			<div class="form-floating mb-3">
				<input type="password" class="form-control" id="password" name="password" placeholder="Lozinka" required>
				<label for="password">Lozinka</label>
			</div>
			<button type="submit" class="btn btn-success">Prijavi se</button>
		</form>

		<p>Nemaš nalog? <a href="registracija.jsp">Registruj se</a></p>
		<a href="index.html">Nazad na početnu</a>
	</div>
</body>

</html>
