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
	<title>Registracija</title>
</head>

<body>
	<div class="container">
		<h1>Registracija</h1>

		<form action="" method="post">
			<label for="ime">Ime:</label>
			<input type="text" id="ime" name="ime" class="form-control" required>

			<label for="prezime">Prezime:</label>
			<input type="text" id="prezime" name="prezime" class="form-control" required>

			<!-- type="email": pregledac sam proverava da li postoji znak @ -->
			<label for="email">Email:</label>
			<input type="email" id="email" name="email" class="form-control" required>

			<label for="username">Korisničko ime:</label>
			<input type="text" id="username" name="username" class="form-control" required>

			<label for="password">Lozinka:</label>
			<input type="password" id="password" name="password" class="form-control" required>

			<!-- Radio dugmad sa ISTIM name cine grupu: moze da se izabere samo jedno -->
			<p class="mt-3">Registrujem se kao:</p>
			<input type="radio" id="igrac" name="uloga" value="IGRAC" checked>
			<label for="igrac">Igrač</label>
			<input type="radio" id="vlasnik" name="uloga" value="VLASNIK">
			<label for="vlasnik">Vlasnik terena</label>
			<br>

			<button type="submit" class="btn btn-success mt-3">Registruj se</button>
		</form>

		<a href="index.html">Nazad na početnu</a>
	</div>
</body>

</html>
