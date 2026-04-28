<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use App\Models\Wisudawan;

class DatabaseController extends Controller
{
    public function syncGuests()
    {
        try {
            $url = "https://e-venza.page.gd/public/api/v1/event/3/guests?i=1";

            $response = Http::withHeaders([
                'Accept' => 'application/json',
                'User-Agent' => 'Mozilla/5.0',
            ])->timeout(30)
              ->retry(3, 2000)
              ->get($url);

            if (!$response->successful()) {
                return response()->json([
                    'message' => 'Gagal mengambil API',
                    'status_code' => $response->status()
                ], 500);
            }

            // PENTING: pakai body + json_decode
            $result = json_decode($response->body(), true);

            // debug sementara
            if (!$result) {
                return response()->json([
                    'message' => 'JSON decode gagal',
                    'raw_response' => $response->body()
                ]);
            }

            if (
                !isset($result['status']) ||
                $result['status'] !== 'success' ||
                !isset($result['guests'])
            ) {
                return response()->json([
                    'message' => 'Format data API tidak valid',
                    'debug_result' => $result
                ]);
            }

            $totalSync = 0;

            foreach ($result['guests'] as $guest) {
                $guestData = $guest['data'] ?? [];

                if (empty($guestData['NIM'])) {
                    continue;
                }

                Wisudawan::updateOrCreate(
                    [
                        'nim' => $guestData['NIM']
                    ],
                    [
                        'nama' => $guestData['Nama'] ?? null,
                        'prodi' => $guestData['Prodi'] ?? null,
                        'jurusan' => $guestData['Jurusan'] ?? null,
                        'kota' => $guestData['Kota'] ?? null,
                        'no_wa' => $guestData['Nowa'] ?? null,
                        'arrival' => !empty($guest['arrival']) ? 1 : 0,
                        'souvenir' => !empty($guest['souvenir']) ? 1 : 0,
                        'updated_api' => $guest['updated_at'] ?? null,
                    ]
                );

                $totalSync++;
            }

            return response()->json([
                'message' => 'Sync berhasil',
                'total_sync' => $totalSync
            ]);

        } catch (\Exception $e) {
            Log::error($e->getMessage());

            return response()->json([
                'message' => 'Terjadi error',
                'error' => $e->getMessage()
            ], 500);
        }
    }
}   