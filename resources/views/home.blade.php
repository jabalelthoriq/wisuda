@extends('layouts.wisuda')

@section('content')
<style>
    .glass-bg {
        background: rgba(255, 255, 255, 0.08) !important;
        backdrop-filter: blur(18px);
        -webkit-backdrop-filter: blur(18px);
        border: 1px solid rgba(255, 255, 255, 0.12);
    }
    .glass-bg .fill {
        background-color: transparent !important;
    }
    .glass-bg .carousel-caption {
        background: rgba(255, 255, 255, 0.10);
        border-radius: 16px;
        padding: 1rem;
    }
</style>

<!-- Navigation -->
<nav class="navbar navbar-expand-lg navbar-light bg-transparent fixed-bottom">
	<div class="container-fluid">
		<a class="navbar-brand font-weight-bold" href="./">&nbsp;</a>
		<button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarResponsive" aria-controls="navbarResponsive" aria-expanded="false" aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse" id="navbarResponsive">
			<ul class="navbar-nav ml-auto">
				<li class="nav-item dropup">
					<a class="nav-link dropdown-toggle font-weight-bold text-white" href="#" id="navbarDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
					    <img src="{{ url(asset('img/logo-pro-polije-white.svg')) }}" alt="" height="30px" style="opacity: 0.15">
					</a>
					<div class="dropdown-menu" aria-labelledby="navbarDropdown">
						<a class="dropdown-item" href="#" accesskey="0">*</a>
						@foreach ($data['jurusan'] as $jurusan)
						<a class="dropdown-item" href="#jur_{{ Str::lower($jurusan->singkatan) }}" accesskey="{{ $jurusan->id }}">{{ $jurusan->singkatan }}</a>
						@endforeach
						<a class="dropdown-item" href="#terbaik" accesskey="9">Best</a>
					</div>
				</li>
			</ul>
		</div>
	</div>
</nav>

<!-- Page Content -->
<section id="home" class="bg-transparent glass-bg">
	<div class="container-fluid">
		<div class="row">
			<div id="carousel-home" class="carousel slide carousel-fade" data-ride="carousel" data-interval="0">
				<div class="carousel-inner">
					<div class="carousel-item active">
						<a href="#">
							<div class="fill" style="background:url('img/wisuda45.jpg') no-repeat center center; background-size: 100%;"></div>
						</a>
					</div>
				</div>
			</div>
		</div>
	</div>
</section>

