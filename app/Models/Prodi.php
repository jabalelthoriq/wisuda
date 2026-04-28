<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

use App\Models\Jurusan;

class Prodi extends Model
{
    protected $table = 'prodi';

    public function jurusanModel()
    {
        return $this->belongsTo(Jurusan::class, 'jurusan', 'id');
    }

    public function jurusan_text()
    {
        return $this->hasOne(Jurusan::class, 'id', 'jurusan');
    }

    public function wisudawan()
    {
        return $this->hasMany(Wisudawan::class, 'prodi', 'id');
    }
}
