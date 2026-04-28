<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Wisudawan extends Model
{
    protected $table = 'wisudawan';

    public function program()
    {
        return $this->belongsTo(Prodi::class, 'prodi', 'id');
    }
}
