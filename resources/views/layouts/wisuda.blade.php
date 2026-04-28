<!DOCTYPE html>
<html lang="en">

<head>

	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
	<meta name="description" content="">
	<meta name="author" content="">

	<title>{{ $data['title'] }}</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&display=swap" rel="stylesheet">

	<!-- Bootstrap core CSS -->
	<link href="{{ url(asset('vendor/bootstrap/css/bootstrap.min.css')) }}" rel="stylesheet">

	<!-- Custom styles for this template -->
	<link href="{{ url(asset('css/animate.min.css')) }}" rel="stylesheet">
	<link href="{{ url(asset('css/the-big-picture.css')) }}" rel="stylesheet">
	<script src="{{ url(asset('vendor/jquery/jquery.min.js')) }}"></script>

</head>
<body>
	@yield('content')

	<!-- Bootstrap core JavaScript -->
	<script src="{{ url(asset('vendor/bootstrap/js/bootstrap.bundle.min.js')) }}"></script>
	<script src="{{ url(asset('vendor/bootstrap/js/bootstrap.min.js')) }}"></script>
	<script>
		$(document).ready(function(){
			$('[data-toggle="tooltip"]').tooltip();
			$('.carousel').carousel();

		});

		function Goto(){
			let text;
			let number = prompt("Please enter number:", "0");
			if (number == null || number == "") {
				return false;
			} else {
				$('.goto').attr('data-slide-to', number);
			}
		}
	</script>
</body>
</html>
