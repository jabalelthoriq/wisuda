<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Carbon\Carbon;
use App\Models\Jurusan;
use App\Models\Prodi;
use App\Models\Terbaik;
use App\Models\Wisudawan;

class HomeController extends Controller
{
    public function index()
    {
        $data = [
            'title' => 'Wisuda 45 Politeknik Negeri Jember',
            'jurusan' => Jurusan::where('session', env('SESSION_DAY'))->get(),
            'terbaik' => Terbaik::where('session', env('SESSION_DAY'))->orderBy('id', 'asc'),
        ];
        // dd($data['terbaik']);
        return view('live', compact('data'));
    }

    public function wisudawan($jurusan)
    {
        $data = [
            'title' => 'Wisuda 45 Politeknik Negeri Jember',
            'jurusan' => Jurusan::where('id', request()->segment(2))->first(),
            'prodi' => Prodi::where('jurusan', $jurusan)->get(),
        ];

        return view('wisudawan', compact('data'));
    }

    public function control()
    {
        
        // Ambil semua prodi aktif dengan relasi jurusan dan wisudawan
        $prodi = Prodi::where('active', 1)
            ->with([
    'jurusanModel:id,singkatan,jurusan',
    'wisudawan' => function($q) {
        $q->where('active', 1)->orderBy('id', 'asc');
        
    }
])
            ->orderBy('jurusan')
            ->orderBy('urut', 'asc')
            ->get();

        $data = [
            'title' => 'Control Panel',
            'jurusan' => Jurusan::where('session', env('SESSION_DAY'))->get(),
            'prodi' => $prodi,
            'terbaik' => Terbaik::where('session', env('SESSION_DAY'))->orderBy('id', 'asc')->get(),
        ];

        return view('control', compact('data'));
    }

    public function getWisudawanByProdi($prodiId)
    {
        $wisudawan = Wisudawan::where('prodi', $prodiId)
            ->where('active', 1)
            ->orderBy('id', 'asc')
            ->get();

        return response()->json($wisudawan);
    }

    public function getAllWisudawan()
    {
        $wisudawan = Wisudawan::where('active', 1)
            ->with('program')
            ->orderBy('id', 'asc')
            ->get();

        return response()->json($wisudawan);
    }
}
