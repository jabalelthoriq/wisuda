<section id="terbaik" class="bg-dark">
	<div class="container-fluid">
		<div class="row">
			<div id="carousel-terbaik" class="carousel slide carousel-fade" data-ride="carousel" data-interval="0" data-wrap="false">

				<ol class="carousel-indicators">
					<li data-target="#carousel-terbaik" data-slide-to="0"></li>
				</ol>

				<div class="carousel-inner">
					<div class="carousel-item active">
						<a href="#terbaik">
							<div class="fill" style="background:url({{ url(asset('img/terbaik/bg-terbaik.jpg')) }}) no-repeat center center; background-size: 100%;"></div>
						</a>
					</div>

                    @if(env('SESSION_DAY') == 1)
                    {{-- D4 --}}
					<div class="carousel-item terbaik_d4">
						<a href="#terbaik">
							<div class="fill" style="background:url({{ url(asset('img/terbaik/D4_1.jpg')) }}) no-repeat center center; background-size: 100%;"></div>
						</a>
					</div>

					<div class="carousel-item terbaik_d4">
						<a href="#terbaik">
							<div class="fill" style="background:url({{ url(asset('img/terbaik/bg-empty.jpg')) }}) no-repeat center center; background-size: 100%;"></div>
						</a>
						<div class="carousel-caption carousel-caption-center animated slideInRight terbaik" style="bottom: 27%">
							<h3 class="font-weight-bold mb-3 text-warning">NIM : {{ $data['terbaik_d4']->nim }}</h3>
							<h3 class="font-weight-bold mb-3 text-warning">Jurusan : {{ $data['terbaik_d4']->prodi_text->jurusan_text->jurusan }}</h3>
							<h3 class="font-weight-bold mb-3 text-warning">Program Studi : {{ $data['terbaik_d4']->prodi_text->prodi }}</h3>
							<h3 class="font-weight-bold mb-3 text-warning">Tempat, Tanggal Lahir : {{ $data['terbaik_d4']->place_birth . ', ' . $data['terbaik_d4']->date_birth->isoFormat('DD MMMM YYYY') }}</h3>
							<h3 class="font-weight-bold mb-3 text-warning">IPK : {{ $data['terbaik_d4']->ipk }}</h3>
							<h3 class="font-weight-bold text-warning">Predikat : {{ $data['terbaik_d4']->predikat }}</h3>
						</div>
					</div>

					<div class="carousel-item terbaik_d4">
						<a href="#terbaik">
							<div class="fill" style="background:url({{ url(asset('img/bg-polije.jpg')) }}) no-repeat center center; background-size: 100%;">
								<img src="{{ url(asset('img/terbaik/' . $data['terbaik_d4']->nim . '.jpg')) }}" alt=" " height="80%" class="photo bg-light p-2">
							</div>
						</a>
						<div class="carousel-caption carousel-caption-right animated slideInRight terbaik">
							<h3 class="font-weight-bold text-warning" style="font-size: 5rem;">{{ $data['terbaik_d4']->name }}</h3>
						</div>
					</div>

                    @elseif(env('SESSION_DAY') == 2)
					{{-- D3 --}}
					<div class="carousel-item terbaik_d3">
						<a href="#terbaik">
							<div class="fill" style="background:url({{ url(asset('img/terbaik/D3_1.jpg')) }}) no-repeat center center; background-size: 100%;"></div>
						</a>
					</div>

					<div class="carousel-item terbaik_d3">
						<a href="#terbaik">
							<div class="fill" style="background:url({{ url(asset('img/terbaik/bg-empty.jpg')) }}) no-repeat center center; background-size: 100%;"></div>
						</a>
						<div class="carousel-caption carousel-caption-center animated slideInRight terbaik" style="bottom: 27%">
							<h3 class="font-weight-bold mb-3 text-warning">NIM : {{ $data['terbaik_d3']->nim }}</h3>
							<h3 class="font-weight-bold mb-3 text-warning">Jurusan : {{ $data['terbaik_d3']->prodi_text->jurusan_text->jurusan }}</h3>
							<h3 class="font-weight-bold mb-3 text-warning">Program Studi : {{ $data['terbaik_d3']->prodi_text->prodi }}</h3>
							<h3 class="font-weight-bold mb-3 text-warning">Tempat, Tanggal Lahir : {{ $data['terbaik_d3']->place_birth . ', ' . $data['terbaik_d3']->date_birth->isoFormat('DD MMMM YYYY') }}</h3>
							<h3 class="font-weight-bold mb-3 text-warning">IPK : {{ $data['terbaik_d3']->ipk }}</h3>
							<h3 class="font-weight-bold text-warning">Predikat : {{ $data['terbaik_d3']->predikat }}</h3>
						</div>
					</div>

					<div class="carousel-item terbaik_d3">
						<a href="#terbaik">
							<div class="fill" style="background:url({{ url(asset('img/bg-polije.jpg')) }}) no-repeat center center; background-size: 100%;">
								<img src="{{ url(asset('img/terbaik/' . $data['terbaik_d3']->nim . '.jpg')) }}" alt=" " height="80%" class="photo bg-light p-2">
							</div>
						</a>
						<div class="carousel-caption carousel-caption-right animated slideInRight terbaik">
							<h3 class="font-weight-bold text-warning" style="font-size: 5rem;">{{ $data['terbaik_d3']->name }}</h3>
						</div>
					</div>

					{{-- S2 --}}
					<div class="carousel-item terbaik_s2">
						<a href="#terbaik">
							<div class="fill" style="background:url({{ url(asset('img/terbaik/S2_1.jpg')) }}) no-repeat center center; background-size: 100%;"></div>
						</a>
					</div>

					<div class="carousel-item terbaik_s2">
						<a href="#terbaik">
							<div class="fill" style="background:url({{ url(asset('img/terbaik/bg-empty.jpg')) }}) no-repeat center center; background-size: 100%;"></div>
						</a>
						<div class="carousel-caption carousel-caption-center animated slideInRight terbaik" style="bottom: 27%">
							<h3 class="font-weight-bold mb-3 text-warning">NIM : {{ $data['terbaik_s2']->nim }}</h3>
							<h3 class="font-weight-bold mb-3 text-warning">Jurusan : {{ $data['terbaik_s2']->prodi_text->jurusan_text->jurusan }}</h3>
							<h3 class="font-weight-bold mb-3 text-warning">Program Studi : {{ $data['terbaik_s2']->prodi_text->prodi }}</h3>
							<h3 class="font-weight-bold mb-3 text-warning">Tempat, Tanggal Lahir : {{ $data['terbaik_s2']->place_birth . ', ' . $data['terbaik_s2']->date_birth->isoFormat('DD MMMM YYYY') }}</h3>
							<h3 class="font-weight-bold mb-3 text-warning">IPK : {{ $data['terbaik_s2']->ipk }}</h3>
							<h3 class="font-weight-bold text-warning">Predikat : {{ $data['terbaik_s2']->predikat }}</h3>
						</div>
					</div>

					<div class="carousel-item terbaik_s2">
						<a href="#terbaik">
							<div class="fill" style="background:url({{ url(asset('img/bg-polije.jpg')) }}) no-repeat center center; background-size: 100%;">
								<img src="{{ url(asset('img/terbaik/' . $data['terbaik_s2']->nim . '.jpg')) }}" alt=" " height="80%" class="photo bg-light p-2">
							</div>
						</a>
						<div class="carousel-caption carousel-caption-right animated slideInRight terbaik">
							<h3 class="font-weight-bold text-warning" style="font-size: 5rem;">{{ $data['terbaik_s2']->name }}</h3>
						</div>
					</div>
                    @endif

					<div class="carousel-item">
						<a href="#terbaik">
							<div class="fill" style="background:url({{ url(asset('img/terbaik/bg-terbaik-day-'. env('SESSION_DAY') .'.jpg')) }}) no-repeat center center; background-size: 100%;"></div>
						</a>
					</div>
				</div>

				<a class="carousel-control-prev" href="#carousel-terbaik" role="button" data-slide="prev">
					{{-- <span class="carousel-control-prev-icon" aria-hidden="true"></span> --}}
					<span class="sr-only">Previous</span>
				</a>
				<a class="carousel-control-next" href="#carousel-terbaik" role="button" data-slide="next">
					{{-- <span class="carousel-control-next-icon" aria-hidden="true"></span> --}}
					<span class="sr-only">Next</span>
				</a>
			</div>
		</div>
	</div>
</section>