@foreach ($data['jurusan'] as $jurusan)
<section id="jur_{{ Str::lower($jurusan->singkatan) }}" class="bg-transparent glass-bg">
	<div class="container-fluid">
		<div class="row">
			<div id="carousel-jur_{{ Str::lower($jurusan->singkatan) }}" class="carousel slide carousel-fade" data-ride="carousel" data-interval="0" data-wrap="true">

				<ol class="carousel-indicators">
					<?php $prodi = App\Models\Prodi::where('jurusan', $jurusan->id)->where('active', 1)->orderBy('urut', 'asc')->get(); ?>
					<li data-target="#carousel-jur_{{ Str::lower($jurusan->singkatan) }}" data-slide-to="0"></li>
					<?php $slide = 0; ?>
					@foreach ($prodi as $key => $prodi)
						<li data-target="#carousel-jur_{{ Str::lower($jurusan->singkatan) }}" data-slide-to="{{ $slide + 1 }}" title="{{ $prodi->prodi }}"></li>
						<?php $wisudawan = App\Models\Wisudawan::where('prodi', $prodi->id)->where('active', 1)->orderBy('id', 'asc')->count(); ?>
						<?php $slide = $slide + $wisudawan; ?>
					@endforeach
					<li class="goto" onclick="Goto()" data-target="#carousel-jur_{{ Str::lower($jurusan->singkatan) }}" data-slide-to="0" title="Go To" style="border-radius: 50%;"></li>
				</ol>

				<div class="carousel-inner">
					<div class="carousel-item active">
						<a href="#{{ Str::lower($jurusan->singkatan) }}">
							<div class="fill" style="background:url({{ url(asset('img/bg-polije.jpg')) }}) no-repeat center center; background-size: 100%;">
								<img src="{{ url(asset('img/KAJUR_' . $jurusan->singkatan . '.png')) }}" alt=" " width="90%" class="kajur">
							</div>
						</a>
						{{-- <div class="carousel-caption carousel-caption-center animated slideInRight">
							<h3 class="font-weight-bold text-warning">{{ $jurusan->jurusan }}</h3>
						</div> --}}
					</div>

					<?php $prodi = App\Models\Prodi::where('jurusan', $jurusan->id)->where('active', 1)->orderBy('urut', 'asc')->get(); ?>
					@foreach ($prodi as $key => $prodi)

						<?php $wisudawan = App\Models\Wisudawan::where('prodi', $prodi->id)->where('active', 1)->orderBy('id', 'asc')->get(); ?>
						@foreach ($wisudawan as $wisudawan)
							<div class="carousel-item wisudawan">
								<a href="#{{ Str::lower($jurusan->singkatan) }}">
									<div class="fill" style="background:url({{ url(asset('img/bg-polije-top-tr.png')) }}) no-repeat bottom center; background-size: 100%;"></div>
								</a>
								<div class="carousel-caption carousel-caption-center" style="bottom: 50px;">
									<div class="row">
										<div class="col-lg-2">
											<img src="{{ url(asset('img/' . $jurusan->id . '_' . $jurusan->singkatan . '/' . $wisudawan->nim . '.jpg')) }}" alt=" " height="400px" class="photo bg-light p-1" style="margin-top: -375px; margin-left: -150px">
										</div>
										<div class="col-lg-10">
											<h3 class="font-weight-bold text-danger text-left bebas-neue-regular" style="margin-left: 120px;">{{ $wisudawan->nama }}</h3>
											<h4 class="font-weight-bold text-dark text-left" style="margin-top: -10px; margin-left: 120px;">{{ $wisudawan->program->prodi }}</h4>
											<h4 class="font-weight-bold text-dark text-left" style="margin-top: -10px; margin-left: 120px;">{{ $wisudawan->tempat }}</h4>
										</div>
									</div>
								</div>
							</div>
						@endforeach

					@endforeach
				</div>

				<a class="carousel-control-prev" href="#carousel-jur_{{ Str::lower($jurusan->singkatan) }}" role="button" data-slide="prev"></a>
				<a class="carousel-control-next" href="#carousel-jur_{{ Str::lower($jurusan->singkatan) }}" role="button" data-slide="next"></a>
			</div>
		</div>
	</div>
</section>
@endforeach

<section id="terbaik" class="bg-transparent glass-bg">
	<div class="container-fluid">
		<div class="row">
			<div id="carousel-terbaik" class="carousel slide carousel-fade" data-ride="carousel" data-interval="0" data-wrap="false">

				<ol class="carousel-indicators">
					@for ($i = 0; $i < $data['terbaik']->count(); $i++)
					<li data-target="#carousel-terbaik" data-slide-to="{{ $i }}"></li>
					@endfor
				</ol>

				<div class="carousel-inner">
					@foreach ($data['terbaik']->get() as $key => $terbaik)
					<div class="carousel-item wisudawan{{ ($key == 0) ? ' active':''}}">
						<div class="fill" style="background:url({{ url(asset('img/bg-polije-terbaik.jpg')) }}) no-repeat bottom center; background-size: 100%;"></div>
						<div class="carousel-caption carousel-caption-center" style="bottom: 50px;">
							<div class="row">
								<div class="col-lg-2">
									<img src="{{ url(asset('img/' . $terbaik->prodi_text->jurusan_text->id . '_' . $terbaik->prodi_text->jurusan_text->singkatan . '/' . $terbaik->nim . '.jpg')) }}" alt=" " height="400px" class="photo bg-light p-1" style="margin-top: -375px; margin-left: -150px">
								</div>
								<div class="col-lg-10" style="padding-right: 50px; top: 10px;">
									<h3 class="font-weight-bold text-danger bebas-neue-regular">{{ $terbaik->name }}</h3>
									<h4 class="font-weight-bold text-dark" style="margin-top: 10px">IPK Tertinggi pada Program {{ $terbaik->program }} ({{ $terbaik->ipk }}) - {{ $terbaik->place_birth }}</h4>
									<h4 class="font-weight-bold text-dark" style="margin-top: 10px">{{ $terbaik->jenjang . ' ' . $terbaik->prodi_text->prodi . ' - ' . $terbaik->nim }}</h4>
								</div>
							</div>
						</div>
					</div>
					@endforeach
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

@endsection
