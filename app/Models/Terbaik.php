<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

use App\Models\Prodi;

class Terbaik extends Model
{
    protected $table = 'terbaik';

    protected $dates = ['date_birth'];

    public function prodi_text()
    {
        return $this->hasOne(Prodi::class, 'id', 'prodi');
    }
}
