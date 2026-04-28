@extends('layouts.wisuda')

@section('content')
<style>
    body{ overflow: auto !important; }
</style>
<table border="1" class="table table-bordered table-striped">
    <tr>
        <td>No.</td>
        <td>ID</td>
        <td>NIM</td>
        <td>Nama</td>
        <td>Jurusan</td>
        <td>Prodi</td>
        <td>Tempat Lahir</td>
        <td>Photo</td>
    </tr>
    <?php $no = 1; ?>
    @foreach ($data['prodi'] as $prodi)
        <?php $wisudawan = App\Models\Wisudawan::where('prodi', $prodi->id)->orderBy('id', 'asc')->get(); ?>
        @foreach ($wisudawan as $wisudawan)
        <tr>
            <td><img src="{{ url(asset('img/' . request()->segment(2) . '_' . $data['jurusan']->singkatan . '/' . $wisudawan->nim . '.jpg')) }}" id="picture" height="50px" onerror="checkError(this.src)"></td>
            <td>{{ $no++ }}</td>
            <td>{{ $wisudawan->id }}</td>
            <td>{{ $wisudawan->nim }}</td>
            <td>{{ $wisudawan->nama }}</td>
            <td>{{ $data['jurusan']->jurusan }}</td>
            <td>{{ $prodi->prodi }}</td>
            <td>{{ $wisudawan->tempat }}</td>
        </tr>
        @endforeach
    @endforeach
</table>
<script>
    function checkError(url) {
        var checkImg = new Image();
        checkImg.onerror = alert(url);
    }
</script>
@endsection
